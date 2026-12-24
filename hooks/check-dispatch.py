"""Read-only Task Board V1 snapshot validator. Python 3.10+."""
import argparse
import json
import re
import sys
from datetime import datetime
from pathlib import Path


def require(ok, message):
    if not ok:
        raise ValueError(message)


def unique(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, f"duplicate key: {key}")
        result[key] = value
    return result


def stamp(value):
    require(re.fullmatch(r"\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(Z|[+-]\d\d:\d\d)", value), f"timestamp: {value}")
    return datetime.fromisoformat(value.replace("Z", "+00:00"))


def check(x, spec, loc):
    if 'const' in spec:
        require(x == spec['const'], loc)
    elif 'enum' in spec:
        require(x in spec['enum'], loc)
    elif spec['type'] == 'object':
        require(type(x) is dict, loc)
        missing = set(spec['required']) - x.keys()
        extra = x.keys() - spec['properties'].keys()
        require(not missing and not extra, f"{loc}: missing {missing}, unknown {extra}")
        for k, value in x.items():
            check(value, spec['properties'][k], loc + '.' + k)
    elif spec['type'] == 'array':
        require(type(x) is list and len(x) >= spec['minItems'], loc)
        for i, value in enumerate(x):
            check(value, spec['items'], f"{loc}[{i}]")
    elif spec['type'] == 'integer':
        require(type(x) is int and x >= spec['minimum'], loc)
    else:
        require(type(x) is str and re.search(spec.get('pattern', '.'), x), loc)
        if 'format' in spec:
            stamp(x)


def validate(files, package):
    schema = json.loads((package/'schema.json').read_text('utf-8-sig'))
    flow = json.loads((package/'enums.json').read_text('utf-8-sig'))['transitions']
    tasks, docs, refs, transfers = {}, set(), set(), set()
    for file in files:
        lines = file.read_text('utf-8-sig').splitlines()
        marker = chr(96)*3
        require(lines.count(marker+'task-board') == 1, f'{file}: task-board block')
        start = lines.index(marker+'task-board') + 1
        doc = json.loads('\n'.join(lines[start:lines.index(marker, start)]), object_pairs_hook=unique)
        check(doc, schema, str(file))
        project = doc['project_id'] + '/'
        key = project + doc['doc_id']
        require(key not in docs, key)
        docs.add(key)
        refs.update(doc['task_refs'])
        require(bool(doc['tasks']) == (doc['doc_type'] == 'TASK'), key + ': task ownership')
        revisions = doc['revisions']
        require(all(r['revision'] == i for i, r in enumerate(revisions, 1)) and
                len(revisions) == doc['revision'] and revisions[-1]['at'] == doc['updated_at'], key + ': revision')
        times = [stamp(r['at']) for r in revisions]
        require(times == sorted(times), key + ': revision order')
        for task in doc['tasks']:
            tid = project + task['task_id']
            require(tid not in tasks, 'duplicate '+tid)
            tasks[tid] = task
            history = task['history']
            status = task['status']
            require(history[0]['status'] == 'TODO' and history[-1]['status'] == status and
                    history[-1]['at'] == task['updated_at'] and stamp(task['updated_at']) <= times[-1], tid + ': history')
            for old, new in zip(history, history[1:]):
                require(stamp(old['at']) <= stamp(new['at']) and (old['status'] == new['status']
                        or new['status'] in flow[old['status']]), tid + ': illegal transition')
                if new['status'] in ('ACCEPTED','CLOSED','CANCELLED'):
                    require(new['by'].startswith('HUMAN:'), tid + ': human decision')
            require(('blocker' in task) == (status in ('BLOCKED','PAUSED')), tid + ': blocker')
            if status in ('PENDING_REVIEW','PENDING_TEST','PENDING_ACCEPTANCE','ACCEPTED','CLOSED','REWORK'):
                require(task.get('result') and task['evidence'], tid + ': result/evidence')
            if status in ('PENDING_ACCEPTANCE','ACCEPTED','CLOSED'):
                require(task['verification'] == 'PASS', tid + ': not verified')
            if status in ('PENDING_REVIEW','PENDING_TEST','PENDING_ACCEPTANCE','ACCEPTED','CLOSED'):
                require(task['document_sync'] == 'SYNCED', tid + ': not synced')
            for h in task.get('handoffs', []):
                hid = project + h['id']
                require(hid not in transfers, 'duplicate '+hid)
                transfers.add(hid)
                if h['status'] == 'CONFIRMED':
                    require(h.get('confirmed_by') and h.get('confirmed_at') and
                            h.get('confirmed_version') == h['version'], hid + ': confirmation')
                else:
                    require(not any(k.startswith('confirmed_') for k in h), hid + ': stale confirmation')
    require(not refs.difference(tasks), f'unresolved task_refs: {refs.difference(tasks)}')
    graph = {k: set(t['dependencies']) for k, t in tasks.items()}
    for k, task in tasks.items():
        project, local = k.split('/')
        parent = task.get('parent_id')
        require(parent == (local.split('-ST')[0] if '-ST' in local else None), k + ': parent')
        if parent:
            pk = project+'/'+parent
            require(pk in tasks and tasks[pk]['feature_id'] == task['feature_id'], k + ': parent scope')
            graph[pk].add(k)
            require(tasks[pk]['status'] != 'CLOSED' or task['status'] in ('CLOSED','CANCELLED'), k + ': open child')
        for h in task.get('handoffs', []):
            require(h['target'] in tasks and k in tasks[h['target']]['dependencies'], k + ': handoff target')
    done = set()

    def visit(k, stack):
        if k in done:
            return
        require(k in tasks and k not in stack, 'missing or cyclic: '+k)
        for dep in graph[k]:
            visit(dep, stack | {k})
        done.add(k)

    for k in tasks:
        visit(k, set())
    output = []
    for k, task in tasks.items():
        reasons = []
        for dep in task['dependencies']:
            source = tasks[dep]
            if source['status'] != 'CLOSED' or source['document_sync'] != 'SYNCED':
                reasons.append(dep)
            if dep.split('/')[0] != k.split('/')[0]:
                links = [h for h in source.get('handoffs', []) if h['target'] == k]
                if not links or any(h['status'] != 'CONFIRMED' for h in links):
                    reasons.append('handoff:'+dep)
        if task['document_sync'] != 'SYNCED':
            reasons.append('sync')
        require(not reasons or task['status'] in ('TODO','BLOCKED','PAUSED','CANCELLED'), k + ': ' + str(reasons))
        output.append(dict(key=k, status=task['status'], ready=task['status']=='TODO' and not reasons,
                           reasons=reasons))
    return output


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--package', type=Path, default=Path(__file__).resolve().parents[1]/'01_流程规范'/'任务调度V1')
    parser.add_argument('files', nargs='+', type=Path)
    args = parser.parse_args()
    try:
        for row in validate(args.files, args.package):
            print(json.dumps(row, ensure_ascii=False))
    except (OSError, ValueError, KeyError, RecursionError) as error:
        sys.exit(f'INVALID: {error}')
