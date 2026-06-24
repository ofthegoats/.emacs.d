(use-package denote
  :ensure t
  :defer t
  :hook (dired-mode . denote-dired-mode)
  :config (setq denote-directory (expand-file-name "~/Notes/")))
