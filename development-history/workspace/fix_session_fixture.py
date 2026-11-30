from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py'
s=p.read_text()
needle="            a=text.index(\"  call assert_equal('Xviewdir/' .\")"
insert='''            # Preserve all six global/local mapping and option combinations.
            # The descriptive case string is longer than Human68k's 18-byte
            # basename; use the same unique (global, option-index) tuple.
            text=text.replace('let sessionfile = "XSession_" . case', 'let sessionfile = "Xs_" . global . "_" . index(["&", "=options", "=localoptions"], option)')
'''
assert needle in s
s=s.replace(needle,insert+needle,1)
p.write_text(s)
# Thousands of filename matches in one upstream test take over three minutes
# under an interpreted 68000. Retain a finite, explicit inactivity watchdog.
p=r/'Makefile';s=p.read_text().replace('TEST_TIMEOUT ?= 180','TEST_TIMEOUT ?= 600');p.write_text(s)
