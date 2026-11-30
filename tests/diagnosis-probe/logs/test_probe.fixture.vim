func Test_x68_probe()
  call writefile([&rtp, &hf, string(glob($VIMRUNTIME .. '/doc/*.txt',0,1)), string(glob($VIMRUNTIME .. '/doc/*',0,1)), string(filereadable($VIMRUNTIME .. '/doc/help.txt')), &columns .. 'x' .. &lines], 'diagglob.txt')
  try
    helpgrep window
    call writefile([string(len(getqflist()))], 'diaghelp.txt')
  catch
    call writefile([v:exception], 'diaghelp.txt')
  endtry
endfunc
