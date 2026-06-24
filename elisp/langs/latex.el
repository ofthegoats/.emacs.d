;; FIXME: something is re-binding M-C-i to something other than `complete-at-point'.
(use-package auctex
  :after tex
  :ensure t
  :defer t
  :custom (TeX-view-program-selection '((output-pdf "Zathura")))
  :config
  (setq TeX-source-correlate-method 'synctex)
  (TeX-source-correlate-mode 1)
  (setq TeX-source-correlate-start-server t))

(use-package reftex
  :after tex
  :ensure nil
  :hook ((latex-mode . reftex-mode)
	 (LaTeX-mode . reftex-mode)))

(use-package cdlatex
  :after tex
  :ensure t
  :defer t
  :hook ((latex-mode . turn-on-cdlatex)
	 (LaTeX-mode . turn-on-cdlatex)))
