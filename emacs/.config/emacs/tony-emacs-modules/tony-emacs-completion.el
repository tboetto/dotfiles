;;; tony-emacs-completion.el --- Corfu in-buffer completion  -*- lexical-binding: t; -*-
;;;; Code Completion
(use-package
 corfu
 :ensure t
 ;; Optional customizations
 :custom
 (corfu-cycle t) ; Allows cycling through candidates
 (corfu-auto t) ; Enable auto completion
 (corfu-auto-prefix 2) ; Minimum length of prefix for completion
 (corfu-auto-delay 0) ; No delay for completion
 (corfu-popupinfo-delay '(0.5 . 0.2)) ; Automatically update info popup after that numver of seconds
 (corfu-preview-current 'insert) ; insert previewed candidate
 (corfu-preselect 'prompt)
 (corfu-on-exact-match nil) ; Don't auto expand tempel snippets
 ;; There is no plain word list on this system, so the ispell capf errors on every auto-completion.
 (text-mode-ispell-word-completion nil)
 ;; C-j/C-k cycle like vertico. TAB is left to Copilot/NES accept.
 :bind
 (:map
  corfu-map
  ("M-SPC" . corfu-insert-separator)
  ("C-j" . corfu-next)
  ("C-k" . corfu-previous)
  ("S-<return>" . corfu-insert)
  ("RET" . corfu-insert))

 :init (global-corfu-mode) (corfu-history-mode)
 (corfu-popupinfo-mode) ; Popup completion info
 :config
 (add-hook 'eshell-mode-hook
           (lambda ()
             (setq-local
              corfu-quit-at-boundary t
              corfu-quit-no-match t
              corfu-auto nil)
             (corfu-mode))
           nil t))
(provide 'tony-emacs-completion)
