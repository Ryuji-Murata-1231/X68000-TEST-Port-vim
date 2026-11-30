from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
needle='    return ui_wait_for_chars_or_timer(ms,wait_chars,interrupted,ignore)==OK;'
replacement='''    static int trace_count;
    if (getenv("X68TRACE") && trace_count++<100) {
        FILE *fp=fopen("WAIT.LOG","a");
        if (fp) { fprintf(fp,"%lu ms=%ld int=%d abort=%d emsg=%d tb=%d exit=%d\\n",ticks(),ms,got_int,aborting(),did_emsg,timer_busy,exiting); fclose(fp); }
    }
'''+needle
assert needle in s;s=s.replace(needle,replacement);p.write_text(s)
p=Path('E:/X68_DEV/projects/vim/tests/check.py');s=p.read_text().replace("readfile('back.txt.bak')", "readfile('back_txt.bak')");p.write_text(s)
p=Path('E:/X68_DEV/projects/vim/tests/upstream_tests.py');s=p.read_text().replace("'set nocompatible nomore',", "'set nocompatible nomore fileformat=unix fileformats=unix,dos',")
p.write_text(s)
