" Human68k runtime adapter, distributed under the Vim license.
" Use legacy autocommands to avoid the full Vim9 dist/ft.vim initializer.
if exists('did_load_filetypes')
  finish
endif
let did_load_filetypes = 1
augroup filetypedetect
  autocmd BufNewFile,BufRead *.c,*.h setfiletype c
  autocmd BufNewFile,BufRead *.cpp,*.cc,*.cxx,*.hpp,*.hh,*.hxx setfiletype cpp
  autocmd BufNewFile,BufRead *.s,*.asm setfiletype asm
  autocmd BufNewFile,BufRead Makefile,makefile,*.mak,*.mk setfiletype make
  autocmd BufNewFile,BufRead *.py,*.pyw setfiletype python
  autocmd BufNewFile,BufRead *.sh,*.bash setfiletype sh
  autocmd BufNewFile,BufRead *.vim,_vimrc,.vimrc,VIMRC setfiletype vim
  autocmd BufNewFile,BufRead *.lua setfiletype lua
  autocmd BufNewFile,BufRead *.rb setfiletype ruby
  autocmd BufNewFile,BufRead *.pl,*.pm setfiletype perl
  autocmd BufNewFile,BufRead *.rs setfiletype rust
  autocmd BufNewFile,BufRead *.go setfiletype go
  autocmd BufNewFile,BufRead *.java setfiletype java
  autocmd BufNewFile,BufRead *.js,*.mjs setfiletype javascript
  autocmd BufNewFile,BufRead *.ts,*.tsx setfiletype typescript
  autocmd BufNewFile,BufRead *.html,*.htm setfiletype html
  autocmd BufNewFile,BufRead *.css setfiletype css
  autocmd BufNewFile,BufRead *.xml setfiletype xml
  autocmd BufNewFile,BufRead *.json setfiletype json
  autocmd BufNewFile,BufRead *.yaml,*.yml setfiletype yaml
  autocmd BufNewFile,BufRead *.md,*.markdown setfiletype markdown
  autocmd BufNewFile,BufRead *.tex setfiletype tex
  autocmd BufNewFile,BufRead *.ini setfiletype dosini
  autocmd BufNewFile,BufRead *.bat setfiletype dosbatch
augroup END
