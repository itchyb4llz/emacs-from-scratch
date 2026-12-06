;;; doom-rose-pine-theme.el --- Rosé Pine (main) for doom-themes -*- lexical-binding: t; no-byte-compile: t; -*-
;;
;; Palette: https://rosepinetheme.com/palette (Main variant), matching the
;; omarchy `rose-pine-dark' theme. Syntax roles follow the official
;; rose-pine/neovim mapping: keywords pine, functions rose, strings/constants
;; gold, types foam, builtins love, comments muted.
;;
;;; Code:

(require 'doom-themes)

(def-doom-theme doom-rose-pine
  "All natural pine, faux fur and a bit of soho vibes. Rosé Pine Main."
  :family 'doom-rose-pine
  :background-mode 'dark

  ;; Rosé Pine Main:
  ;;   base #191724  surface #1f1d2e  overlay #26233a
  ;;   muted #6e6a86  subtle #908caa  text #e0def4
  ;;   love #eb6f92  gold #f6c177  rose #ebbcba
  ;;   pine #31748f  foam #9ccfd8  iris #c4a7e7
  ;;   highlight low #21202e  med #403d52  high #524f67

  ;; name        default   256       16
  ((bg         '("#191724" "black"   "black"        ))
   (bg-alt     '("#1f1d2e" "black"   "black"        ))
   (base0      '("#0d0c12" "black"   "black"        ))
   (base1      '("#13111b" "#121212" "black"        ))
   (base2      '("#21202e" "#1c1c1c" "brightblack"  ))
   (base3      '("#26233a" "#262626" "brightblack"  ))
   (base4      '("#403d52" "#3a3a3a" "brightblack"  ))
   (base5      '("#524f67" "#4e4e4e" "brightblack"  ))
   (base6      '("#6e6a86" "#6c6c6c" "brightblack"  ))
   (base7      '("#908caa" "#8787af" "brightblack"  ))
   (base8      '("#e0def4" "#e4e4e4" "white"        ))
   (fg         '("#e0def4" "#e4e4e4" "white"        ))
   (fg-alt     '("#908caa" "#8787af" "brightwhite"  ))

   (grey       base6)
   (red        '("#eb6f92" "#ff5f87" "red"          ))
   (orange     '("#ebbcba" "#ffafaf" "brightred"    ))
   (green      '("#31748f" "#5f87af" "green"        ))
   (teal       '("#9ccfd8" "#87d7d7" "brightgreen"  ))
   (yellow     '("#f6c177" "#ffaf5f" "yellow"       ))
   (blue       '("#9ccfd8" "#87d7d7" "brightblue"   ))
   (dark-blue  '("#31748f" "#5f87af" "blue"         ))
   (magenta    '("#c4a7e7" "#af87d7" "magenta"      ))
   (violet     '("#c4a7e7" "#af87d7" "brightmagenta"))
   (cyan       '("#9ccfd8" "#87d7d7" "brightcyan"   ))
   (dark-cyan  '("#31748f" "#5f87af" "cyan"         ))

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
   (hidden     `(,(car bg) "black" "black"))
   (modeline-fg          fg)
   (modeline-fg-alt      subtle)
   (modeline-bg          bg-alt)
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

;;; doom-rose-pine-theme.el ends here
