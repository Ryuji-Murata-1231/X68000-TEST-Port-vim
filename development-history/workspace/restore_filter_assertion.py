from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text();a=s.index('            # Harness sets helpfile explicitly.');b=s.index("        elif filename=='test_regexp_utf8.vim':",a);s=s[:a]+s[b:];p.write_text(s)
print('original help-option filter assertion restored')
