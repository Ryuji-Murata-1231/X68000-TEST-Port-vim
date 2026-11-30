from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare_run68.py';s=p.read_text();needle="h=dst/'src/run68.h';ht=h.read_text(encoding='utf8').replace('  bool is_opened;', '  bool is_opened;\\n  bool is_console;');h.write_text(ht,encoding='utf8')"
assert needle in s
s=s.replace(needle,needle+"\n# Match Newlib OPEN_MAX and the documented FILES=64 guest configuration.\nht=h.read_text(encoding='utf8').replace('#define FILE_MAX 20', '#define FILE_MAX 64');h.write_text(ht,encoding='utf8')")
p.write_text(s)
p=r/'tests/platform_adapt.py';s=p.read_text();needle="                variants.append(case.replace('CheckLegacyAndVim9Success',helper))"
assert needle in s;s=s.replace(needle,"                if suffix == '_script':\n                    # Preserve every comparison and depth; avoid quadratic\n                    # inferred nested type copies in the 12 MiB address space.\n                    case=re.sub(r'VAR (d[1-4]) =', r'VAR \\1: dict<any> =', case)\n"+needle)
p.write_text(s)
