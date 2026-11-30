from pathlib import Path
p=Path('E:/X68_DEV/projects/vim/tests/platform_adapt.py');s=p.read_text()
s=s.replace("set spellsuggest+=timeout:0", "let &spellsuggest='timeout:0,' .. &spellsuggest")
# These Python strings delimit the injected Vim command with single quotes.
s=s.replace("'\\n  let &spellsuggest='timeout:0,' .. &spellsuggest\\n'", '"\\n  let &spellsuggest=\'timeout:0,\' .. &spellsuggest\\n"')
s=s.replace("+'set spellsuggest+=timeout:0'", '+"let &spellsuggest=\'timeout:0,\' .. &spellsuggest"')
s=s.replace("+'let &spellsuggest='timeout:0,' .. &spellsuggest'", '+"let &spellsuggest=\'timeout:0,\' .. &spellsuggest"')
# shortname uses an extension even for a backup of an extensionless file.
s=s.replace("text=text.replace('Xwfcfile','Xwfcfil').replace('Xwf2file_conversion_err','Xwf2con')", "text=text.replace('Xwfcfile','Xwfcfil').replace('Xwf2file_conversion_err','Xwf2con')\n            text=text.replace(\"'Xwfcfil' .. &backupext\", \"'Xwfcfil.' .. &backupext\").replace('Xwf2con~','Xwf2con.~')")
p.write_text(s)
compile(s,str(p),'exec')
