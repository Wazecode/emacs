;; -*- lexical-binding: t; -*-

;; MacOs
(if (string-equal system-type "darwin")
    (load (expand-file-name "darwin" user-emacs-directory))
  (set-frame-font "IosevkaNerdFont 12" nil t)
  )
;; Remove UI
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)
(add-to-list 'default-frame-alist '(undecorated . t))

;;Full screen by default
(push '(fullscreen . maximized) default-frame-alist)

;;Theme
(load (expand-file-name "atom-one-dark-theme" user-emacs-directory))
(load-theme 'atom-one-dark t)

;;no backup files
(setq make-backup-files nil)

;; Move Customize settings out of init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))

;; highlight current line
(global-hl-line-mode 1)

;; Add Melpa packages
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

;;Package settings

;; Web-Mode
(add-to-list 'auto-mode-alist '("\\.ts\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.html?\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.css?\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.js\\'" . web-mode))
(add-to-list 'auto-mode-alist '("\\.astro\\'" . web-mode))

;;Mulitple Cursors
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)

(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;;Org-Journal
(setq org-journal-dir "~/Documents/Org/")
(global-set-key (kbd "C-x j") 'org-journal-new-entry)
