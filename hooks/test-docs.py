"""Offline migration regression using temporary synthetic documents."""
import subprocess
import sys
import tempfile
from pathlib import Path


def run(*args):
    p = subprocess.run([sys.executable, '-X', 'utf8', str(tool), str(root), *args],
                       capture_output=True, encoding='utf-8')
    assert p.returncode in (0, 1) and not p.stderr, p.stderr
    return p.returncode, p.stdout


tool = Path(__file__).with_name('check-docs.py')
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    assert run()[0] == 1
    for i in range(9):
        folder = root / ('00_项目治理' if not i else f'{i:02}_阶段')
        folder.mkdir()
        (folder / 'README.md').touch()
    paths = [root / '00_项目治理' / (s + '.md') for s in ('项目推进主控', '模块', '复核')]
    for f in paths:
        f.write_text('[记录](<../04_阶段/a b.md>)', encoding='utf8')
    assert run()[1].count('目标不存在') == 3
    (root / '04_阶段/a b.md').touch()
    for name in ('99_历史资料', '备份_旧', '模板'):
        (root / name).mkdir()
        (root / name / 'old.md').write_text('[x](missing)', encoding='utf8')
    (root / '原入口备份.md').write_text('[x](missing)', encoding='utf8')
    assert '单列快照' in run()[1]
    header = '> 文档编号（DOC-功能编号-三位流水号）：DOC-A-001 ｜ 功能编号：A'
    paths[0].write_text(header + '\n~~~\n[x](missing)\n~~~', encoding='utf8')
    assert run()[0] == 0
    paths[1].write_text(header, encoding='utf8')
    assert '重复编号' in run()[1]
    paths[1].write_text('> 文档编号：____', encoding='utf8')
    assert '未填文档编号' in run()[1]
    assert run('--links-only')[0] == 0
print('Document checks PASS')
