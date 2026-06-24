(use-package calendar
  :ensure nil
  :config
  (load "/home/piotr/.emacs.d/elisp/extra/polish-holiays.el")
  (setq holiday-other-holidays (append swieta-panstwowe-pozostałe-święta ustawowo-wolne-od-pracy swieta-katolickie))
  (calendar-set-date-style 'european))

(use-package org
  :ensure nil
  :init (setq org-agenda-start-on-weekday 0))
