;;; modal.el --- pack -*- lexical-binding: t; -*-
;;
;;; Commentary:
;;; Code:

;; EVIL MODE
;; Download Evil
(unless (package-installed-p 'evil)
  (package-install 'evil))

;; Enable Evil
;; (setq evil-want-keybinding nil) ;;this must be set here for evil collection to work
;; (require 'evil)
;; (evil-mode 1)
(use-package evil
     :ensure t
     :config
     (evil-mode 1)
     (evil-set-undo-system 'undo-tree)
)

;; ;;better keybinds (for eg magit)
;; (use-package evil-collection
;;   :ensure t
;;   :defer t
;;   :after evil
;;   :init (evil-collection-init))

;;multi cursors
;; (use-package evil-mc
;;   :ensure t
;;   :defer t
;;   :hook (after-init . global-evil-mc-mode))


;;; modal.el ends here
