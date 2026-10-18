(use-package eglot
  :ensure nil
  :hook ((LaTeX-mode . eglot-ensure)
	 (haskell-mode . eglot-ensure)))

(use-package flycheck
  :ensure t
  :init (global-flycheck-mode))

(use-package flycheck-eglot
  :ensure t
  :after (flycheck eglot)
  :config (global-flycheck-eglot-mode 1))
