from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
a=s.index('    static int trace_count;',s.index('static int wait_with_timers'))
b=s.index('\n}',a)
s=s[:a]+'''    int change=typebuf.tb_change_cnt;
    int ready=ui_wait_for_chars_or_timer(ms,wait_chars,interrupted,ignore)==OK;
    /* inchar_loop must return to vgetc when feedkeys() changes typeahead,
     * even when no raw console bytes were read. */
    return ready || typebuf_changed(change);'''+s[b:]
p.write_text(s)
