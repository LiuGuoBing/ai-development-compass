"""Read-only checks for one project documentation tree. Python 3.10+."""
import argparse
import re
from pathlib import Path
from urllib.parse import unquote

LINK = re.compile(r'\]\((<[^>]+>|[^\s()]+)(?:\s+"[^"]*")?\)')
HEADER = re.compile(r'^>\s*文档编号[^：:]*[：:]\s*([^｜|]*)')
FENCE = re.compile(r'^\s*(`{3,}|~{3,})')


def check(root, skip, links_only):
    seen = {}
    if not links_only:
        for i in range(9):
            dirs = [p for p in root.glob(f'{i:02}_*') if p.is_dir()]
            if len(dirs) != 1:
                yield f'{i:02} 阶段目录数量 {len(dirs)}'
            elif not any(dirs[0].rglob('*.md')):
                yield f'{dirs[0].name} 缺少正文或 README'
        if not (root / '00_项目治理/项目推进主控.md').is_file():
            yield '缺少项目推进主控'
    for file in sorted(root.rglob('*.md')):
        rel = file.relative_to(root)
        if file.name in skip or file.stem.endswith('备份'):
            print(f'单列快照或排除项 {rel}')
            continue
        if any(p in skip or p.startswith(('.', '备份_', '99_')) for p in rel.parts):
            continue
        if re.match(r'(?:T\d\d_)?模板_', file.name) or file.is_symlink():
            continue
        fence = ''
        for n, line in enumerate(file.read_text(encoding='utf-8-sig').splitlines(), 1):
            mark = FENCE.match(line)
            if fence:
                if line.strip().startswith(fence) and not line.strip().strip(fence[0]):
                    fence = ''
                continue
            if mark:
                fence = mark[1]
                continue
            where = f'{rel}:{n}'
            head = HEADER.match(line)
            if head and not links_only:
                key = head[1].strip()
                if not key or re.fullmatch(r'[_—-]+', key) or '<' in key:
                    yield f'{where} 未填文档编号'
                elif key in seen:
                    yield f'{where} 重复编号 {key}，首次见 {seen[key]}'
                else:
                    seen[key] = where
            for match in LINK.finditer(re.sub(r'`[^`]*`', '', line)):
                dest = re.split('[?#]', match[1].strip('<>'))[0]
                if not dest or re.match(r'^(?:[\w+.-]+:|[/\\])', dest):
                    continue
                if not (file.parent / unquote(dest)).exists():
                    yield f'{where} 目标不存在 {dest}'


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('root', type=Path)
    cli.add_argument('--skip', action='append', default=[])
    cli.add_argument('--links-only', action='store_true')
    args = cli.parse_args()
    if not args.root.is_dir():
        cli.error('文档根目录不存在')
    errors = list(check(args.root, {'模板', *args.skip}, args.links_only))
    for error in errors:
        print(error)
    print(f'问题数 {len(errors)}')
    raise SystemExit(int(bool(errors)))
