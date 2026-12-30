;; TODO:  -*- lexical-binding: t; -*-

;; - User Prefix -

(define-prefix-command 'user/keymap)
(global-set-key (kbd "C-j") 'user/keymap)

(menu-bar-mode -1)

;; - More Packages -

(use-package magit)

(use-package ws-butler
  :config
  (add-hook 'prog-mode-hook #'ws-butler-mode))

(use-package winner
  :straight nil
  :config
  (winner-mode 1)
  :bind (:map user/keymap
              ("C-p" . winner-undo)
              ("C-n" . winner-redo)))

(use-package avy
  :bind (:map isearch-mode-map
              ("C-s" . avy-isearch))
  :bind (:map user/keymap
              ("k r" . avy-kill-region)
              ("k l" . avy-kill-whole-line)
              ("C-s" . avy-goto-char-timer)
              ("C-l" . avy-goto-line)))

(use-package volatile-highlights
  :config
  (volatile-highlights-mode 1))

(use-package expand-region
  :bind (:map user/keymap
              ("C-e" . er/expand-region)))

(use-package surround
  :bind (:map user/keymap
              ("TAB" . surround-kill-inner)
              ("C-o" . surround-kill-outer)))

(bind-key "C-k" 'kill-whole-line 'global-map)

(use-package nord-theme
  :config
  (load-theme 'nord t))


;;; nord-overrides.el --- Minimalist Nord customizations

;; ------------------------------------------------
;; Palette
;; ------------------------------------------------

(defconst my/nord-black "#3B4252") ; ANSI black / Nord1
(defconst my/nord-white "#E5E9F0") ; ANSI white / Nord5
(defconst my/nord-muted "#586074")

;; ------------------------------------------------
;; UI: Mode line
;; ------------------------------------------------

;; Active
(set-face-attribute 'mode-line nil
                    :foreground "#dee3ec"
		    :background 'unspecified
                    :weight 'normal
                    :box nil)

;; Inactive
(set-face-attribute 'mode-line-inactive nil
                    :foreground my/nord-muted
                    :background 'unspecified
                    :weight 'normal
                    :box nil)

;; ------------------------------------------------
;; UI: Selection
;; ------------------------------------------------

(set-face-attribute 'region nil
                    :foreground my/nord-black
                    :background my/nord-white
                    :extend t)

;; ------------------------------------------------
;; Syntax highlighting
;; ------------------------------------------------

;; Default text
(set-face-attribute 'default nil
                    :foreground "#dee3ec"
		    :background "#2f343f")
;		    :background 'unspecified)

;; Comments
(set-face-attribute 'font-lock-comment-face nil
                    :foreground my/nord-muted
                    :slant 'italic)

(set-face-attribute 'font-lock-comment-delimiter-face nil
                    :foreground my/nord-muted)

;; Strings
(set-face-attribute 'font-lock-string-face nil
                    :foreground my/nord-white)

;; Functions
(set-face-attribute 'font-lock-function-name-face nil
                    :foreground "#6e8fb3"
                    :weight 'normal)

;; Variables
(set-face-attribute 'font-lock-variable-name-face nil
                    :foreground "#A3BE8C")

;; Types
(set-face-attribute 'font-lock-type-face nil
                    :foreground "#B48EAD")

;; Keywords
(set-face-attribute 'font-lock-keyword-face nil
                    :foreground "#6e8fb3"
                    :weight 'normal)

;; Constants
(set-face-attribute 'font-lock-constant-face nil
                    :foreground my/nord-white)

;; Built-in functions and variables
(set-face-attribute 'font-lock-builtin-face nil
                    :foreground "#6e8fb3"
                    :weight 'normal)

;; Preprocessor directives
(set-face-attribute 'font-lock-preprocessor-face nil
                    :foreground my/nord-white)

;; Warnings and errors in source code
(set-face-attribute 'font-lock-warning-face nil
                    :foreground "#e5c078"
                    :weight 'normal)

;; ------------------------------------------------
;; Diagnostics
;; ------------------------------------------------

(set-face-attribute 'error nil
                    :foreground "#6e8fb3"
                    :weight 'normal)

(set-face-attribute 'warning nil
                    :foreground "#e5c078"
                    :weight 'normal)

					;(provide 'nord-overrides)

(set-face-background 'default 'unspecified)

;; ------------------------------------------------
;; Minimal centered mode line
;; ------------------------------------------------

(use-package doom-modeline
  :config
  (doom-modeline-mode 1))

;;; nord-overrides.el ends here
