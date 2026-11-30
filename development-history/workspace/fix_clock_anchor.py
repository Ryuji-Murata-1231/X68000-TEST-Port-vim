from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/os_x68k.c');s=p.read_text()
s=s.replace('epoch=time(NULL); origin=ticks(); initialized=TRUE;', '''struct tm cal={0};
        unsigned long date=_dos_getdate(), tod=_dos_gettim2();
        cal.tm_year=((date>>9)&127)+80;
        cal.tm_mon=((date>>5)&15)-1;
        cal.tm_mday=date&31;
        cal.tm_hour=(tod>>16)&31;
        cal.tm_min=(tod>>8)&63;
        cal.tm_sec=tod&63;
        epoch=mktime(&cal); origin=ticks(); initialized=TRUE;''')
p.write_text(s)
