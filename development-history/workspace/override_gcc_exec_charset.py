from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
(r/'vim-utf8.specs').write_text('''# elf2x68k's installed specs append cp932 after ordinary command-line flags.
# Override only the execution character set, preserving its Human68k ABI.
*cc1_options:
+ -fexec-charset=UTF-8

''')
p=r/'Makefile';s=p.read_text();s=s.replace('-finput-charset=UTF-8 -fexec-charset=UTF-8 ', '-finput-charset=UTF-8 -fexec-charset=UTF-8 -specs=vim-utf8.specs ',1);s=s.replace('$(OBJECTS): Makefile','$(OBJECTS): Makefile vim-utf8.specs',1);p.write_text(s)
