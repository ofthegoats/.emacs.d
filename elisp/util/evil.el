(use-package evil
  :ensure t
  :defer nil
  :init
  (setq evil-want-integration t
	evil-want-keybinding nil)
  :config (evil-mode 1))

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (setq evil-collection-binding-overrides
	'((repl-submit :state insert)
	  (repl-newline :state normal)))
  (evil-collection-init))

(use-package evil-surround
  :after evil
  :ensure t
  :config (global-evil-surround-mode 1))

(use-package evil-commentary
  :after evil
  :ensure t
  :config (evil-commentary-mode 1))

(use-package evil-snipe
  :after evil
  :defer nil
  :ensure t
  :hook (magit-mode . turn-off-evil-snipe-override-mode)
  :init
  (setq evil-snipe-scope 'visible)
  :config
  (evil-snipe-mode 1)
  (evil-snipe-override-mode 1))

(use-package evil-tex
  :ensure t
  :defer t
  :hook (LaTeX-mode . evil-tex-mode))
