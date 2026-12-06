;; magit
(setq magit-auto-revert-mode nil)

(global-set-key (kbd "C-c m s") 'magit-status)
(global-set-key (kbd "C-c m l") 'magit-log)

(defun my/magit-kill-all-buffers ()
  (interactive)
  (let ((bufs (seq-filter
               (lambda (buf)
                 (with-current-buffer buf
                   (derived-mode-p 'magit-mode)))
               (buffer-list))))
    (magit-restore-window-configuration)
    (mapc #'kill-buffer bufs)))

(with-eval-after-load 'magit
  (define-key magit-status-mode-map (kbd "q") #'my/magit-kill-all-buffers))
