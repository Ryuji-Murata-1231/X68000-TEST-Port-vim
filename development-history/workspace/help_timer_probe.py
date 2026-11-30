from pathlib import Path
p=Path('E:/X68_DEV/projects/vim')
t=p/'runtime/syntax/helpcode.vim';s=t.read_text().replace(' contained ', ' ');t.write_text(s)
t=p/'tests/help-performance/run_upstream.py';s=t.read_text().replace('from pathlib import Path', 'from pathlib import Path\nimport sys').replace("script=source.read_text()", "sys.path.insert(0,str(source.parent))\nscript=source.read_text()");t.write_text(s)
t=p/'os_x68k.c';s=t.read_text();(p/'tests/help-performance/pre-timer-os.c').write_text(s)
s=s.replace('static int regexp_timer_active;', 'static int regexp_timer_active;\nstatic unsigned long redraw_started, redraw_io_ticks;\nstatic unsigned long redraw_writes;')
s=s.replace('    regexp_expired=0;', '    redraw_started=ticks(); redraw_io_ticks=0; redraw_writes=0;\n    regexp_expired=0;',1)
s=s.replace('void stop_timeout(void) { regexp_timer_active=FALSE; }', '''void stop_timeout(void) {
    if (regexp_timer_active) {
        FILE *f=fopen("HTIME.LOG","a");
        if (f) { fprintf(f,"total_cs=%lu io_cs=%lu writes=%lu expired=%d\\n",ticks()-redraw_started,redraw_io_ticks,redraw_writes,regexp_expired); fclose(f); }
    }
    regexp_timer_active=FALSE;
}''')
s=s.replace('        int n = _dos_write(1, (const char *)s, len);', '''        unsigned long io_start=regexp_timer_active ? ticks() : 0;
        int n = _dos_write(1, (const char *)s, len);
        if (regexp_timer_active) {
            unsigned long elapsed=ticks()-io_start;
            redraw_io_ticks+=elapsed; ++redraw_writes;
            regexp_deadline+=elapsed;
        }''')
t.write_text(s)
