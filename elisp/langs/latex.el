;; FIXME: something is re-binding M-C-i to something other than `complete-at-point'.
(use-package auctex
  :ensure t
  :defer t)

(use-package reftex
  :ensure nil)

(use-package cdlatex
  :ensure t
  :defer t
  :hook ((latex-mode . turn-on-cdlatex)
	 (LaTeX-mode . turn-on-cdlatex)))
