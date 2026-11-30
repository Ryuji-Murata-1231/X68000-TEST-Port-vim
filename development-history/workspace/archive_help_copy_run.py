from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');o=r/'tests/upstream-suite';a=r/'tests/iteration-help-list-copy'
assert o.resolve().parent == (r/'tests').resolve() and o.exists() and not a.exists()
o.rename(a)
(a/'INTERMEDIATE.md').write_text('Interrupted full run: Test_Multi_LL_Help exceeded 12 MiB when copying 6379 location-list entries to dictionaries. NOT a passing run. The fix queries size for the identical nonempty assertion. All patterns and the official runtime remain unchanged.\n')
