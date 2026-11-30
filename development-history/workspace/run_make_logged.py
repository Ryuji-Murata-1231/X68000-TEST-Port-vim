from pathlib import Path
import subprocess,time,json,sys
r=Path('/e/X68_DEV/projects/vim'); target=sys.argv[1]; stem=sys.argv[2]
start=time.monotonic()
with (r/'logs'/(stem+'.log')).open('wb') as output:
 result=subprocess.run(['make',target],cwd=r,stdout=output,stderr=subprocess.STDOUT)
(r/'logs'/(stem+'-exit.json')).write_text(json.dumps({'command':['make',target],'exit_code':result.returncode,'elapsed_seconds':time.monotonic()-start},indent=2)+'\n')
print('make '+target+' exit='+str(result.returncode),flush=True)
sys.exit(result.returncode)
