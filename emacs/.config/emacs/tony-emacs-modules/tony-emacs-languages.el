;;; tony-emacs-languages.el --- Per-language modes: shell, lisp, racket  -*- lexical-binding: t; -*-
(use-package
 sh-mode
 :ensure nil ; built in
 ;; `treesit-enabled-modes' remaps sh-mode to bash-ts-mode from here.
 :mode ("\\.zsh\\'" "\\.sh\\'"))

(use-package
 aggressive-indent
 :ensure t
 ;; NOTE: `elisp-mode' used to be in this list. It is not a major mode -- the
 ;; mode is `emacs-lisp-mode' -- so it only interned a hook nothing ever ran.
 :hook
 (clojure-mode
  emacs-lisp-mode lisp-mode common-lisp-mode scheme-mode))

(use-package
 smartparens
 :ensure t
 :hook
 (clojure-mode . smartparens-mode)
 (scheme-mode . smartparens-mode)
 :config (require 'smartparens-config))

(setq racket-program "/usr/bin/racket")

(use-package
 racket-mode
 :defer t
 :ensure t
 :config (add-to-list 'org-babel-load-languages '(racket . t)))

(define-derived-mode simply-scheme-mode racket-mode "Simply-Scheme"
  "Racket mode that also highlights the names `#lang simply-scheme' adds.")

(font-lock-add-keywords
 'simply-scheme-mode
 `((,(regexp-opt '("accumulate" "align" "appearances" "before?" "bf" "bl"
                   "butfirst" "butlast" "char->word" "children" "datum"
                   "every" "item" "keep" "make-node" "member?" "reduce"
                   "repeated" "se" "sentence" "sentence?" "show" "show-line"
                   "string->word" "trace" "untrace" "word" "word->string"
                   "word?")
                 'symbols)
    . font-lock-builtin-face))
 'append)

(define-derived-mode sicp-mode racket-mode "SICP"
  "Racket mode that also highlights the names `#lang sicp' adds.")

(font-lock-add-keywords
 'sicp-mode
 `((,(regexp-opt '("amb" "cons-stream" "dec" "inc" "nil" "runtime"
                   "stream-null?" "the-empty-stream")
                 'symbols)
    . font-lock-builtin-face))
 'append)



(provide 'tony-emacs-languages)
