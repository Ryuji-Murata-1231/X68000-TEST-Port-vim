from pathlib import Path
import shutil
p=Path('E:/X68_DEV/projects/vim')
t=p/'runtime/syntax/helpcode.vim';s=t.read_text();(p/'tests/help-performance/keyword-helpcode.vim').write_bytes(s.encode('utf-8'))
s='\n'.join('syn match x68HelpStatement "^\\s*\\zs[a-zA-Z_]\\w*"' if l.startswith('syn keyword x68HelpStatement ') else l for l in s.splitlines())+'\n'
t.write_bytes(s.encode('utf-8'))
t=p/'runtime/syntax/help.vim';s=t.read_text();(p/'tests/help-performance/keyword-help.vim').write_bytes(s.encode('utf-8'))
s=s.replace('syn sync minlines=40', 'syn sync minlines=1 maxlines=500\n" A non-indented line ends any example; reparse its beginning (including >).\nsyn sync match x68HelpSync grouphere NONE "^\\ze\\S"')
s=s.replace('syn keyword helpNote note Note NOTE Notes\nsyn keyword helpWarning WARNING Warning DEPRECATED Deprecated', '" A global keyword table makes the engine tokenize every word in prose,\n" even for contained example keywords. Use bounded matches instead.\nsyn case ignore\nsyn match helpNote "\\<notes\\=\\>"\nsyn match helpWarning "\\<warning:\\="\nsyn match helpWarning "\\<deprecated:\\="\nsyn case match')
t.write_bytes(s.encode('utf-8'))
for name in ['help.vim','helpcode.vim']:shutil.copy2(p/'runtime/syntax'/name,p/'../../shared/VIM/syntax'/name)
t=p/'tests/check.py';s=t.read_text();needle="call assert_equal('helpHeader',synIDattr(synID(6,1,1),'name'))"
more="\ncall setline(1,['example >vim']+repeat(['  let value = 42'],60)+['<','afterblock'])\ncall assert_equal('x68HelpStatement',synIDattr(synID(50,3,1),'name'))\ncall assert_equal('',synIDattr(synID(63,3,1),'name'))"
s=s.replace(needle,needle+more,1);t.write_bytes(s.encode('utf-8'))
