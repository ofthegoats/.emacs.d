(use-package denote
  :ensure t
  :defer t
  :hook (dired-mode . dinote-dired-mode)
  :config (setq denote-directory (expand-file-name "~/Notes/")))
