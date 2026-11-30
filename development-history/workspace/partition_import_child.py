from pathlib import Path
r=Path('E:/X68_DEV/projects/vim');p=r/'tests/upstream_tests.py';s=p.read_text();(r/'tests/upstream-suite/harness-at-start.py').write_text(s)
anchor="    modified = modified.replace('timer_start(RunningWithValgrind() ? 90000 : 45000,'"
pos=s.index(anchor)
insert='''    import_partition = r\'''if g:testname ==# 'test_vim9_import.vim'
  let s:x68_remaining=filter(copy(s:tests), '$TEST_SKIP_PAT == "" || v:val !~ $TEST_SKIP_PAT')
  let s:x68_light=filter(copy(s:x68_remaining), 'v:val != "Test_vim9_autoload_error()"')
  if !empty(s:x68_light)
    let s:tests=s:x68_light
  else
    let s:tests=s:x68_remaining
    for s:x68_other in g:x68_alltests
      if index(s:tests,s:x68_other) < 0
        execute 'delfunction ' .. substitute(s:x68_other, '()$', '', '')
      endif
    endfor
  endif
endif
\'''
    modified = modified.replace('" Execute the tests in alphabetical order.', import_partition+'\\n" Execute the tests in alphabetical order.',1)
'''
s=s[:pos]+insert+s[pos:];p.write_text(s);compile(s,str(p),'exec')
