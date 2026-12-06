;; dired
(add-hook 'dired-mode-hook #'nerd-icons-dired-mode)
(setq dired-create-destination-dirs 'always)
(setq dired-dwim-target t)
(setq dired-listing-switches "-alh")
(setq dired-mouse-drag-files t)
(put 'dired-find-alternate-file 'disabled nil)
(setq dired-omit-files "\\`[.]?#\\|\\`.direnv\\'")
