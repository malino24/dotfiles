;; Warnings
(setq warning-minimum-level :error)
(setq native-comp-async-report-warnings-errors 'silent)

;; Minor modes for frame
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(savehist-mode 1)

;; Minor modes for buffer
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

;; Preferences
(setq auto-save-default nil)
(setq-default indent-tabs-mode nil)
(setq inhibit-splash-screen t)
(setq make-backup-files nil)
(setq-default tab-width 4)
(setq use-short-answers t)
(setq vc-follow-symlinks t)
(setq visible-bell nil)
(add-to-list 'default-frame-alist '(fullscreen . maximized))
(setenv "MANROFFOPT" "-c")

;; Theme
(setq custom-safe-themes t)
(load-theme 'base16-material-darker)
(set-face-attribute 'line-number nil :background nil)
(set-fringe-mode 0)

;; Font
(add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font-18"))
