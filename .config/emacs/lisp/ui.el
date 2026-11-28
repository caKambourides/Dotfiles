;;; ui.el --- ui pack -*- lexical-binding: t; -*-
;;
;;; Commentary:
;;; Code:

;;gui cleanup
;;enable which key


;;(load-theme 'wombat t)


;;todo fonts
;; This sets the default font on all graphical frames created after restarting Emacs.
;; Does the same thing as 'set-face-attribute default' above, but emacsclient fonts
;; are not right unless I also add this method of setting the default font.

;; (set-face-attribute 'default nil
;;                     :family "monospace")

;; (setq-default line-spacing 0)
;; (use-package ligature
;;   :ensure t
;;   :config
;;   (global-ligature-mode t))

;; Uncomment the following line if line spacing needs adjusting.
;; (setq-default line-spacing 0.12)

;; tab bar mode
;; (when (< 26 emacs-major-version)
;;  (tab-bar-mode 1)                           ;; enable tab bar
;;  (setq tab-bar-show 1)                      ;; hide bar if <= 1 tabs open
;;  (setq tab-bar-close-button-show nil)       ;; hide tab close / X button
;;  (setq tab-bar-new-tab-choice "*dashboard*");; buffer to show in new tabs
;;  (setq tab-bar-tab-hints t)                 ;; show tab numbers
;;  (setq tab-bar-format '(tab-bar-format-tabs tab-bar-separator))



;;todo neotree
(use-package neotree
  :ensure t
  :defer t
  :config
  (setq neo-smart-open t
        neo-show-hidden-files t
        neo-window-width 55
        neo-window-fixed-size nil
        inhibit-compacting-font-caches t
        ;; projectile-switch-project-action 'neotree-projectile-action
        )
        ;; truncate long file names in neotree
        (add-hook 'neo-after-create-hook
           #'(lambda (_)
               (with-current-buffer (get-buffer neo-buffer-name)
                 (setq truncate-lines t)
                 (setq word-wrap nil)
                 (make-local-variable 'auto-hscroll-mode)
                 (setq auto-hscroll-mode nil)))))

(provide 'ui)
;;; ui.el ends here
