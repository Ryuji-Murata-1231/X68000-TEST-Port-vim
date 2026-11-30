"""Read upstream identity from a checkout or a verified source archive."""
from pathlib import Path
import re
import subprocess

def source_commit(source):
    source=Path(source)
    if (source/'.git').exists():
        return subprocess.check_output(['git','-C',str(source),'rev-parse','HEAD'],text=True).strip()
    marker=source/'.source-commit'
    if marker.exists():
        value=marker.read_text(encoding='ascii').strip()
        if re.fullmatch('[0-9a-f]{40}',value): return value
    raise RuntimeError(f'Missing upstream identity in {source}; run bootstrap_sources.py or use the pinned Git checkout')
