;; init.el --- emacs init config -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:
;; enable package.el
(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

;; might be unnecessary:
(package-initialize)

;;;; REQUIRES
;; (require 'scratch)
;; (require 'llm)
;; (require 'personal)
;; (require 'terminal)


;;; sane defaults
(delete-selection-mode 1)    ;; You can select text and delete it by typing.
(electric-pair-mode 1)       ;; Turns on automatic parens pairing
(auto-save-mode -1)

;;indent behavior TODO check?
(setq-default indent-tabs-mode nil) ;;use spaces instead of tabs
(electric-indent-mode -1) ;;disable atrocious electric indent
(global-set-key (kbd "RET") #'newline-and-indent) ;;dumb indent on new line
(setq tab-always-indent nil) ;;remap tab to add indents
(setq tab-width 4)


;;;; Enable tab bar at startup
(tab-bar-mode 1)
(setq-default wrap-prefix "↪ ")

;;;; By default, Emacs requires you to hit ESC three times to escape quit the minibuffer
(global-set-key [escape] 'keyboard-escape-quit)

(setq mouse-wheel-scroll-amount
      '(5
        ((shift) . hscroll)
        ((meta))
        ((control meta) . global-text-scale)
        ((control) . text-scale)))

;;backups ( ~ files)
(setq backup-directory-alist '(("." . "~/.emacs-backups")))

;; Store auto-save files in one directory. ( # files )
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs-auto-save/" t)))

;; Store all Emacs lock files in one directory. (.# files)
(setq create-lockfiles nil) ; this disables lock files
(setq lock-file-name-transforms
      '(("\\`/.*/\\([^/]+\\)\\'" "~/.emacs-lock/\\1" t)))

;; Ensure the directory exists.
(make-directory "~/.emacs-auto-save/" t)
(make-directory "~/.emacs-backups/" t)
(make-directory "~/.emacs-lock/" t)
;; customize custom el
(setq custom-file (locate-user-emacs-file "custom.el"))

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode -1)
(global-display-line-numbers-mode 1)
(global-visual-line-mode t)


(setq sgml-quick-keys 'close) ;; sublime text autoclose tag


;; PACKAGES 

;;; PERSONAL
;;;; newsticker (builtin)
;; (use-package newsticker
;;   :config ) (setq newsticker-url-list
;;               '(
;;                 ("Hacker News" "https://hnrss.org/frontpage")
;;                 ("eu" "https://www.euronews.com/rss?format=mrss&level=theme&name=european-union")
;;                 ("LWN" "https://lwn.net/headlines/rss")
;;               ))

;;;; elfeed
;; (use-package elfeed
;;   :ensure t
;;   :defer t
;;   :config
;;   (setq elfeed-db-directory "~/.config/emacs/elfeed"
;;         elfeed-curl-max-connections 8
;;         elfeed-search-filter "@6-months-ago +unread"
;;         elfeed-feeds
;;         '(("https://nullprogram.com/feed/" emacs)
;;           ("https://openai.com/blog/rss.xml" ai)
;;           ("http://planet.emacsen.org/atom.xml" emacs community)))
;;   ;;exlcude modes from evil:
;;     (add-to-list 'evil-emacs-state-modes 'elfeed-search-mode)
;;     (add-to-list 'evil-emacs-state-modes 'elfeed-show-mode)
;;     (add-to-list 'evil-emacs-state-modes 'elfeed-tree-mode)
;; )
;;;; elfeed org
;; (use-package elfeed-org
;;   :ensure t
;;   :after elfeed
;;   :config
;;   (elfeed-org)
;;   (setq rmh-elfeed-org-files '("~/Documents/org/feeds.org")))

;;(package-install 'elfeed-goodies)
;;(require 'elfeed)
;;(require 'elfeed-goodies)
;;(elfeed-goodies/setup)

;;; music player
;;;; see emms, mpd, bongo, listen.el


;;; TERMINAL 
(use-package clipetty
  :ensure t
  :hook (after-init . global-clipetty-mode))

;; TODO adjust scroll speed

;;; UI

;;;; dashboard
;; (use-package dashboard
;;   :ensure t
;;   :defer t
;;   :init
;;   (setq initial-buffer-choice 'dashboard-open)
;;   (setq dashboard-set-heading-icons t)
;;   (setq dashboard-set-file-icons t)
;;   (setq dashboard-banner-logo-title "Emacs Is More Than A Text Editor!")
;;   (setq dashboard-startup-banner "~/.config/ascii/emacs.txt") 
;;   (setq dashboard-center-content nil) ;; set to 't' for centered content
;;   (setq dashboard-items '((recents . 5)
;;                           (projects . 3)
;;                           ))
;;   :custom
;;   (dashboard-modify-heading-icons '((recents . "file-text")
;; 				      (bookmarks . "book")))
;;   :config
;;   (dashboard-setup-startup-hook))
(setq inhibit-startup-screen t)

;;;; centaur tabs
(use-package centaur-tabs
  :ensure t
  :demand
  ; :config
  ; (centaur-tabs-mode t)
  :bind
  ("C-<prior>" . centaur-tabs-backward)
  ("C-<next>" . centaur-tabs-forward))
(which-key-mode)

;;;; modeline
;; (use-package doom-modeline
;;   :ensure t
;;   :defer t
;;   :init (doom-modeline-mode 1)
;;   :config
;;   (setq doom-modeline-height 35      ;; sets modeline height
;;         doom-modeline-bar-width 5    ;; sets right bar width
;;         doom-modeline-persp-name t   ;; adds perspective name to modeline
;;         doom-modeline-persp-icon t)) ;; adds folder icon next to persp name

;;;; rainbow mode
(use-package rainbow-mode
  :ensure t
  :defer t
  :diminish
  :hook org-mode prog-mode)

;;;; doom themes
(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-homage-black t)) ;;set theme here

;;;; nerd icons
(use-package nerd-icons
  :ensure t)
(defadvice load-theme 
  (before theme-dont-propagate activate)
  (mapc #'disable-theme custom-enabled-themes))

;;;; git gutter
(use-package git-gutter
  :ensure t
  :defer t
  :config
  (global-git-gutter-mode +1))


;;; PROGRAMMING
;;;; undo tree
(use-package undo-tree
  :ensure t
  :defer t
  :hook (after-init . global-undo-tree-mode)
  :config ;; Prevent undo tree files from polluting your git repo
    (setq undo-tree-history-directory-alist '(("." . "~/.config/emacs/undo"))))

;;;; treesit auto
(use-package treesit-auto
  :ensure t
  ;; :defer t could cause issues
  :custom
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

;;;; magit
(unless (package-installed-p 'magit)
  (package-install 'magit))

;;;; eshell syntax highlighting
(use-package eshell-syntax-highlighting
  :after eshell-mode
  :ensure t ;; Install if not already installed.
  :config
  ;; Enable in all Eshell buffers.
  (eshell-syntax-highlighting-global-mode +1))


;;;; vterm
(use-package vterm
  :ensure t
  :defer t
  :config
(setq shell-file-name "/bin/sh"
      vterm-max-scrollback 5000))
(setq vterm-timer-delay nil)

;;;; emamux
(use-package emamux
  :ensure t
  :defer )

;;;; lsp mode
(use-package lsp-mode
  :ensure t
  :defer t
  :init
  ;; set prefix for lsp-command-keymap (few alternatives - "C-l", "C-c l")
  (setq lsp-keymap-prefix "C-c l")
  :hook (;; replace XXX-mode with concrete major-mode(e. g. python-mode)
         (typescript-ts-mode . lsp-deferred)
         (tsx-ts-mode . lsp-deferred)
         (php-ts-mode . lsp-deferred)
         (go-ts-mode . lsp-deferred)
         (rust-ts-mode . lsp)
         (html-ts-mode . lsp)
         (js-ts-mode . lsp)
         (c++-ts-mode . lsp)
         (java-ts-mode . lsp)
         ;; if you want which-key integration
         (lsp-mode . lsp-enable-which-key-integration))
  :commands lsp)

;; format on save
(add-hook 'before-save-hook #'lsp-format-buffer)

;;;; lsp java
(use-package lsp-java
  :ensure t
  :config (add-hook 'java-mode-hook 'lsp))

;;;; eglot
(use-package eglot
  :ensure t
  :hook (java-mode . eglot-ensure)
  :config
  (add-to-list 'eglot-server-programs
               '(java-ts-mode . ("jdtls"))
               '(scheme-mode . ("guile-lsp-server"))))

;;;; flycheck
(use-package flycheck
  :ensure t
  :defer t
  :config
  (add-hook 'after-init-hook #'global-flycheck-mode))



;;;; esup
(use-package esup
  :defer t
  :ensure t)

;;;; dap mode
;; (use-package dap-mode
;;   :ensure t)
;; ;; (dap-mode 1)
;; ;; The modes below are optional
;; (dap-ui-mode 1)
;; ;; enables mouse hover support
;; (dap-tooltip-mode 1)
;; ;; use tooltips for mouse hover
;; ;; if it is not enabled `dap-mode' will use the minibuffer.
;; (tooltip-mode 1)
;; ;; displays floating panel with debug buttons
;; ;; requies emacs 26+
;; (dap-ui-controls-mode 1)
;; configure GDB for native debug
;; (require 'dap-gdb)
;; ;;If gdb is not on your PATH, set or customize dap-gdb-debug-program with the flags requried to start it in DAP mode, e.g.:  
;; ;; (setq dap-gdb-debug-program '("/path/to/gdb" "-i" "dap"))

;;;; dape (dap mode alternative)
;; (use-package dape
;;   :ensure t
;;   :preface
;;   ;; By default dape shares the same keybinding prefix as `gud'
;;   ;; If you do not want to use any prefix, set it to nil.
;;   ;; (setq dape-key-prefix "\C-x\C-a")

;;   :hook
;;   ;; Save breakpoints on quit
;;   (kill-emacs . dape-breakpoint-save)
;;   ;; Load breakpoints on startup
;;   (after-init . dape-breakpoint-load)

;;   :custom
;;   ;; Turn on global bindings for setting breakpoints with mouse
;;   (dape-breakpoint-global-mode +1)

;;   ;; Info buffers to the right
;;   (dape-buffer-window-arrangement 'right)
;;   ;; Info buffers like gud (gdb-mi)
;;   (dape-buffer-window-arrangement 'gud)
;;   (dape-info-hide-mode-line nil)

;;   ;; Projectile users
;;   ;;(dape-cwd-function #'projectile-project-root)

;;   :config
;;   ;; Pulse source line (performance hit)
;;   (add-hook 'dape-display-source-hook #'pulse-momentary-highlight-one-line)

;;   ;; Save buffers on startup, useful for interpreted languages
;;   (add-hook 'dape-start-hook (lambda () (save-some-buffers t t)))

;;   ;; Kill compile buffer on build success
;;   (add-hook 'dape-compile-hook #'kill-buffer)
;;   )

;; For a more ergonomic Emacs and `dape' experience
;; (use-package repeat
;;   :custom
;;   (repeat-mode +1))


;;;; corfu - completion 
(use-package corfu
  :ensure t
  :defer t
  :custom
    (corfu-auto t)
    (corfu-auto-delay 0.2)       ; Wait 200ms before showing suggestions
    (corfu-auto-prefix 2)       ; Show after 2 characters
  :init
    (global-corfu-mode))

;;;; cape - completion
(use-package cape
  :ensure t
  :defer t
  ;; Bind prefix keymap providing all Cape commands under a mnemonic key.
  ;; Press C-c p ? to for help.
  :bind ("C-c p" . cape-prefix-map) ;; Alternative key: M-<tab>, M-p, M-+
  ;; Alternatively bind Cape commands individually.
  ;; :bind (("C-c p d" . cape-dabbrev)
  ;;        ("C-c p h" . cape-history)
  ;;        ("C-c p f" . cape-file)
  ;;        ...)
  :init
  ;; Add to the global default value of `completion-at-point-functions' which is
  ;; used by `completion-at-point'.  The order of the functions matters, the
  ;; first function returning a result wins.  Note that the list of buffer-local
  ;; completion functions takes precedence over the global list.
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block)
  ;; (add-hook 'completion-at-point-functions #'cape-history)
  ;; ...
)

;;;; dired open
(use-package dired-open
  :ensure t
  :defer t
  :config
  (setq dired-open-extensions '(("gif" . "sxiv")
                                ("jpg" . "sxiv")
                                ("png" . "sxiv")
                                ("mkv" . "mpv")
                                ("mp4" . "mpv"))))
;;;; peep dired
(use-package peep-dired
  :ensure t
  :defer t
  :after dired
  :hook (evil-normalize-keymaps . peep-dired-hook)
  :config
    (evil-define-key 'normal dired-mode-map (kbd "h") 'dired-up-directory)
    (evil-define-key 'normal dired-mode-map (kbd "l") 'dired-open-file) ; use dired-find-file instead if not using dired-open package
    (evil-define-key 'normal peep-dired-mode-map (kbd "j") 'peep-dired-next-file)
    (evil-define-key 'normal peep-dired-mode-map (kbd "k") 'peep-dired-prev-file))

;;;; orderless search
(use-package orderless
  :ensure t
  :defer t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

;;;; vertico
(use-package vertico
  :ensure t
  :defer t
  :custom
   (vertico-scroll-margin 0) ;; Different scroll margin
   (vertico-count 20) ;; Show more candidates
   (vertico-resize t) ;; Grow and shrink the Vertico minibuffer
   (vertico-cycle t) ;; Enable cycling for `vertico-next/previous'
  :init
  (vertico-mode))

;;;; consult
(use-package consult
    :ensure t
  :defer t
  ;; Replace bindings. Lazily loaded by `use-package'.
  :bind (;; C-c bindings in `mode-specific-map'
         ("C-c M-x" . consult-mode-command)
         ("C-c h" . consult-history)
         ("C-c k" . consult-kmacro)
         ("C-c m" . consult-man)
         ("C-c i" . consult-info)
         ([remap Info-search] . consult-info)
         ;; C-x bindings in `ctl-x-map'
         ("C-x M-:" . consult-complex-command)     ;; orig. repeat-complex-command
         ("C-x b" . consult-buffer)                ;; orig. switch-to-buffer
         ("C-x 4 b" . consult-buffer-other-window) ;; orig. switch-to-buffer-other-window
         ("C-x 5 b" . consult-buffer-other-frame)  ;; orig. switch-to-buffer-other-frame
         ("C-x t b" . consult-buffer-other-tab)    ;; orig. switch-to-buffer-other-tab
         ("C-x r b" . consult-bookmark)            ;; orig. bookmark-jump
         ("C-x p b" . consult-project-buffer)      ;; orig. project-switch-to-buffer
         ;; Custom M-# bindings for fast register access
         ("M-#" . consult-register-load)
         ("M-'" . consult-register-store)          ;; orig. abbrev-prefix-mark (unrelated)
         ("C-M-#" . consult-register)
         ;; Other custom bindings
         ("M-y" . consult-yank-pop)                ;; orig. yank-pop
         ;; M-g bindings in `goto-map'
         ("M-g e" . consult-compile-error)
         ("M-g r" . consult-grep-match)
         ("M-g f" . consult-flymake)               ;; Alternative: consult-flycheck
         ("M-g g" . consult-goto-line)             ;; orig. goto-line
         ("M-g M-g" . consult-goto-line)           ;; orig. goto-line
         ("M-g o" . consult-outline)               ;; Alternative: consult-org-heading
         ("M-g m" . consult-mark)
         ("M-g k" . consult-global-mark)
         ("M-g i" . consult-imenu)
         ("M-g I" . consult-imenu-multi)
         ;; M-s bindings in `search-map'
         ("M-s d" . consult-find)                  ;; Alternative: consult-fd
         ("M-s c" . consult-locate)
         ("M-s g" . consult-grep)
         ("M-s G" . consult-git-grep)
         ("M-s r" . consult-ripgrep)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ("M-s k" . consult-keep-lines)
         ("M-s u" . consult-focus-lines)
         ;; Isearch integration
         ("M-s e" . consult-isearch-history)
         :map isearch-mode-map
         ("M-e" . consult-isearch-history)         ;; orig. isearch-edit-string
         ("M-s e" . consult-isearch-history)       ;; orig. isearch-edit-string
         ("M-s l" . consult-line)                  ;; needed by consult-line to detect isearch
         ("M-s L" . consult-line-multi)            ;; needed by consult-line to detect isearch
         ;; Minibuffer history
         :map minibuffer-local-map
         ("M-s" . consult-history)                 ;; orig. next-matching-history-element
         ("M-r" . consult-history))                ;; orig. previous-matching-history-element

  ;; The :init configuration is always executed (Not lazy)
  :init

  ;; Tweak the register preview for `consult-register-load',
  ;; `consult-register-store' and the built-in commands.  This improves the
  ;; register formatting, adds thin separator lines, register sorting and hides
  ;; the window mode line.
  (advice-add #'register-preview :override #'consult-register-window)
  (setq register-preview-delay 0.5)

  ;; Use Consult to select xref locations with preview
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)

  ;; Configure other variables and modes in the :config section,
  ;; after lazily loading the package.
  :config

  ;; Optionally configure preview. The default value
  ;; is 'any, such that any key triggers the preview.
  ;; (setq consult-preview-key 'any)
  ;; (setq consult-preview-key "M-.")
  ;; (setq consult-preview-key '("S-<down>" "S-<up>"))
  ;; For some commands and buffer sources it is useful to configure the
  ;; :preview-key on a per-command basis using the `consult-customize' macro.
  (consult-customize
   consult-theme :preview-key '(:debounce 0.2 any)
   consult-ripgrep consult-git-grep consult-grep consult-man
   consult-bookmark consult-recent-file consult-xref
   consult-source-bookmark consult-source-file-register
   consult-source-recent-file consult-source-project-recent-file
   ;; :preview-key "M-."
   :preview-key '(:debounce 0.4 any))

  ;; Optionally configure the narrowing key.
  ;; Both < and C-+ work reasonably well.
  (setq consult-narrow-key "<") ;; "C-+"

  ;; Optionally make narrowing help available in the minibuffer.
  ;; You may want to use `embark-prefix-help-command' or which-key instead.
  ;; (keymap-set consult-narrow-map (concat consult-narrow-key " ?") #'consult-narrow-help)
)

;;;; marginalia
(use-package marginalia
  :ensure t
  :defer t
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))

  ;; The :init section is always executed.
  :init

  ;; Marginalia must be activated in the :init section of use-package such that
  ;; the mode gets enabled right away. Note that this forces loading the
  ;; package.
  (marginalia-mode))

;;; LLM
;;;; gptel as the base
(use-package gptel
  :ensure t
  :defer t
  :init
    ;; extras: elysium, corfu integration, cape integration
    (gptel-make-deepseek "DeepSeek"       ;Any name you want
    :stream t                           ;for streaming responses
    :key 'gptel-api-key-from-auth-source)               ;can be a function that returns the key

    ;; The above code makes the backend available to select. If you want it to be the default backend for gptel, you can set this as the value of gptel-backend. Use this instead of the above.
    ;; OPTIONAL configuration
    (setq gptel-model   'deepseek-flash
        gptel-backend (gptel-make-deepseek "DeepSeek"
                        :stream t
                        :key 'gptel-api-key-from-auth-source))

    ;; SOURCE https://gptel.org/manual.html#org0044576
    ;;  The Model Context Protocol (MCP) is a protocol for providing resources and tools to LLMs, and many MCP servers exist that provide LLM tools for file access, database connections, API integrations etc. The [BROKEN LINK: mcp.el] package for Emacs can act as an MCP client and manage these tool calls for gptel.

    ;; To use MCP servers with gptel, you thus need three pieces:

    ;;     The mcp.el package for Emacs, available on MELPA.
    ;;     MCP servers configured for and running via mcp.el.
    ;;     gptel and access to an LLM

    ;; gptel includes gptel-integrations, a small library to make this more convenient. This library is not automatically loaded by gptel, so if you would like to use it you have to require it: 

  )

;;;; mcp for gptel
;; SOURCE https://github.com/lizqwerscott/mcp.el
(use-package mcp
  :ensure t
  :defer t
  :after gptel
  :custom (mcp-hub-servers
            `(("filesystem" . (:command "npx"
                              :args ("-y" "@modelcontextprotocol/server-filesystem")
                              :roots ("/home/charalambos/Documents/clankers/"))) ;;Access to all projects, see if we can integrate with project.el
             ("fetch" . (:command "uvx" :args ("mcp-server-fetch")))
             ;; ("qdrant" . (:url "[http://localhost:8000/sse](http://localhost:8000/sse)"))
             ;; ("graphlit" . (
             ;;                :command "npx"
             ;;                :args ("-y" "graphlit-mcp-server")
             ;;                :env (
             ;;                      :GRAPHLIT_ORGANIZATION_ID "your-organization-id"
             ;;                      :GRAPHLIT_ENVIRONMENT_ID "your-environment-id"
             ;;                      :GRAPHLIT_JWT_SECRET "your-jwt-secret")))
             ))
  :config (require 'mcp-hub)
  :hook (after-init . mcp-hub-start-all-server)
  :init (require 'gptel-integrations)
  )

;;;; ECA (editor code assistant)
(use-package eca
  :defer t
  :vc (:url "https://github.com/editor-code-assistant/eca-emacs" :rev :newest))


;;;; justl
(use-package justl
  :ensure t)

;;;; devdocs
(use-package devdocs
  :defer t
  :ensure t)

;;;; csv mode
(use-package csv-mode
  :defer t
  :ensure t)


;;;; auctex
(use-package auctex
  ;;:defer t
  :ensure t)

;;;; olivetti
(use-package olivetti
  :ensure t
  :defer t)

;;;; writeroom mode
(use-package writeroom-mode
  :ensure t
  :defer t)



;;; FUNCTIONS
;;;; functions
(defun my/olivetti-setup ()
  (if olivetti-mode
      (progn
        (setq-local mode-line-format nil)
        (display-line-numbers-mode -1)
        (tab-bar-mode -1)
        (set-frame-parameter nil 'fullscreen 'fullboth))
    (kill-local-variable 'mode-line-format)
    (display-line-numbers-mode 1)
    (tab-bar-mode 1)
    (set-frame-parameter nil 'fullscreen nil)))

(add-hook 'olivetti-mode-hook #'my/olivetti-setup)

(defun my/mcp-set-root-to-current-dir ()
  "Set filesystem MCP root to the current directory."
  (interactive)
  (mcp-set-roots "filesystem"
                 (list (expand-file-name default-directory))))

(defun my/project-run-task ()
  (interactive)
  (let* ((project (project-current))
         (root (if project
                   (project-root project)
                 (user-error "Not inside a project")))
         (dir (expand-file-name "scripts" root)))

    (unless (file-directory-p dir)
      (user-error "No scripts directory in %s" root))

    (let* ((files (directory-files dir nil "\\.sh$"))
           (choice (completing-read "Select script: " files nil t))
           (script (expand-file-name choice dir))
           (buffer (get-buffer-create "*Project Task*"))
           (command (format "bash %s" (shell-quote-argument script))))

      (with-current-buffer buffer
        (erase-buffer)
        (insert (format "$ %s\n\n" command)))

      (let ((process (start-process-shell-command
                      "project-task"
                      buffer
                      command)))
        (display-buffer buffer)))))

(defun my/just-run ()
  (interactive)
  (let* ((recipes (split-string
                   (string-trim
                    (shell-command-to-string "just --summary"))
                   " " t))
         (recipe (completing-read "Just recipe: " recipes nil t)))
    (compile (concat "just --color never "
                     (shell-quote-argument recipe)))))

(defun my/reload-config ()
  (interactive)
  (load-file "~/.config/emacs/init.el"))

(defun my/open-config ()
  (interactive)
  (find-file user-init-file))

(defun my/toggle-vterm ()
  (interactive)
  (if (derived-mode-p 'vterm-mode)
      (previous-buffer)
    (vterm)))

(defun my/toggle-light-mode ()
  (interactive)
  (load-theme 'modus-operandi-tinted t))

(defun my/toggle-dark-mode ()
  (interactive)
  (load-theme 'modus-vivendi-deuteranopia t))

(defun my/open-current-file-with-default-app ()
  (interactive)
  (when buffer-file-name
    (call-process "xdg-open" nil 0 nil buffer-file-name)))


;;; ORG MODE 
;;;; org mode
(require 'org)
(require 'calendar)
(require 'diary-lib)
(require 'diary-icalendar)
(add-to-list 'org-modules 'org-habit)

(setq org-agenda-files '("~/org/"))
;; active Babel languages
(org-babel-do-load-languages
'org-babel-load-languages
'((shell . t)
  (python . t)
  (julia . t)
  (octave . t)
  (haskell . t)))


;;(setq calendar-date-style 'iso)
;; Include Emacs Diary entries in the Org agenda
(setq org-agenda-include-diary t)
(add-hook 'diary-mark-entries-hook
          #'diary-mark-included-diary-files)

(add-hook 'diary-nongregorian-marking-hook
          #'diary-icalendar-mark-entries)

(add-hook 'diary-list-entries-hook
          #'diary-include-other-diary-files)

(add-hook 'diary-nongregorian-listing-hook
          #'diary-icalendar-display-entries)
(custom-set-faces
 '(org-level-1 ((t (:height 1.3))))
 '(org-level-2 ((t (:height 1.2))))
 '(org-level-3 ((t (:height 1.1)))))

;;icalendar integration
;; (add-hook 'diary-mark-entries-hook
;;           #'diary-mark-included-diary-files)
;; (add-hook 'diary-nongregorian-marking-hook
;;           #'diary-icalendar-mark-entries)
;; (add-hook 'diary-list-entries-hook
;;           #'diary-include-other-diary-files)
;; (add-hook 'diary-nongregorian-listing-hook
;;           #'diary-icalendar-display-entries)

;;;; toc org
(use-package toc-org
    :ensure t
    :commands toc-org-enable
    :init (add-hook 'org-mode-hook 'toc-org-enable))
(add-hook 'org-mode-hook 'org-indent-mode)

;;;; org bullets
(use-package org-bullets
  :ensure t)
(add-hook 'org-mode-hook (lambda () (org-bullets-mode 1)))

;;;; ox gfm 
;; github flavored markdown
(use-package ox-gfm
  :ensure t
  :defer t
  :after org)
(defvar my-notes-dir "~/wiki/org")
(defvar my-site-dir "~/wiki/org/site")


(setq org-publish-project-alist
      '(("notes"
         :base-directory "~/wiki/org"
         :publishing-directory "~/wiki/org/site" 
         :recursive t
         :publishing-function org-html-publish-to-html
         :html-head "<link rel=\"stylesheet\" type=\"text/css\" href=\"style.css\">"
         :with-author t
         :with-creator nil
         :with-toc t
         :section-numbers nil)

        ("static"
         :base-directory ,my-notes-dir
         :publishing-directory ,my-site-dir
         :recursive t
         :base-extension "css\\|js\\|png\\|jpg\\|gif"
         :publishing-function org-publish-attachment)

        ("website"
         :components ("notes" "static"))))

;; (defun ek/babel-ansi ()
;;   (when-let ((beg (org-babel-where-is-src-block-result nil nil)))
;;     (save-excursion
;;       (goto-char beg)
;;       (when (looking-at org-babel-result-regexp)
;;         (let ((end (org-babel-result-end))
;;               (ansi-color-context-region nil))
;;           (ansi-color-apply-on-region beg end))))))
;; (add-hook 'org-babel-after-execute-hook 'ek/babel-ansi)

(setq TeX-auto-save t)
(setq TeX-parse-self t)
(setq-default TeX-master nil)

;; Use Aspell for spelling.
(setq ispell-program-name "aspell"
      ispell-dictionary "en")

;; Spell-check prose automatically.
(add-hook 'text-mode-hook #'flyspell-mode)

;; Spell-check comments and strings in source code.
(add-hook 'prog-mode-hook #'flyspell-prog-mode)

;; Spell-check Org files.
(add-hook 'org-mode-hook #'flyspell-mode)

;;;; Journal mode
(use-package org-journal
  :ensure t
  :custom
  (org-journal-dir "~/Documents/journal/daily/")
  (org-journal-file-type 'daily)
  (org-journal-date-format "%Y-%m-%d")
  (org-journal-file-format "%Y-%m-%d.org")
  :bind
  ("C-c d" . org-journal-new-entry))

;;; LISP
;;;; paredit
(use-package paredit :ensure t)

;;;; geiser
(use-package geiser-guile :ensure t)
(use-package geiser-racket :ensure t)
(use-package slime :ensure t :config (setq inferior-lisp-program "sbcl"))

;;;; evil mode
(use-package evil
     :ensure t
     :config
     (evil-mode 1)
     (evil-set-undo-system 'undo-tree)
)

;;;; general el
(use-package general
  :ensure t
  :config
  (general-evil-setup)

  (general-define-key
    :states '(normal visual)
    :keymaps 'override
    :prefix "SPC"

    ;; Buffer commands
    ;; "b"  '(:ignore t :wk "buffer")
    ;; "bb" '(switch-to-buffer :wk "Switch buffer")
    ;; "bk" '(kill-this-buffer :wk "Kill this buffer")
    ;; "bn" '(next-buffer :wk "Next buffer")
    ;; "bp" '(previous-buffer :wk "Previous buffer")
    ;; "br" '(revert-buffer :wk "Reload buffer")

    ;; shell
    "ss" '(shell-command :wk "shell")

    ;; Editing
    "c"  '(comment-line :wk "Comment line")
    "w"  '(ispell-word :wk "Spell Word")

    "o"  '(my/open-current-file-with-default-app :wk "xdg open")


    ;; Evil
    "t"  '(:ignore t :wk "toggle")
    "te" '(evil-mode :wk "Toggle Evil mode")
    "tf" '(olivetti-mode :wk "Toggle Focus mode")
    "tt" '(my/toggle-vterm :wk "Toggle vterm")
    "tl" '(my/toggle-light-mode :wk "toggle light mode")
    "td" '(my/toggle-dark-mode :wk "toggle dark mode")


    "ac" '(emamux:new-window :wk "emamux:new-window")

    ;; Search and replace
    ;;"r"  '(query-replace :wk "Query replace")
    ;;"R"  '(query-replace-regexp :wk "Query replace regexp")

    ;; Emacs config
    "e"  '(:ignore t :wk "Emacs")
    "er" '(my/reload-config :wk "Reload config")
    "ee" '(my/open-config :wk "Open config")

    ;; Navigation
    "i"  '(imenu :wk "Imenu")
    "xs" '(save-buffer :wk "Save Buffer")
    "xf" '(find-file :wk "Find File")
    "xb" '(consult-buffer :wk "Consult Buffer")
    "xd" '(dired-jump :wk "Dired")
    "pc" '(project-compile :wk "run dev")
    "pb" '(consult-project-buffer :wk "find project buffer")
    "pf" '(project-find-file :wk "find file in project")
    ;; "pr" '(my/project-root :wk "find project root") wont work


    "<left>" '(previous-buffer :wk "previous buffer")
    "<right>" '(next-buffer :wk "next buffer")

    "gs" '(gptel-send :wk "GPT query Buffer")
    "ga" '(gptel-abort :wk "GPT ABORT")
    "gm" '(gptel-menu :wk "GPT menu")
    "gc" '(gptel-mcp-connect :wk "MCP connect")
    "gd" '(my/mcp-set-root-to-current-dir :wk "MCP set to current dir")
    "bo" '(consult-outline :wk "consult outline buffer")
    "jd" '(org-journal-new-entry :wk "new daily journal")
  )
)

;;; KEYBINDS
;;;; keybinds
(global-set-key (kbd "C-=") 'text-scale-increase)
(global-set-key (kbd "C--") 'text-scale-decrease)
(global-set-key (kbd "<C-wheel-up>") 'text-scale-increase)
(global-set-key (kbd "<C-wheel-down>") 'text-scale-decrease)
(global-set-key (kbd "C-c t t") #'my/toggle-vterm)
;; search and replace, could also do C-c s r
;; (global-set-key (kbd "C-c r") 'query-replace)
;; (global-set-key (kbd "C-c R") 'query-replace-regexp)   
(global-set-key (kbd "C-c t e") #'evil-mode)
;; (global-set-key (kbd "C-c c") 'comment-line)
(global-set-key (kbd "C-c e r") #'my/reload-config) 
(global-set-key (kbd "C-c e e") #'my/open-config)
(with-eval-after-load 'lsp-mode
  (evil-define-key 'normal lsp-mode-map
    (kbd "SPC l") lsp-command-map))
(evil-define-key 'normal global-map
  (kbd "SPC SPC") #'execute-extended-command)

(provide 'init)
;;; init.el ends here
