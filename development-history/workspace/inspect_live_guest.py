"""Read-only debugger for this project's explicitly selected run68 process."""
import ctypes as c,struct,sys,json
from pathlib import Path
pid=int(sys.argv[1]);base=int(sys.argv[2]);delta=int(sys.argv[3]) if len(sys.argv)>3 else 124;r=Path('E:/X68_DEV/projects/vim')
k=c.WinDLL('kernel32',use_last_error=True);k.OpenProcess.argtypes=[c.c_ulong,c.c_int,c.c_ulong];k.OpenProcess.restype=c.c_void_p
k.ReadProcessMemory.argtypes=[c.c_void_p,c.c_void_p,c.c_void_p,c.c_size_t,c.POINTER(c.c_size_t)];k.CloseHandle.argtypes=[c.c_void_p]
h=k.OpenProcess(0x10,False,pid)
if not h:raise c.WinError(c.get_last_error())
def read(addr,n):
 b=c.create_string_buffer(n);got=c.c_size_t()
 if not k.ReadProcessMemory(h,addr,b,n,c.byref(got)):raise c.WinError(c.get_last_error())
 return b.raw
def host(offset,n=4):return read(base+offset,n)
try:
 mem=struct.unpack('<Q',host(0x4ea58,8))[0];pc=struct.unpack('<I',host(0x4ecb8))[0];nest=struct.unpack('<I',host(0x4eb80))[0]
 psps=struct.unpack('<20I',host(0x4ec60,80));origin=psps[nest]+256
 guest=read(mem,12*1024*1024)
 def be(at):return struct.unpack_from('>I',guest,at)[0]
 def string(at):return guest[at:at+90].split(b'\0')[0].decode('latin1')
 syms={line.split()[2]:int(line.split()[0],16) for line in (r/'logs/vim-symbols.txt').read_text().splitlines() if len(line.split())==3}
 regs=struct.unpack('<8I',host(0x4ece0,32))
 out={'pid':pid,'pc':hex(pc),'elf_pc':hex(pc-origin),'origin':hex(origin),'nest':nest,'stack_pc':[hex(be(a)-origin+delta) for a in range(regs[7],regs[7]+2048,2) if origin<be(a)<origin+0x380000],'candidates':[]}
 for name in ['State','need_wait_return','no_wait_return','exmode_active','got_int','msg_silent','emsg_silent','did_emsg','called_emsg','p_more','ex_normal_busy','typebuf','p_enc','last_msg_hist']:
  if name in syms:
   value=be(origin+syms[name]-delta);out[name]=value
   if name=='p_enc':out['encoding']=string(value)
 # Earlier diagnostics can be running the immediately preceding build.
 # Scan nearby BSS pointers, requiring a plausible buffer number and lines.
 seen=set()
 for addr in range(origin+syms['curbuf']-4096,origin+syms['curbuf']+4096,2):
  ptr=be(addr)
  if ptr in seen or ptr<origin+0x380000 or ptr+96>=len(guest):continue
  seen.add(ptr);lines=be(ptr)
  if not 1000<lines<4000000:continue
  fname=be(ptr+92)
  if fname and not origin<fname<len(guest)-90:continue
  name=string(fname) if fname else ''
  if not all(32<=ord(x)<127 for x in name):continue
  out['candidates'].append({'global_delta':addr-origin-syms['curbuf'],'buffer':hex(ptr),'lines':lines,'name':name})
 hist=[]
 ptr=be(origin+syms['first_msg_hist']-delta) if 'first_msg_hist' in syms else 0
 for _ in range(500):
  if ptr<origin or ptr+12>=len(guest):break
  msg=be(ptr+4)
  if 0<msg<len(guest):hist.append(guest[msg:msg+1800].split(b'\0')[0].decode('utf8',errors='replace'))
  ptr=be(ptr)
 out['messages']=hist[-12:]
 out['heap']={n:be(origin+syms[n]-delta) for n in ['_SSTA','_SEND','_HSTA','_HEND','__malloc_sbrk_base','__malloc_max_total_mem','__malloc_max_sbrked_mem'] if n in syms}
 if '__malloc_current_mallinfo' in syms:out['mallinfo']=[be(origin+syms['__malloc_current_mallinfo']-delta+4*i) for i in range(10)]
 print(json.dumps(out,indent=2))
finally:k.CloseHandle(h)
