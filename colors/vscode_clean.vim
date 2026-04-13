hi clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'vscode_clean'
set background=dark

function! s:hi(group, fg, bg, attr, ctermfg, ctermbg) abort
  let l:fg = empty(a:fg) ? 'NONE' : a:fg
  let l:bg = empty(a:bg) ? 'NONE' : a:bg
  let l:attr = empty(a:attr) ? 'NONE' : a:attr
  let l:ctermfg = empty(a:ctermfg) ? 'NONE' : a:ctermfg
  let l:ctermbg = empty(a:ctermbg) ? 'NONE' : a:ctermbg
  execute printf(
        \ 'highlight %s guifg=%s guibg=%s gui=%s ctermfg=%s ctermbg=%s cterm=%s',
        \ a:group, l:fg, l:bg, l:attr, l:ctermfg, l:ctermbg, l:attr
        \ )
endfunction

call s:hi('Normal',        '#d4d4d4', '#1e1e1e', '',         '252', '234')
call s:hi('NormalNC',      '#d4d4d4', '#1e1e1e', '',         '252', '234')
call s:hi('Comment',       '#6a9955', '',        '',         '71',  'NONE')
call s:hi('Constant',      '#4fc1ff', '',        '',         '81',  'NONE')
call s:hi('String',        '#ce9178', '',        '',         '173', 'NONE')
call s:hi('Character',     '#ce9178', '',        '',         '173', 'NONE')
call s:hi('Number',        '#b5cea8', '',        '',         '151', 'NONE')
call s:hi('Boolean',       '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Float',         '#b5cea8', '',        '',         '151', 'NONE')
call s:hi('Identifier',    '#9cdcfe', '',        '',         '117', 'NONE')
call s:hi('Function',      '#dcdcaa', '',        '',         '187', 'NONE')
call s:hi('Statement',     '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Conditional',   '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Repeat',        '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Label',         '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Operator',      '#d4d4d4', '',        '',         '252', 'NONE')
call s:hi('Keyword',       '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Exception',     '#c586c0', '',        '',         '176', 'NONE')
call s:hi('PreProc',       '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Include',       '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Define',        '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Macro',         '#c586c0', '',        '',         '176', 'NONE')
call s:hi('PreCondit',     '#c586c0', '',        '',         '176', 'NONE')
call s:hi('Type',          '#4ec9b0', '',        '',         '79',  'NONE')
call s:hi('StorageClass',  '#4ec9b0', '',        '',         '79',  'NONE')
call s:hi('Structure',     '#4ec9b0', '',        '',         '79',  'NONE')
call s:hi('Typedef',       '#4ec9b0', '',        '',         '79',  'NONE')
call s:hi('Special',       '#d7ba7d', '',        '',         '179', 'NONE')
call s:hi('SpecialChar',   '#d7ba7d', '',        '',         '179', 'NONE')
call s:hi('Tag',           '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Delimiter',     '#d4d4d4', '',        '',         '252', 'NONE')
call s:hi('SpecialComment','#6a9955', '',        '',         '71',  'NONE')
call s:hi('Debug',         '#f44747', '',        '',         '203', 'NONE')
call s:hi('Underlined',    '#569cd6', '',        'underline','75',  'NONE')
call s:hi('Todo',          '#1e1e1e', '#dcdcaa', 'bold',     '234', '187')
call s:hi('Error',         '#f44747', '',        'bold',     '203', 'NONE')

call s:hi('LineNr',        '#858585', '#1e1e1e', '',         '102', '234')
call s:hi('CursorLineNr',  '#ffd166', '#252526', 'bold',     '221', '236')
call s:hi('CursorLine',    '',        '#252526', '',         'NONE','236')
call s:hi('CursorColumn',  '',        '#252526', '',         'NONE','236')
call s:hi('SignColumn',    '#858585', '#1e1e1e', '',         '102', '234')
call s:hi('ColorColumn',   '',        '#252526', '',         'NONE','236')
call s:hi('Visual',        '',        '#264f78', '',         'NONE','24')
call s:hi('Search',        '#1e1e1e', '#ffd166', 'bold',     '234', '221')
call s:hi('IncSearch',     '#1e1e1e', '#ffb703', 'bold',     '234', '214')
call s:hi('MatchParen',    '#d4d4d4', '#3c3c3c', 'bold',     '252', '237')

call s:hi('Pmenu',         '#d4d4d4', '#252526', '',         '252', '236')
call s:hi('PmenuSel',      '#ffffff', '#094771', 'bold',     '231', '24')
call s:hi('PmenuSbar',     '',        '#2d2d30', '',         'NONE','236')
call s:hi('PmenuThumb',    '',        '#3e3e42', '',         'NONE','238')
call s:hi('WildMenu',      '#ffffff', '#094771', 'bold',     '231', '24')

call s:hi('StatusLine',    '#d4d4d4', '#094771', 'bold',     '252', '24')
call s:hi('StatusLineNC',  '#808080', '#2d2d30', '',         '244', '236')
call s:hi('VertSplit',     '#2d2d30', '#1e1e1e', '',         '236', '234')
call s:hi('TabLine',       '#cccccc', '#2d2d30', '',         '251', '236')
call s:hi('TabLineSel',    '#ffffff', '#094771', 'bold',     '231', '24')
call s:hi('TabLineFill',   '#808080', '#1e1e1e', '',         '244', '234')

call s:hi('Directory',     '#569cd6', '',        '',         '75',  'NONE')
call s:hi('Title',         '#569cd6', '',        'bold',     '75',  'NONE')
call s:hi('Question',      '#4ec9b0', '',        'bold',     '79',  'NONE')
call s:hi('MoreMsg',       '#4ec9b0', '',        'bold',     '79',  'NONE')
call s:hi('WarningMsg',    '#d7ba7d', '',        'bold',     '179', 'NONE')
call s:hi('ErrorMsg',      '#f44747', '#1e1e1e', 'bold',     '203', '234')
call s:hi('ModeMsg',       '#d4d4d4', '',        'bold',     '252', 'NONE')

call s:hi('DiffAdd',       '#d4d4d4', '#1b4d35', '',         '252', '22')
call s:hi('DiffChange',    '#d4d4d4', '#264f78', '',         '252', '24')
call s:hi('DiffDelete',    '#d4d4d4', '#6f1313', '',         '252', '52')
call s:hi('DiffText',      '#ffffff', '#007acc', 'bold',     '231', '32')

call s:hi('Folded',        '#808080', '#252526', '',         '244', '236')
call s:hi('FoldColumn',    '#808080', '#1e1e1e', '',         '244', '234')
call s:hi('QuickFixLine',  '#ffffff', '#094771', 'bold',     '231', '24')

delfunction s:hi
