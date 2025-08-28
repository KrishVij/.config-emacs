;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((((class color) (min-colors 89)) (:foreground "#839496" :background "#002b36")))))

;; setting utf-8 as the default 
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(set-window-scroll-bars (minibuffer-window) nil nil)
(window-divider-mode -1)
(global-hl-line-mode 1)
(global-visual-line-mode 1)

;;Assume that I always want to kill the current buffer when hitting C-x k.
(defun +kill-current-buffer ()
  "Kill the current buffer without prompting."
  (interactive)
  (kill-buffer (current-buffer)))

(global-set-key (kbd "C-x k") '+kill-current-buffer)

;;Installing Use Package
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Comment/uncomment this line to enable MELPA Stable if desired.  See `package-archive-priorities`
;; and `package-pinned-packages`. Most users will not need or want to do this.
;;(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)
(package-initialize)

;;Below are use-package settings taken from the one and only Harry Schartz

;;This makes sure that use-package will install the package if it’s not already available.No Need For :ensure t in every package
(require 'use-package-ensure)
(setq use-package-always-ensure t)

;;Always compile packages, and use the newest version available.
(use-package auto-compile
  :demand t
  :config (auto-compile-on-load-mode))

(setq load-prefer-newer t)

;;Disable deprecation warnings about cl. The cl library has been deprecated, but lots of packages still use it.
;;I cant control that, but I can disable the warnings
(setq byte-compile-warnings '(cl-functions))

;;Don’t pop up a buffer to warn me about deprecations and other minor issues.
(setq warning-minimum-level :emergency)

;;Sensible Defaults Package
(use-package sensible-defaults
  :config
  (sensible-defaults/use-all-settings)
  (sensible-defaults/use-all-keybindings))

;;Colorscheme: Solarized-dark
(use-package solarized-theme
  :ensure t
  :config
  (setq solarized-highlight-numbers t)
  (setq solarized-high-contrast-mode-line t)
  (setq solarized-distinct-fringe-background nil)
  (load-theme 'solarized-dark t))

;;For smooth scrolling
(pixel-scroll-precision-mode 1)

(defvar +scroll-delta 180)

(defun +scroll-up-some ()
  (interactive)
  (pixel-scroll-precision-scroll-up +scroll-delta))

(defun +scroll-down-some ()
  (interactive)
  (pixel-scroll-precision-scroll-down +scroll-delta))

;;Font:Jetbrains Mono Nerd Font Mono
(set-frame-font "JetBrains Mono-14" nil t)
(setq-default indent-tabs-mode t)
(setq tab-width 4)

;;Smartparens package to work in below mentioned mode
(use-package smartparens
  :ensure smartparens  ;; install the package
  :hook (prog-mode c-mode emacs-lisp-mode text-mode markdown-mode) ;; add `smartparens-mode` to these hooks
  :config
  ;; load default config
  (require 'smartparens-config))

;;Below is the Avy-mode config
(use-package avy
  :ensure t
  :config
  (global-set-key (kbd "M-s") 'avy-goto-char-timer))

;;Dumb-jump for go to definitions as godef under go-mode doesnt work
(use-package dumb-jump
  :ensure t
  :config
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate))

;;Adding Aggressive indent as normal indentation dont work for like go mode
(use-package aggressive-indent
  :ensure t
  :init
  (setq xref-show-definitions-function #'xref-show-definitions-completing-read)
  :config
  (global-aggressive-indent-mode 1))

;;Adding Multiple-cursors because its hacky and cool as hell
(use-package multiple-cursors
  :ensure t
  :config
  (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
  (global-set-key (kbd "C->") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this))

;;Terminal in emacs
;;(use-package multi-vterm)

;;Below will be all my programming language settings
(use-package go-mode
  :ensure t
  :config
  (setq gofmt-command "goimports")
  (add-hook 'before-save-hook 'gofmt-before-save))
