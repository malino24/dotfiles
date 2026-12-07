;; ibuffer
(require 'ibuf-ext)

(add-to-list 'ibuffer-never-show-predicates "^\\*Messages")
(add-to-list 'ibuffer-never-show-predicates "^\\*envrc")
(add-to-list 'ibuffer-never-show-predicates "^\\*lsp")
(add-to-list 'ibuffer-never-show-predicates "^\\*clangd")
(add-to-list 'ibuffer-never-show-predicates "^\\magit")
(add-to-list 'ibuffer-never-show-predicates "^\\*Flymake")

(global-set-key (kbd "C-x C-b") 'ibuffer)
