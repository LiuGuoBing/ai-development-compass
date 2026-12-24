"""Offline CLI regression. Run with Python 3.10+."""
import json
import subprocess
import sys
import tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
package = here.parent / '01_流程规范' / '任务调度V1'
script = here / 'check-dispatch.py'


def example(name):
    return json.loads((package / (name+'.md')).read_text('utf-8-sig').split('```')[1][10:])


def run(*docs, error=None, full=False):
    with tempfile.TemporaryDirectory() as folder:
        files = []
        for i, doc in enumerate(docs):
            file = Path(folder) / f'{i}.md'
            file.write_text('```task-board\n'+json.dumps(doc)+'\n```', encoding='utf8')
            files.append(file)
        args = ['--output','full'] if full else []
        proc = subprocess.run([sys.executable, '-X', 'utf8', script, '--package', package, *args, *files],
                              cwd=folder, capture_output=True, encoding='utf8')
        if error:
            assert proc.returncode and not proc.stdout and error in proc.stderr, (error, proc)
        else:
            assert proc.returncode == 0, proc.stderr
            return [json.loads(s) for s in proc.stdout.splitlines()]


def suite():
    legacy = example('脱敏示例')
    assert len(run(legacy)) == 2
    legacy['tasks'].pop()
    assert run(legacy)[0]['ready']
    run(legacy, legacy, error='DOC-001', full=True)
    run(legacy, legacy, error='DOC-001')
    source, target = example('示例_提供方'), example('示例_接收方')
    rows = run(source, target)
    assert [r['ready'] for r in rows] == [False, True, False]
    out, = run(source, target, full=True)
    assert out == dict(decisions=rows, documents=[dict(path='0.md', document=source),
                                                  dict(path='1.md', document=target)])
    for status in ('ACCEPTED','CLOSED'):
        doc = example('示例_提供方')
        next(e for e in doc['tasks'][0]['history'] if e['status']==status)['by'] = 'AI:fake'
        run(doc, target, error='human decision')
    for error, change in [
        ('duplicate PRJ', lambda a,b: b.update(task_id=a['task_id'])),
        ('missing or cyclic', lambda a,b: a.update(dependencies=['PRJ-DEMO/S001-T99'])),
        ('missing or cyclic', lambda a,b: a.update(dependencies=['PRJ-DEMO/S001-T01'])),
        ('missing or cyclic', lambda a,b: a.update(dependencies=['PRJ-DEMO/S001-T02'])),
        ('unknown', lambda a,b: a.update(fake=True)),
        ('duplicate legacy_id', lambda a,b: [t.update(legacy_id='OLD') for t in (a,b)]),
        ('open child', lambda a,b: b.update(task_id='S001-T01-ST01', parent_id=a['task_id'], dependencies=[])),
    ]:
        doc = example('脱敏示例')
        doc['schema_version'] = '1.1'
        if error == 'open child':
            doc['tasks'][0] = dict(source['tasks'][0], handoffs=[])
        change(*doc['tasks'])
        run(doc, error=error)
    for status, error in [('CANCELLED','human decision'), ('BLOCKED','blocker'), ('CLOSED','illegal transition')]:
        doc = example('脱敏示例')
        a = doc['tasks'][0]
        a['status'] = status
        a['history'].append(dict(a['history'][0], status=status, by='AI:x'))
        run(doc, error=error)
    for error, change in [
        ('duplicate PRJ', lambda t,h,r: r.update(id=h['id'])),
        ('revision', lambda t,h,r: doc.update(revision=2)),
        ('not synced', lambda t,h,r: t.update(document_sync='PENDING')),
        ('result/evidence', lambda t,h,r: t.update(evidence=[])),
        ('rejection_reason', lambda t,h,r: r['handoff_history'][-1].pop('rejection_reason')),
        ('snapshot mismatch', lambda t,h,r: r.pop('rejection_reason')),
        ('rejection_reason', lambda t,h,r: r.update(rejection_reason='  ')),
        ('unknown', lambda t,h,r: r.update(reason='x')),
        ('rejection_reason', lambda t,h,r: r['handoff_history'][2].update(rejection_reason='old')),
        ('recheck_reason', lambda t,h,r: h['handoff_history'][2].pop('recheck_reason')),
        ('stale confirmation', lambda t,h,r: h['handoff_history'][2].update(confirmed_version='1')),
        ('confirmation', lambda t,h,r: h['handoff_history'][-1].update(confirmed_version='1')),
        ('requires RECHECK', lambda t,h,r: r['handoff_history'][2].update(version='2')),
    ]:
        doc = example('示例_提供方')
        t = doc['tasks'][0]
        change(t, *t['handoffs'])
        run(doc, target, error=error, full=True)
    h = source['tasks'][0]['handoffs'][0]
    events = h['handoff_history'][:-1]
    source['tasks'][0]['handoffs'][0] = dict(id=h['id'], target=h['target'], handoff_history=events,
                                             **{k:v for k,v in events[-1].items() if k not in ('at','by')})
    assert not run(source, target)[1]['ready']


if __name__ == '__main__':
    if not __debug__:
        sys.exit('Assertions required')
    suite()
    print('PASS: dispatch CLI regression')
