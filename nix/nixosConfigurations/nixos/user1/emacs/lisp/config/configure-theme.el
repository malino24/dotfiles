;; Theme
(setq custom-safe-themes t)

(defun my/load-theme (&optional frame)
  (load-theme 'base16-material-darker)
  (set-face-attribute 'line-number frame :background 'nil)
  (set-face-attribute 'line-number-current-line frame :background 'nil))

(my/load-theme)
(add-hook 'after-make-frame-functions #'my/load-theme)

(set-fringe-mode 0)

;; Font
(add-to-list 'default-frame-alist '(font . "JetBrainsMono Nerd Font-18"))
