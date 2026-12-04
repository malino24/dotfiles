;; vterm
(global-set-key (kbd "<f12>") 'vterm)
(add-hook 'vterm-mode-hook (lambda() (display-line-numbers-mode 0)))

(use-package eterm-256color :ensure)
(add-hook 'term-mode-hook #'eterm-256color-mode)
(add-hook 'ansi-term-mode-hook #'eterm-256color-mode)
