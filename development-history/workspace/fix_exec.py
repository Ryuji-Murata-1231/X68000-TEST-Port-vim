from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/prepare_run68.py')
s=p.read_text()
point='p.write_text(s,encoding="utf-8")'
patch='''# DOS EXEC must preserve the parent's registers except D0 (exit status).
# The Newlib wrapper relies on D2/A2 surviving, and children use both.
context = """
static Long exec_rd[NEST_MAX][8], exec_ra[NEST_MAX][7];
static void SaveExecRegisters(void) {
  memcpy(exec_rd[nest_cnt], rd, sizeof exec_rd[0]);
  memcpy(exec_ra[nest_cnt], ra, sizeof exec_ra[0]);
}
static void RestoreExecRegisters(void) {
  memcpy(rd + 1, exec_rd[nest_cnt] + 1, sizeof(Long) * 7);
  memcpy(ra, exec_ra[nest_cnt], sizeof exec_ra[0]);
}

"""
s=s.replace('// DOS _EXIT、DOS _EXIT2', context+'// DOS _EXIT、DOS _EXIT2',1)
s=s.replace('  nest_pc[nest_cnt] = pc;', '  SaveExecRegisters();\\n  nest_pc[nest_cnt] = pc;')
s=s.replace('  nest_cnt--;\\n  pc = nest_pc[nest_cnt];', '  nest_cnt--;\\n  RestoreExecRegisters();\\n  pc = nest_pc[nest_cnt];',1)
s=s.replace('      nest_cnt--;\\n      pc = nest_pc[nest_cnt];', '      nest_cnt--;\\n      RestoreExecRegisters();\\n      pc = nest_pc[nest_cnt];',1)
# Mode 2 returns the resolved filename and an empty command tail when absent.
start=s.index('static Long Exec2(Long nm, Long cmd, Long env) {')
end=s.index('static Long Exec3(',start)
part=s[start:end].replace("  char* p = name_ptr;", "  cmd_ptr[0] = cmd_ptr[1] = 0;\\n  char* p = name_ptr;")
part=part.replace('  if (fp == NULL) {\\n    return 0;', '  if (fp == NULL) {\\n    return -2;')
s=s[:start]+part+s[end:]

'''
assert point in s
s=s.replace(point,patch+point)
p.write_text(s)
