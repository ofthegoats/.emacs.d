(use-package calendar
  :ensure nil
  :config
  (load "/home/piotr/.emacs.d/elisp/extra/polish-holiays.el")
  (setq holiday-other-holidays (append swieta-panstwowe-pozostałe-święta ustawowo-wolne-od-pracy swieta-katolickie))
  (calendar-set-date-style 'european))

(use-package org
  :ensure nil
  :init
  (setq org-agenda-start-on-weekday 0
	org-agenda-span 1)
  (setq org-publish-project-alist
	`(("Website-org"
	   :base-directory "~/Website/"
	   :base-extension "org"
	   :exclude ,(rx (seq line-start "docs/"))
	   :recursive t
	   :publishing-directory "~/Website/docs/"
	   :publishing-function org-html-publish-to-html)
	  ("Website-static"
	   :base-directory "~/Website/static/"
	   :base-extension ".*"
	   :recursive t
	   :publishing-directory "~/Website/docs/static/"
	   :publishing-function org-publish-attachment)
	  ("Website" :components ("Website-org" "Website-static"))
	  ))
  )

(use-package org-super-agenda
  :ensure t
  :init
  (org-super-agenda-mode)
  (setq org-super-agenda-groups
	'((:name "Calendar" :category "Calendar" :tag "holiday" :tag "birthday")
	  (:name "Today" :time-grid t :date today)
	  (:name "Overdue" :deadline past :scheduled past)
	  (:name "Research" :tag "reading" :tag "research" :tag "writing" :tag "conference")
	  (:name "Teaching" :tag "teaching")
	  (:name "Homework" :tag "homework"))))

(use-package org-roam
  :ensure t
  :init
  (setq org-roam-directory "/home/piotr/Notes/")
  (org-roam-db-autosync-mode))
