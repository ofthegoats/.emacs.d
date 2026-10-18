(use-package haskell-mode
  :ensure t
  :init (add-to-list 'exec-path "/home/piotr/.ghcup/bin/")
  :hook (haskell-mode . interactive-haskell-mode))
