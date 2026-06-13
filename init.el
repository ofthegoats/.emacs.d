;; configuration at startup
(setq visible-bell t)
(tool-bar-mode 0)
(menu-bar-mode 0)
(add-to-list 'default-frame-alist
	     '(font . "Iosevka Curly Slab 12"))
(which-key-mode t)
(context-menu-mode t)
(setq make-backup-files nil)

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/"))

(use-package ef-themes
  :ensure t
  :defer nil
  :config (load-theme 'ef-melissa-dark t))

(setq ido-enable-flex-matching t
      ido-everywhere t)
(fido-mode 1)

;; utilities
(load "/home/piotr/.emacs.d/elisp/util/evil.el")
(load "/home/piotr/.emacs.d/elisp/util/completion.el")
(load "/home/piotr/.emacs.d/elisp/util/git.el")

;; extras
(load "/home/piotr/.emacs.d/elisp/extra/consulting.el")
(load "/home/piotr/.emacs.d/elisp/extra/denote.el")

;; languages
(load "/home/piotr/.emacs.d/elisp/langs/latex.el")
(load "/home/piotr/.emacs.d/elisp/langs/lsp.el")
