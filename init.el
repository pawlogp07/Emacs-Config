(setq inhibit-startup-message t)
(setq visible-bell t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode 1)
(load-theme 'modus-vivendi' t)
(desktop-save-mode 1)
(setq desktop-save 'if-exists)
(recentf-mode 1)
(global-set-key (kbd "C-c r") 'recentf-open-files)
(save-place-mode 1)
(fset 'yes-or-no-p 'y-or-n-p)
(setq custom-file (locate-user-emacs-file "custom-vars.el"))
(load custom-file 'noerror 'nomessage)
(setq use-dialog-box nil)
(global-auto-revert-mode 1)
(setq-default tab-width 4)
(setq-default c-basic-offset 4)
(setq c-default-style "bsd")

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(setq treemacs-position 'right)
(add-hook 'treemacs-mode-hook (lambda () (display-line-numbers-mode -1)))

(use-package smalltalk-mode
  :ensure t
  :mode ("\\.st\\'" . smalltalk-mode)
  :config
  (add-hook 'smalltalk-mode-hook
            (lambda ()
              (setq-local tab-width 4)
              (setq-local smalltalk-indent-amount 4))))

(use-package haskell-mode
  :ensure t
  :hook (haskell-mode . turn-on-haskell-indentation))

(with-eval-after-load 'treemacs
  (defun my/treemacs-ignore-haskell-artifacts (filename absolute-path)
    (or (string-suffix-p ".hi" filename)
        (string-suffix-p ".o" filename)))

(add-to-list 'treemacs-ignored-file-predicates #'my/treemacs-ignore-haskell-artifacts))
