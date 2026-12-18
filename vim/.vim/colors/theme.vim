set background=dark
highlight clear
if exists("syntax_on")
	syntax reset
endif
let g:colors_name = "theme"

if filereadable(expand('~/.vim/colors/palette.vim'))
	source ~/.vim/colors/palette.vim
endif

let s:bg	= get(g:,	'theme_bg',		'#001216')
let s:main	= get(g:,	'theme_main',		'#1295a1')
let s:accent	= get(g:,	'theme_accent',		'#11a065')
let s:main_mute	= get(g:,	'theme_main_mute',	'#0f5a60')

function! s:paint(group, fg, bg, attr)
	let l:cmd = 'highlight ' . a:group
	if a:fg !=# ''
		let l:cmd .= ' guifg=' . a:fg
	endif
	if a:bg !=# ''
		let l:cmd .= ' guibg=' . a:bg
	endif
	if a:attr !=# ''
		let l:cmd .= ' gui=' . a:attr
	endif
	execute l:cmd
endfunction

" vim ui
call s:paint('Normal',       s:main,   s:bg,     'NONE')
call s:paint('NonText',      s:accent, s:bg,     'NONE')
call s:paint('EndOfBuffer',  s:main_mute, s:bg,     'NONE')
call s:paint('LineNr',       s:main_mute, s:bg,     'NONE')
call s:paint('CursorLineNr', s:main,   s:bg,     'NONE')
call s:paint('SignColumn',   s:accent, s:bg,     'NONE')
call s:paint('VertSplit',    s:accent, s:bg,     'NONE')
call s:paint('CursorLine',   s:main,       s:bg, 'NONE')
call s:paint('CursorColumn', '',       s:accent, 'NONE')
call s:paint('ColorColumn',  '',       s:accent, 'NONE')

" selection/search/matching
call s:paint('Visual',       s:bg,     s:main,   'NONE')
call s:paint('Search',       s:bg,     s:accent,   'NONE')
call s:paint('IncSearch',    s:bg,     s:accent,   'NONE')
call s:paint('MatchParen',   s:bg,     s:main,   'NONE')

" status-line/tab-line/messages
call s:paint('StatusLine',   s:bg,     s:main,   'NONE')
call s:paint('StatusLineNC', s:bg,   s:main_mute, 'NONE')
call s:paint('TabLine',      s:main_mute,   s:bg, 'NONE')
call s:paint('TabLineFill',  s:bg, s:main_mute,     'NONE')
call s:paint('TabLineSel',   s:main,     s:bg,   'NONE')
call s:paint('ModeMsg',      s:bg,   s:main,     'NONE')
call s:paint('MoreMsg',      s:bg,   s:main,     'NONE')
call s:paint('WarningMsg',   s:bg,   s:main, 'NONE')
call s:paint('ErrorMsg',     s:bg,     s:main,   'NONE')

" popup-menu
call s:paint('Pmenu',        s:bg,   s:main, 'NONE')
call s:paint('PmenuSel',     s:main,     s:bg,   'NONE')
call s:paint('PmenuSbar',    s:main,       s:accent, 'NONE')
call s:paint('PmenuThumb',   s:bg,       s:main,   'NONE')

" wild-menu
call s:paint('WildMenu',	s:bg,	s:main,	'NONE')

" toml-headers
call s:paint('Title',	s:accent,	'',	'NONE')

" syntax
call s:paint('Identifier',   s:main,   '',       'NONE')
call s:paint('Statement',    s:accent,   '',       'NONE')
call s:paint('Type',         s:accent,   '',       'NONE')
call s:paint('Operator',     s:main,   '',       'NONE')
call s:paint('Delimiter',    s:main,   '',       'NONE')
call s:paint('Special',      s:main,   '',       'NONE')
call s:paint('String',       s:main,   '',       'NONE')
call s:paint('Constant',     s:main,   '',       'NONE')
call s:paint('Number',       s:main,   '',       'NONE')

call s:paint('PreProc',      s:accent, '',       'NONE')
call s:paint('Comment',      s:main_mute, '',       'italic')
call s:paint('Todo',         s:bg,     s:main,   'NONE')
call s:paint('Error',        s:bg,     s:main,   'underline')
