from pathlib import Path
import shutil

stage=Path(__file__).parent
project=Path('E:/X68_DEV/projects/vim')
for filename in ['upstream_tests.py','upstream_report.py']:
    shutil.copy2(stage/filename,project/'tests'/filename)
make=project/'Makefile'
text=make.read_text()
text=text.replace('.PHONY: all run deploy deploy-runtime clean prepare check', '.PHONY: all run deploy deploy-runtime clean prepare check test')
if 'TEST_JOBS ?=' not in text:
    text=text.replace('PYTHON ?= python3\n','PYTHON ?= python3\nTEST_JOBS ?= 4\nTEST_TIMEOUT ?= 45\n')
if '\ntest: vim.x tools/run68.exe\n' not in text:
    text=text.replace('check: vim.x tools/run68.exe\n\t$(PYTHON) tests/check.py\n', 'check: vim.x tools/run68.exe\n\t$(PYTHON) tests/check.py\ntest: vim.x tools/run68.exe\n\t$(PYTHON) tests/upstream_tests.py --all --jobs $(TEST_JOBS) --timeout $(TEST_TIMEOUT)\n')
make.write_text(text)
print('Installed upstream test runner/report and make test target')
