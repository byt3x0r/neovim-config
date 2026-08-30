" Wombat colorscheme for Neovim.
" Based on sheerun/vim-wombat-scheme, with modern Neovim groups mapped to
" the same palette and a consistent editor background across split windows.

set background=dark

if version > 580
  hi clear
  if exists("syntax_on")
    syntax reset
  endif
endif

let colors_name = "wombat"

" Wombat palette and core editor groups.
hi Normal ctermfg=252 ctermbg=234 cterm=none guifg=#f6f3e8 guibg=#242424 gui=none
hi Cursor ctermfg=234 ctermbg=228 cterm=none guifg=#242424 guibg=#eae788 gui=none
hi Visual ctermfg=251 ctermbg=239 cterm=none guifg=#c3c6ca guibg=#554d4b gui=none
hi VisualNOS ctermfg=251 ctermbg=236 cterm=none guifg=#c3c6ca guibg=#303030 gui=none
hi Search ctermfg=177 ctermbg=241 cterm=none guifg=#d787ff guibg=#636066 gui=none
hi Folded ctermfg=103 ctermbg=237 cterm=none guifg=#a0a8b0 guibg=#3a4046 gui=none
hi Title ctermfg=230 cterm=bold guifg=#ffffd7 gui=bold
hi StatusLine ctermfg=230 ctermbg=238 cterm=none guifg=#ffffd7 guibg=#444444 gui=none
hi VertSplit ctermfg=238 ctermbg=238 cterm=none guifg=#444444 guibg=#444444 gui=none
hi WinSeparator ctermfg=238 ctermbg=234 cterm=none guifg=#444444 guibg=#242424 gui=none
hi StatusLineNC ctermfg=241 ctermbg=238 cterm=none guifg=#857b6f guibg=#444444 gui=none
hi LineNr ctermfg=250 ctermbg=234 cterm=none guifg=#b3b3b3 guibg=#242424 gui=none
hi CursorLineNr ctermfg=230 ctermbg=234 cterm=bold guifg=#ffffd7 guibg=#242424 gui=bold
hi SpecialKey ctermfg=241 ctermbg=234 cterm=none guifg=#656565 guibg=#242424 gui=none
hi NonText ctermfg=241 ctermbg=234 cterm=none guifg=#656565 guibg=#242424 gui=none
hi EndOfBuffer ctermfg=241 ctermbg=234 cterm=none guifg=#656565 guibg=#242424 gui=none
hi SignColumn ctermbg=234 guibg=#242424
hi FoldColumn ctermfg=103 ctermbg=234 guifg=#a0a8b0 guibg=#242424
hi NormalNC ctermbg=234 guibg=#242424
hi NormalFloat ctermfg=252 ctermbg=234 guifg=#f6f3e8 guibg=#242424
hi FloatBorder ctermfg=241 ctermbg=234 guifg=#656565 guibg=#242424
hi MsgArea ctermbg=234 guibg=#242424
hi WarningMsg ctermfg=203 guifg=#ff5f55
hi ErrorMsg ctermfg=196 ctermbg=234 cterm=bold guifg=#f6f3e8 guibg=#3a3a3a gui=bold
hi SpellBad ctermfg=196 ctermbg=234 cterm=bold guifg=#f6f3e8 guibg=#3a3a3a gui=bold
hi SpellCap ctermfg=196 ctermbg=234 cterm=bold guifg=#f6f3e8 guibg=#3a3a3a gui=bold

" Wombat syntax groups.
hi Keyword ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi Statement ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi Constant ctermfg=173 cterm=none guifg=#e5786d gui=none
hi Number ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi PreProc ctermfg=173 cterm=none guifg=#e5786d gui=none
hi Function ctermfg=192 cterm=none guifg=#cae682 gui=none
hi Identifier ctermfg=192 cterm=none guifg=#cae682 gui=none
hi Type ctermfg=107 cterm=none guifg=#92a65e gui=none
hi Special ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi String ctermfg=113 cterm=none guifg=#95e454 gui=none
hi Comment ctermfg=246 cterm=none guifg=#99968b gui=none
hi Todo ctermfg=101 cterm=none guifg=#857b6f gui=none
hi Boolean ctermfg=173 cterm=none guifg=#e5786d gui=none
hi Character ctermfg=113 cterm=none guifg=#95e454 gui=none
hi Delimiter ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi Label ctermfg=192 cterm=none guifg=#cae682 gui=none
hi Operator ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi Structure ctermfg=107 cterm=none guifg=#92a65e gui=none
hi Conditional ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi Exception ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi Include ctermfg=173 cterm=none guifg=#e5786d gui=none
hi Macro ctermfg=173 cterm=none guifg=#e5786d gui=none
hi PreCondit ctermfg=173 cterm=none guifg=#e5786d gui=none
hi Repeat ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi Tag ctermfg=107 cterm=none guifg=#92a65e gui=none
hi TagDelimiter ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi Directory ctermfg=107 cterm=none guifg=#92a65e gui=none

" Wombat UI accents.
hi CursorLine ctermbg=236 cterm=none guibg=#32322f
hi MatchParen ctermfg=228 ctermbg=101 cterm=bold guifg=#eae788 guibg=#857b6f gui=bold
hi Pmenu ctermfg=230 ctermbg=238 guifg=#ffffd7 guibg=#444444
hi PmenuSel ctermfg=232 ctermbg=192 guifg=#080808 guibg=#cae682
hi ColorColumn ctermbg=235 guibg=#262626

" Diff highlighting.
hi DiffAdd ctermbg=17 guibg=#2a0d6a
hi DiffDelete ctermfg=234 ctermbg=60 cterm=none guifg=#242424 guibg=#3e3969 gui=none
hi DiffText ctermbg=53 cterm=none guibg=#73186e gui=none
hi DiffChange ctermbg=237 guibg=#382a37

" Modern Neovim/Treesitter captures using Wombat colors directly.
hi @variable ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @variable.builtin ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @constant ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @constant.builtin ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @module ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @namespace ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @label ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @string ctermfg=113 cterm=none guifg=#95e454 gui=none
hi @string.escape ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @character ctermfg=113 cterm=none guifg=#95e454 gui=none
hi @number ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @float ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @boolean ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @function ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @function.call ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @function.builtin ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @function.macro ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @method ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @method.call ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @constructor ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @keyword ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @keyword.function ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @keyword.operator ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @keyword.type ctermfg=107 cterm=none guifg=#92a65e gui=none
hi @keyword.modifier ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @keyword.coroutine ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @keyword.conditional ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @keyword.directive ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @keyword.directive.define ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @keyword.exception ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @keyword.import ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @keyword.repeat ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @keyword.return ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @keyword.storage ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @type ctermfg=107 cterm=none guifg=#92a65e gui=none
hi @type.builtin ctermfg=107 cterm=none guifg=#92a65e gui=none
hi @type.definition ctermfg=107 cterm=none guifg=#92a65e gui=none
hi @type.qualifier ctermfg=111 cterm=none guifg=#8ac6f2 gui=none
hi @property ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @field ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @parameter ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @variable.member ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @variable.parameter ctermfg=192 cterm=none guifg=#cae682 gui=none
hi @operator ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @punctuation.bracket ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @punctuation.delimiter ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @punctuation.special ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @punctuation.directive ctermfg=241 cterm=none guifg=#656565 gui=none
hi @comment ctermfg=246 cterm=none guifg=#99968b gui=none
hi @markup.heading ctermfg=230 cterm=bold guifg=#ffffd7 gui=bold
hi @include ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @define ctermfg=173 cterm=none guifg=#e5786d gui=none
hi @text ctermfg=252 cterm=none guifg=#f6f3e8 gui=none
hi @conditional ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @repeat ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @exception ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold
hi @return ctermfg=111 cterm=bold guifg=#8ac6f2 gui=bold

" Common diagnostic groups, also kept inside the Wombat palette.
hi DiagnosticError ctermfg=173 guifg=#e5786d
hi DiagnosticWarn ctermfg=186 guifg=#d4d987
hi DiagnosticInfo ctermfg=111 guifg=#8ac6f2
hi DiagnosticHint ctermfg=229 guifg=#eadead

" Keep the existing preference: Wombat, without italics.
highlight Comment gui=NONE cterm=NONE
highlight Keyword gui=NONE cterm=NONE
highlight Function gui=NONE cterm=NONE
highlight Type gui=NONE cterm=NONE
highlight String gui=NONE cterm=NONE
highlight Identifier gui=NONE cterm=NONE
