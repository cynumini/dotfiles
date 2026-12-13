;;; -*- lexical-binding: t -*-
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(use-package multiple-cursors
  :ensure t
  :bind
  (:map multiple-cursors-mode
        ("C->" . 'mc/mark-next-like-this)
        ("C-<" . 'mc/mark-previous-like-this)
        ("C-c C-<" . 'mc/mark-all-like-this)))
(use-package zig-mode :ensure t)
(use-package d-mode :ensure t)
(use-package lua-mode :ensure t)
(use-package doom-themes :ensure t)
(use-package magit :ensure t)
(use-package company :ensure t)
(use-package eglot :ensure t)
(use-package glsl-mode :ensure t)
(use-package json-mode :ensure t)
(use-package meson-mode :ensure t)
(use-package markdown-mode :ensure t)
(use-package cmake-mode :ensure t)
(use-package imenu-list :ensure t)
(use-package yasnippet :ensure t)
(use-package hlsl-mode
  :ensure t
  :vc (:url "https://github.com/jcaw/hlsl-mode.git"
       :rev :newest)
  :mode ("\\.hlsl\\'" . hlsl-mode))
(use-package fic-mode
  :ensure t
  :hook (prog-mode . fic-mode))
(use-package odin-mode
  :ensure t
  :vc (:url "https://github.com/mattt-b/odin-mode.git"
       :rev :newest)
  :mode ("\\.odin\\'" . odin-mode))
;; (use-package simpc-mode
;;   :ensure t
;;   :bind
;;   (:map simpc-mode-map
;;         ("<f5>" . (lambda ()
;;                     (interactive)
;;                     (when-let* ((dir (locate-dominating-file default-directory "b")))
;;                       (let ((default-directory dir)) (compile "./b"))))))
;;   :vc (:url "https://github.com/rexim/simpc-mode.git"
;;        :rev :newest)
;;   :mode ("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

(global-set-key (kbd "C-c m") #'imenu-list-smart-toggle)

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               `(python-mode . ,(eglot-alternatives
                                 '(("basedpyright-langserver" "--stdio")
                                   ("ruff" "server")))))
  ;; (add-to-list 'eglot-server-programs
  ;;              `(simpc-mode . ,(eglot-alternatives
  ;;                                '(("clangd")))))
  (add-to-list 'eglot-server-programs
               `(lua-mode . ,(eglot-alternatives
                                 '(("lua-language-server"))))))

(keymap-global-set "C-c d"
                   (lambda ()
                     (interactive)
                     (insert (format-time-string "%Y-%m-%d"))))

(keymap-global-set "C-c g"
                   (lambda ()
                     (interactive)
                     (dired "~/documents/docs/")))

(keymap-global-set "C-c c" 'comment-or-uncomment-region)

(add-hook 'flymake-mode-hook
          (lambda ()
            (define-key flymake-mode-map (kbd "M-p") 'flymake-goto-prev-error)
            (define-key flymake-mode-map (kbd "M-n") 'flymake-goto-next-error)))

(add-hook 'eglot-managed-mode-hook
          (lambda ()
            (define-key eglot-mode-map (kbd "C-c a") 'eglot-code-actions)
            (define-key eglot-mode-map (kbd "C-c r") 'eglot-rename)
            (define-key eglot-mode-map (kbd "C-c f") 'eglot-format-buffer)
            (define-key eglot-mode-map (kbd "C-c i") 'eglot-inlay-hints-mode)
            (define-key eglot-mode-map (kbd "C-c e") 'eglot)
            (define-key eglot-mode-map (kbd "C-c k") 'eldoc)))

(add-to-list 'auto-mode-alist '("\\.\\(cpp\\|hpp\\)\\'" . c++-ts-mode))
(add-to-list 'auto-mode-alist '("\\.\\(c\\|h\\)\\'" . c-ts-mode))

(defun b-build ()
  (interactive)
  (when-let* ((dir (locate-dominating-file default-directory "CMakeLists.txt")))
    (let ((default-directory dir))
      (compile "cmake --build build"))))

(defun b-check ()
  (interactive)
  (when-let* ((dir (locate-dominating-file default-directory "CMakeLists.txt")))
    (let ((default-directory dir))
      (compile "clang-tidy -p build --config-file .clang-tidy src/*.cpp "))))

(with-eval-after-load 'c++-ts-mode
  (keymap-set c++-ts-mode-map "<f5>" 'b-build))

(with-eval-after-load 'c++-ts-mode
  (keymap-set c++-ts-mode-map "<f6>" 'b-check))

(with-eval-after-load 'hlsl-mode
  (keymap-set hlsl-mode-map "<f5>" 'b-build))

(eglot--code-action eglot-code-action-fixall "source.fixAll")

(add-hook 'zig-mode-hook
          (lambda ()
            (add-hook 'before-save-hook
                      (lambda ()
                        (call-interactively 'eglot-format)
                        (call-interactively 'eglot-code-action-organize-imports)
                        (call-interactively 'eglot-code-action-fixall))
                      nil t)))

(add-hook 'compilation-filter-hook 'ansi-color-compilation-filter)

(set-fontset-font "fontset-default" 'han "Noto Sans CJK JP")
(set-fontset-font "fontset-default" 'kana "Noto Sans CJK JP")
(set-fontset-font "fontset-default" 'cjk-misc "Noto Sans CJK JP")

(add-hook 'odin-mode-hook #'eglot-ensure)

(global-unset-key (kbd "<left>"))
(global-unset-key (kbd "<right>"))
(global-unset-key (kbd "<up>"))
(global-unset-key (kbd "<down>"))
(global-unset-key (kbd "C-<left>"))
(global-unset-key (kbd "C-<right>"))
(global-unset-key (kbd "C-<up>"))
(global-unset-key (kbd "C-<down>"))
(global-unset-key (kbd "M-<left>"))
(global-unset-key (kbd "M-<right>"))
(global-unset-key (kbd "M-<up>"))
(global-unset-key (kbd "M-<down>"))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(backup-directory-alist '(("." . "~/.local/state/emacs")))
 '(c-basic-offset 4)
 '(c-hanging-semi&comma-criteria nil)
 '(c-ts-indent-offset 4)
 '(c-ts-mode-indent-offset 4)
 '(column-number-mode t)
 '(custom-enabled-themes '(doom-gruvbox))
 '(custom-safe-themes
   '("f1e8339b04aef8f145dd4782d03499d9d716fdc0361319411ac2efc603249326"
     default))
 '(default-frame-alist '((alpha-background . 90)))
 '(delete-selection-mode t)
 '(display-line-numbers-type 'relative)
 '(eglot-ignored-server-capabilities '(:inlayHintProvider))
 '(gdb-many-windows t)
 '(global-company-mode t)
 '(global-display-line-numbers-mode t)
 '(global-whitespace-mode t)
 '(ido-enable-flex-matching t)
 '(ido-everywhere t)
 '(ido-mode 'both nil (ido))
 '(indent-tabs-mode nil)
 '(ispell-dictionary "en_US")
 '(ispell-local-dictionary "en_US")
 '(lua-indent-level 4)
 '(lua-indent-nested-block-content-align t)
 '(menu-bar-mode nil)
 '(meson-indent-basic 4)
 '(org-agenda-files '("~/documents/docs/routine.org"))
 '(org-log-repeat nil)
 '(org-priority-default 69)
 '(org-priority-lowest 69)
 '(package-selected-packages
   '(d-mode hlsl-mode imenu-list multiple-cursors odin-mode simpc-mode
            yasnippet))
 '(package-vc-selected-packages
   '((hlsl-mode :url "https://github.com/jcaw/hlsl-mode.git")
     (simpc-mode :url "https://github.com/rexim/simpc-mode.git")
     (odin-mode :url "https://github.com/mattt-b/odin-mode.git")))
 '(scroll-bar-mode nil)
 '(tab-width 4)
 '(tool-bar-mode nil)
 '(trusted-content '("~/scripts/" "~/projects/"))
 '(vc-follow-symlinks t)
 '(whitespace-style
   '(face trailing tabs spaces newline missing-newline-at-eof empty
          space-after-tab space-before-tab space-mark tab-mark)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Iosevka" :height 127)))))
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
