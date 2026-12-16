;;; -*- lexical-binding: t; -*-

(setq byte-compile-warnings '(cl-functions))

; eln-cache
(when (and (fboundp 'native-comp-available-p)
           (native-comp-available-p))
  (startup-redirect-eln-cache
   (expand-file-name "emacs/eln-cache"
                     (or (getenv "XDG_CACHE_HOME")
                         "~/.cache"))))
