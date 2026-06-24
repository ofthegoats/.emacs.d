;; TODO: fix the arXiv feeds?
;; TODO: chage the `shr-face' or something
(use-package elfeed
  :ensure t
  :init
  (setq elfeed-feeds '(("https://rss.arxiv.org/rss/math.CT+math.AT+math.LO" arxiv maths)
		       ("https://rss.arxiv.org/rss/cs.PL+cs.LO+cs.FL" arxiv informatics)
		       ("https://archlinux.org/feeds/news" archlinux news)
		       ("https://www.0xsid.com/blog/rss.xml" blog)
		       ("https://drewdevault.com/blog/index.xml" blog)
		       ("https://gwaithimirdain.github.io/feed.xml" blog)
		       ("https://kevquirk.com/feed"  blog)
		       ("https://blog.plover.com/index.rss" blog)
		       ("https://xkcd.com/rss.xml" webcomic)
		       ("https://xkcd.com/rss.xml" webcomic)
		       ("https://www.youtube.com/feeds/videos.xml?channel_id=UC6_J0wZdqcoRVs0Mck922SQ" youtube video)))
  )
