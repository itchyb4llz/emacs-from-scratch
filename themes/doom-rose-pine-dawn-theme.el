;;; doom-rose-pine-dawn-theme.el --- Rosé Pine Dawn for doom-themes -*- lexical-binding: t; no-byte-compile: t; -*-
;;
;; Palette: https://rosepinetheme.com/palette (Dawn variant), matching the
;; omarchy `rose-pine' (light) theme. Syntax roles follow the official
;; rose-pine/neovim mapping: keywords pine, functions rose, strings/constants
;; gold, types foam, builtins love, comments muted.
;;
;;; Code:

(require 'doom-themes)

(def-doom-theme doom-rose-pine-dawn
  "All natural pine, faux fur and a bit of soho vibes. Rosé Pine Dawn."
  :family 'doom-rose-pine
  :background-mode 'light

  ;; Rosé Pine Dawn:
  ;;   base #faf4ed  surface #fffaf3  overlay #f2e9e1
  ;;   muted #9893a5  subtle #797593  text #575279
  ;;   love #b4637a  gold #ea9d34  rose #d7827e
  ;;   pine #286983  foam #56949f  iris #907aa9
  ;;   highlight low #f4ede8  med #dfdad9  high #cecacd

  ;; name        default   256       16
  ((bg         '("#faf4ed" "white"   "white"        ))
   (bg-alt     '("#fffaf3" "white"   "white"        ))
   (base0      '("#fffaf3" "white"   "white"        ))
   (base1      '("#ede7e1" "#eeeeee" "white"        ))
   (base2      '("#f4ede8" "#eeeeee" "white"        ))
   (base3      '("#f2e9e1" "#e4e4e4" "white"        ))
   (base4      '("#dfdad9" "#dadada" "brightwhite"  ))
   (base5      '("#cecacd" "#d0d0d0" "brightwhite"  ))
   (base6      '("#9893a5" "#9e9e9e" "brightblack"  ))
   (base7      '("#797593" "#7a7a9a" "brightblack"  ))
   (base8      '("#575279" "#5f5f87" "black"        ))
   (fg         '("#575279" "#5f5f87" "black"        ))
   (fg-alt     '("#797593" "#7a7a9a" "brightblack"  ))

   (grey       base6)
   (red        '("#b4637a" "#ff5f87" "red"          ))
   (orange     '("#d7827e" "#ffafaf" "brightred"    ))
   (green      '("#286983" "#5f87af" "green"        ))
   (teal       '("#56949f" "#87d7d7" "brightgreen"  ))
   (yellow     '("#ea9d34" "#ffaf5f" "yellow"       ))
   (blue       '("#56949f" "#87d7d7" "brightblue"   ))
   (dark-blue  '("#286983" "#5f87af" "blue"         ))
   (magenta    '("#907aa9" "#af87d7" "magenta"      ))
   (violet     '("#907aa9" "#af87d7" "brightmagenta"))
   (cyan       '("#56949f" "#87d7d7" "brightcyan"   ))
   (dark-cyan  '("#286983" "#5f87af" "cyan"         ))

   ;; Rosé Pine names, for the extra faces below
   (love   red)
   (gold   yellow)
   (rose   orange)
   (pine   green)
   (foam   cyan)
   (iris   magenta)
   (muted  base6)
   (subtle base7)

   ;; face categories -- required for all themes
   (highlight      rose)
   (vertical-bar   base3)
   (selection      base5)
   (builtin        love)
   (comments       muted)
   (doc-comments   subtle)
   (constants      gold)
   (functions      rose)
   (keywords       pine)
   (methods        rose)
   (operators      subtle)
   (type           foam)
   (strings        gold)
   (variables      fg)
   (numbers        gold)
   (region         base5)
   (error          love)
   (warning        gold)
   (success        foam)
   (vc-modified    rose)
   (vc-added       foam)
   (vc-deleted     love)

   ;; custom categories
   (hidden     `(,(car bg) "white" "white"))
   (modeline-fg          fg)
   (modeline-fg-alt      subtle)
   (modeline-bg          base3)
   (modeline-bg-inactive bg))

  ;;;; Base theme face overrides
  (((line-number &override) :foreground muted)
   ((line-number-current-line &override) :foreground fg)
   (cursor :background fg)
   (fringe :background bg)
   (font-lock-comment-face :foreground comments :slant 'italic)
   (font-lock-doc-face :inherit 'font-lock-comment-face :foreground doc-comments)
   (font-lock-property-name-face :foreground foam)

   ;;;; mode-line
   (mode-line :background modeline-bg :foreground modeline-fg)
   (mode-line-inactive :background modeline-bg-inactive :foreground modeline-fg-alt)
   (mode-line-emphasis :foreground rose)
   (mode-line-buffer-id :foreground rose :weight 'bold)
   (doom-modeline-bar :background rose)
   (doom-modeline-buffer-file :foreground fg :weight 'bold)
   (doom-modeline-buffer-path :foreground subtle)

   ;;;; completion (vertico/consult/orderless/corfu)
   (vertico-current :background base3 :extend t)
   (orderless-match-face-0 :foreground rose :weight 'bold)
   (orderless-match-face-1 :foreground iris :weight 'bold)
   (orderless-match-face-2 :foreground foam :weight 'bold)
   (orderless-match-face-3 :foreground gold :weight 'bold)
   (corfu-default :background bg-alt :foreground fg)
   (corfu-current :background base3 :foreground fg)

   ;;;; outline / org / markdown headings (rose-pine neovim h1..h6)
   (outline-1 :foreground iris :weight 'bold :extend t)
   (outline-2 :foreground foam :weight 'bold :extend t)
   (outline-3 :foreground rose :weight 'bold :extend t)
   (outline-4 :foreground gold :weight 'bold :extend t)
   (outline-5 :foreground pine :weight 'bold :extend t)
   (outline-6 :foreground foam :weight 'bold :extend t)
   (outline-7 :foreground iris :extend t)
   (outline-8 :foreground rose :extend t)
   (org-block :background bg-alt :extend t)
   (org-document-title :foreground rose :weight 'bold)
   (org-todo :foreground love :weight 'bold)
   (org-done :foreground muted :weight 'bold)
   (org-headline-done :foreground muted)
   (org-date :foreground foam)
   (org-tag :foreground subtle :weight 'normal)
   (org-link :foreground iris :underline t)
   ((org-code &override) :foreground rose)
   ((org-verbatim &override) :foreground gold)

   ;;;; misc
   (show-paren-match :foreground fg :background base5 :weight 'bold)
   (isearch :foreground bg :background rose :weight 'bold)
   (lazy-highlight :foreground fg :background base4)))

;;; doom-rose-pine-dawn-theme.el ends here
