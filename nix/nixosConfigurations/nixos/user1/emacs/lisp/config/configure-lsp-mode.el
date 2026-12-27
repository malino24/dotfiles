;; lsp-mode
(use-package lsp-mode
  :ensure t
  :commands (lsp lsp-deferred)
  :hook ((c-mode . lsp-deferred)
         (c++-mode . lsp-deferred)
         (lsp-mode . lsp-enable-which-key-integration))
  :init (setq lsp-keymap-prefix "C-c l"))

(setq flymake-indicator-type nil)
(setq lsp-auto-guess-root nil)
(setq lsp-completion-provider :none)
(setq lsp-enable-snippet nil)
(setq lsp-enable-on-type-formatting nil)
(setq lsp-headerline-breadcrumb-enable nil)
(setq lsp-idle-delay 0.5)
(setq lsp-signature-render-documentation nil)

(setq lsp-signature-auto-activate nil)

(with-eval-after-load 'lsp-mode
  (require 'lsp-clangd)
  (setq lsp-clients-clangd-library-directories '("/usr" "/nix/store")))
