;;; programming.el --- pack -*- lexical-binding: t; -*-
;;
;;; Commentary:
;;; Code:
;; undo tree
;(setq evil-undo-system 'undo-redo)   ;; Emacs 28+ native undo/redo
;; or
;(setq evil-undo-system 'undo-tree)   ;; Vim-like tree (most common)
;; or
;(setq evil-undo-system 'undo-fu)     ;; lightweight alternative



;; Left and right side windows occupy full frame height
(use-package emacs
  :custom
  (window-sides-vertical t))


;(use-package lsp-tailwindcss
;    :ensure t
;  :after lsp-mode
;  :init
;  (setq lsp-tailwindcss-add-on-mode t))


;; optionally
;;(unless (package-installed-p 'lsp-ui)
;;(package-install 'lsp-ui))
;;(use-package lsp-ui
;;  :ensure t
;;  :disabled t)
;;(lsp-ui-mode -1)
;; (use-package lsp-ui :commands lsp-ui-mode)
;;alt eglot: install the lsp on your machine and configure it here
;;(use-package eglot
;;  :hook ((typescript-ts-mode tsx-ts-mode js-ts-mode) . eglot-ensure))



;; (use-package company
;;   :ensure t
;;   :defer 2
;;   :diminish
;;   :custom
;;   (company-begin-commands '(self-insert-command))
;;   (company-idle-delay .1)
;;   (company-minimum-prefix-length 2)
;;   (company-show-numbers t)
;;   (company-tooltip-align-annotations 't)
;;   (global-company-mode t))

;; (use-package company-box
;;   :ensure t
;;   :after company
;;   :diminish
;;   :hook (company-mode . company-box-mode))



;; (use-package eat
;;   :ensure t)

;;todo verb mode
;; (use-package verb
;;   :ensure t
;;   :bind (("C-c C-r" . verb-command-map))
;;   :config
;;   (setq verb-auto-kill-response-buffers t))

;; (package-vc-install "https://github.com/JasZhe/hurl-mode")
;; (use-package hurl-mode :mode "\\.hurl\\'")

;; (use-package logview
;;   :ensure t)

(provide 'programming)
;;; programming.el ends here
