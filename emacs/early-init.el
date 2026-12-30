;; Replace the builtin package manager 'package.el' with 'straight.el'.  -*- lexical-binding: t; -*-
;; Straight uses local git-based installations that make it easy to
;; develop on packages that you don't own.
;; https://github.com/radian-software/straight.el#getting-started
;;
;; Bind straight together with 'use-package.el', which provides a
;; convenient interface to declare & configure dependencies. Since
;; Emacs 29.1, use-package is built-in.
;; https://www.gnu.org/software/emacs/manual/html_mono/use-package.html

;; Disable 'package.el' in 'early-init.el' to prevent it from
;; bootstrapping in the first place (as opposed to doing so
;; in 'init.el', after it's loaded).
(setq package-enable-at-startup nil)

;; Install straight, copied from the documentation
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; Install use package on Emacs that do not have it built in.
(when (version< emacs-version "29.1")
  (straight-use-package 'use-package))
;; Configure use package to install packages through straight.
(setq straight-use-package-by-default t)
