;; vterm
(global-set-key (kbd "<f12>") 'vterm)
(add-hook 'vterm-mode-hook (lambda() (display-line-numbers-mode 0)))
