(use-package magit
  :ensure t
  :defer t)

(use-package git-gutter
  :ensure t
  :defer t
  :config (global-git-gutter-mode 1))

(use-package magit-todos
  :ensure t
  :after magit
  :config (magit-todos-mode 1))
