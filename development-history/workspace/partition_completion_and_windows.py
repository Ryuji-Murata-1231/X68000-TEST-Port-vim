from pathlib import Path
r=Path('E:/X68_DEV/projects/vim')
p=r/'tests/platform_adapt.py';s=p.read_text()
a=s.index('            # Restore the standard logical screen/options before each')
b=s.index('            # The geometry loop',a)
s=s[:a]+s[b:];p.write_text(s)
p=r/'tests/upstream_tests.py';s=p.read_text()
s=s.replace("\\'test_ins_complete.vim\\'], g:testname)", "\\'test_window_cmd.vim\\'], g:testname)",1)
anchor='    modified = modified.replace(\'timer_start(RunningWithValgrind()'
a=s.index(anchor)
block='''    completion_partition = r''' + "'''" + '''if g:testname ==# 'test_ins_complete.vim'
  let s:x68_remaining=filter(copy(s:tests), '$TEST_SKIP_PAT == "" || v:val !~ $TEST_SKIP_PAT')
  let s:x68_light=filter(copy(s:x68_remaining), 'v:val != "Test_x68_completion_timeout_bounded()"')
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
''' + "'''" + '''
    modified = modified.replace('" Execute the tests in alphabetical order.', completion_partition+'\\n" Execute the tests in alphabetical order.',1)
'''
s=s[:a]+block+s[a:];p.write_text(s);compile(s,str(p),'exec')
