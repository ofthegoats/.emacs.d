(use-package dashboard
  :ensure t
  :init (setq dashboard-items '((recents . 5)
				(projects . 5)
				(bookmarks . 5)
				(agenda . 5)))
  :config (dashboard-setup-startup-hook))
