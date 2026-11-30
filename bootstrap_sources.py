#!/usr/bin/env python3
"""Unpack the verified, pinned source archives into an X68_DEV layout."""
from pathlib import Path
import argparse
import hashlib
import json
import tarfile

def main():
    project=Path(__file__).resolve().parent
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=project.parent.parent,help='X68_DEV root (default: two directories above this project)')
    parser.add_argument('--check-only',action='store_true',help='verify archives without extracting')
    args=parser.parse_args()
    vendor=project/'vendor'
    info=json.loads((vendor/'SOURCES.json').read_text(encoding='utf-8'))
    for name,digest in info['archives'].items():
        assert hashlib.sha256((vendor/name).read_bytes()).hexdigest()==digest,name
    print('PASS: pinned source archive SHA256 checks')
    if args.check_only: return
    sources=args.root.resolve()/'sources'
    downloads=args.root.resolve()/'downloads'
    archives=[('vim-source.tar.gz','vim',info['vim']['commit']),('run68x-source.tar.gz','run68x-vim-reference',info['run68x']['commit']),('libiconv-1.19.1.tar.gz','libiconv-1.19.1',None)]
    # Complete all existence/path checks before writing any source directory.
    for name,folder,commit in archives:
        if (sources/folder).exists():
            raise SystemExit(f'Already exists: {sources/folder}; keep the existing source tree or choose an empty --root')
        with tarfile.open(vendor/name,'r:gz') as tar:
            for member in tar:
                parts=Path(member.name).parts
                if not parts or parts[0]!=folder or '..' in parts or Path(member.name).is_absolute():
                    raise SystemExit(f'Invalid archive member: {member.name}')
    sources.mkdir(parents=True,exist_ok=True)
    for name,folder,commit in archives:
        with tarfile.open(vendor/name,'r:gz') as tar:
            tar.extractall(sources,filter='data')
        if commit:
            (sources/folder/'.source-commit').write_text(commit+'\n',encoding='ascii')
        print('Extracted:',sources/folder)
    import shutil
    downloads.mkdir(parents=True,exist_ok=True)
    shutil.copy2(vendor/'libiconv-1.19.1.tar.gz',downloads/'libiconv-1.19.1.tar.gz')

if __name__=='__main__': main()
