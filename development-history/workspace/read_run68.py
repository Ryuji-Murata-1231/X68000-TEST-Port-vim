"""Read CPU state of this task's own run68 process for offline debugging."""
import ctypes as c,struct,sys,json
pid=int(sys.argv[1]);base=int(sys.argv[2])
k=c.WinDLL('kernel32',use_last_error=True)
k.OpenProcess.argtypes=[c.c_uint32,c.c_int,c.c_uint32];k.OpenProcess.restype=c.c_void_p
k.ReadProcessMemory.argtypes=[c.c_void_p,c.c_void_p,c.c_void_p,c.c_size_t,c.POINTER(c.c_size_t)]
k.CloseHandle.argtypes=[c.c_void_p]
h=k.OpenProcess(0x10,False,pid)
if not h:raise c.WinError(c.get_last_error())
thread=None
if len(sys.argv)>3:
 k.OpenThread.argtypes=[c.c_uint32,c.c_int,c.c_uint32];k.OpenThread.restype=c.c_void_p
 k.SuspendThread.argtypes=[c.c_void_p];k.ResumeThread.argtypes=[c.c_void_p]
 thread=k.OpenThread(2,False,int(sys.argv[3]))
 if not thread:raise c.WinError(c.get_last_error())
 if k.SuspendThread(thread)==0xffffffff:raise c.WinError(c.get_last_error())
def read(address,size):
 b=c.create_string_buffer(size);n=c.c_size_t()
 if not k.ReadProcessMemory(h,address,b,size,c.byref(n)):raise c.WinError(c.get_last_error())
 return b.raw
def u32(rva):return struct.unpack('<I',read(base+rva,4))[0]
try:
 memory=struct.unpack('<Q',read(base+0x4ea58,8))[0]
 pc=u32(0x4ecb8);nest=u32(0x4eb80)
 psps=struct.unpack('<20I',read(base+0x4ec60,80))
 regs=struct.unpack('<8I',read(base+0x4ece0,32))
 guestbase=psps[nest]+256
 stack=read(memory+regs[7],2048)
 data={'pid':pid,'pc':hex(pc),'nest':nest,'guestbase':hex(guestbase),'elf_pc':hex(pc-guestbase),'psps':[hex(x) for x in psps[:nest+1]],'a':[hex(x) for x in regs],'stack':[hex(x) for x in struct.unpack('>512I',stack)],'code':read(memory+pc,32).hex()}
 for name,offset in [('HSTA',0x3a230c),('HEND',0x3a2318),('HMAX',0x3a2314),('PSTA',0x3a22ec)]:
  data[name]=hex(struct.unpack('>I',read(memory+guestbase+offset,4))[0])
 data['mallinfo']=struct.unpack('>10I',read(memory+guestbase+0x3a106c,40))
 data['av']=list(map(hex,struct.unpack('>16I',read(memory+guestbase+0x396f98,64))))
 strings=[]
 for name,offset in [('cached_pattern',0x398342),('cached_encoding',0x39833e)]:
  ptr=struct.unpack('>I',read(memory+guestbase+offset,4))[0]
  data[name]=read(memory+ptr,256).split(b'\0')[0].decode('latin1') if ptr else None
 for ptr in struct.unpack('>100I',stack[:400]):
  if int(data['HSTA'],16)<=ptr<int(data['HEND'],16)-512:
   raw=read(memory+ptr,512).split(b'\0')[0]
   if raw and all(x>=32 and x<127 or x in (9,10,13) for x in raw):strings.append([hex(ptr),raw.decode('ascii')])
 data['stack_strings']=strings
 heap=int(data['HSTA'],16);end=int(data['HEND'],16);chunks=[];total=collections=0
 for i in range(300000):
  if heap+8>end:break
  prev,size=struct.unpack('>2I',read(memory+heap,8));length=size&~7
  if length<8 or heap+length>end: chunks.append((hex(heap),hex(prev),hex(size),'invalid'));break
  total+=length
  if length>100000:chunks.append((hex(heap),length))
  heap+=length
 data['large_chunks']=chunks;data['chunk_count']=i;data['chunk_bytes']=total
 print(json.dumps(data,indent=2))
finally:
 if thread:k.ResumeThread(thread);k.CloseHandle(thread)
 k.CloseHandle(h)
