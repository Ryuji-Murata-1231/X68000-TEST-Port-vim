from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'prepare.py';s=p.read_text();anchor="patchdir=root/'patches'";code="""# A zero-time poll can cross an IOCS timer tick before its first wait.
# Negative callback time means infinite wait, so clamp an expired finite
# deadline on the first iteration as well as subsequent iterations.
f=(up/'src/ui.c').read_text()
needle='\\tdid_call_wait_func = TRUE;\\n\\tif (wait_func(wait_time, &interrupted, FALSE))'
replacement='\\tif (wtime >= 0 && wait_time < 0)\\n\\t    wait_time = 0;\\n'+needle
assert needle in f
f=f.replace(needle,replacement,1)
put(src/'ui.c',f)

""";assert anchor in s;s=s.replace(anchor,code+anchor);s=s.replace("changed=['vim9script.c'", "changed=['ui.c','vim9script.c'");p.write_text(s)
p=r/'tests/check.py';s=p.read_text();anchor="  results.append('version')";code="""  ex('poll',r'''for i in range(2000)
  call assert_equal(0, getchar(0))
endfor
''')
  results.append('poll')
""";assert anchor in s;s=s.replace(anchor,anchor+'\n'+code);p.write_text(s)
print('expired finite input polls clamped, regression added')
