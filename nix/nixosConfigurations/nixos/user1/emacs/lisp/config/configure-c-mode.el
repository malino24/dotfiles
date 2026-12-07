;; c-mode
(add-hook 'c-mode-hook (lambda()
                        (c-set-style "bsd")
                        (setq c-basic-offset 4)
                        (c-toggle-comment-style -1)))
