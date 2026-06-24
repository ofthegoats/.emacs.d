;; configuration at startup
(setq visible-bell t)
(tool-bar-mode 0)
(menu-bar-mode 0)
(add-to-list 'default-frame-alist
	     '(font . "Iosevka Curly Slab 13"))
(which-key-mode t)
(context-menu-mode t)
(setq make-backup-files nil)

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/"))

(use-package ef-themes
  :ensure t
  :defer nil
  :config (load-theme 'ef-eagle t))

(recentf-mode 1)

(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;; utilities
(load "/home/piotr/.emacs.d/elisp/util/evil.el")
(load "/home/piotr/.emacs.d/elisp/util/completion.el")
(load "/home/piotr/.emacs.d/elisp/util/git.el")

;; extras
(load "/home/piotr/.emacs.d/elisp/extra/org.el")
(load "/home/piotr/.emacs.d/elisp/extra/consulting.el")
(load "/home/piotr/.emacs.d/elisp/extra/denote.el")
(load "/home/piotr/.emacs.d/elisp/extra/dashboard.el")
(load "/home/piotr/.emacs.d/elisp/extra/rss.el")

;; languages
(load "/home/piotr/.emacs.d/elisp/langs/latex.el")
(load "/home/piotr/.emacs.d/elisp/langs/lsp.el")
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(inhibit-startup-screen t)
 '(org-agenda-files '("~/Notes/dates.org" "/home/piotr/Notes/projects.org"))
 '(package-selected-packages
   '(cape cdlatex consult corfu dashboard denote ef-themes elfeed
	  emacs-dashboard evil-collection evil-commentary evil-snipe
	  evil-surround evil-tex flycheck-eglot git-gutter kind-icon
	  magit)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
