#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
python3 - "$ROOT" <<'PY'
import pathlib, sys
try:
    import yaml
except ImportError:
    raise SystemExit('validate-skills.sh requires PyYAML')
root = pathlib.Path(sys.argv[1])
expected = ['skills/daily-contract/SKILL.md', 'skills/say-do-gap/SKILL.md']
public_files = [root / 'README.md', root / 'AGENT-ADAPTERS.md', root / '.claude-plugin/marketplace.json']
public_files += [root / rel for rel in expected]
private_markers = ('/' + 'Users/', '/' + 'home/', '@' + 'gmail.com', 'J' + 'evon')
for p in public_files:
    if not p.is_file(): raise SystemExit(f'{p.relative_to(root)}: missing public file')
    text = p.read_text(encoding='utf-8')
    if any(token in text for token in private_markers): raise SystemExit(f'{p.relative_to(root)}: private material detected')

for rel in expected:
    p = root / rel
    text = p.read_text(encoding='utf-8')
    if not text.startswith('---\n') or '\n---\n' not in text[4:]: raise SystemExit(f'{rel}: invalid frontmatter')
    end = text.find('\n---\n', 4)
    fm = yaml.safe_load(text[4:end])
    if not isinstance(fm, dict) or not fm.get('name') or not fm.get('description'): raise SystemExit(f'{rel}: missing metadata')
    if not fm.get('version') or not fm.get('license') or not fm.get('platforms'): raise SystemExit(f'{rel}: incomplete metadata')
    if not text[end+5:].strip(): raise SystemExit(f'{rel}: empty body')
    for section in ('## When to Use','## Prerequisites','## Procedure','## Output Contract','## Pitfalls','## Verification'):
        if section not in text: raise SystemExit(f'{rel}: missing {section}')
    private_markers = ('/' + 'Users/', '/' + 'home/', '@' + 'gmail.com', 'J' + 'evon')
    if any(token in text for token in private_markers): raise SystemExit(f'{rel}: private material detected')
    forbidden = ('Claude skill', 'Hermes skill', 'Codex skill', 'requires Claude', 'requires Hermes', 'requires Codex')
    if any(token.lower() in text.lower() for token in forbidden): raise SystemExit(f'{rel}: vendor lock-in framing detected')
print('validated 2 skills and public privacy/vendor checks')
PY
