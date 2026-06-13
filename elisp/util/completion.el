(use-package corfu
  :ensure t
  :defer t
  :init
  (corfu-popupinfo-mode t)
  (setq corfu-auto t
	corfu-auto-delay 0.2
	corfu-auto-trigger "."
	corfu-quit-no-match 'separator)
  (global-corfu-mode t))
  

(use-package kind-icon
  :ensure t
  :after corfu
  :config (add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter))

(use-package cape
  :ensure t
  :defer t
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file))
