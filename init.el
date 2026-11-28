;; -*- lexical-binding: t; -*-
;; ============================================================
;; init.el — Emacs config
;; ============================================================
;; El objetivo: convertir Emacs en un editor+IDE tan potente como Neovim.
;; Los tres "grandes" son:
;;   - use-package : gestor de paquetes (viene con Emacs 29).
;;   - eglot      : el LSP — el "cerebro" por lenguaje (igual que nvim).
;;   - corfu      : popup de autocompletado.
;;   - apheleia   : formateo al guardar (igual que conform en nvim).
;;
;; Los servidores de lenguaje (jdtls, clangd, kotlin, omnisharp, vtsls,
;; json/css/html, bash, lua) los instaló Mason y están en PATH
;; (~/.local/share/nvim/mason/bin) — Emacs los usa vía eglot.

;; ---------- Gestor de paquetes ----------
(require 'package)
(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/"))
      package-archive-priorities '(("gnu" . 10) ("melpa" . 5)))
(package-initialize)

;; ---------- Aspecto básico ----------
(setq inhibit-splash-screen t)      ; quitar pantalla de inicio
(menu-bar-mode -1)                  ; ocultar menús (usa teclas / M-x)
(tool-bar-mode -1)                  ; ocultar barra de herramientas
(scroll-bar-mode -1)                ; ocultar barra de scroll
(global-display-line-numbers-mode)  ; números de línea
(global-hl-line-mode 1)             ; resaltar la línea actual
(electric-pair-mode 1)              ; cerrar paréntesis/comillas solo

;; ---- fuente ----
;; "Courier New" no existe en Linux; DejaVu Sans Mono sí (verificado).
(when (display-graphic-p)
  (set-face-attribute 'default nil :font "DejaVu Sans Mono-14")
  (set-face-attribute 'fixed-pitch  nil :font "DejaVu Sans Mono-14")
  (set-face-attribute 'variable-pitch nil :font "DejaVu Sans-14"))

;; ---- ventana maximizada al arrancar ----
(add-hook 'window-setup-hook 'toggle-frame-maximized t)

;; ---------- Tema (CLARO) ----------
(setq custom-theme-load-path (cons "~/.emacs.d/themes" custom-theme-load-path))
(add-to-list 'load-path "~/.emacs.d/elisp")
(load-theme 'almost-mono-white t)   ; fondo blanco #ffffff (tema claro)

;; ---------- Evil (vim bindings, ya instalado) ----------
(use-package evil
  :ensure t
  :init (setq evil-want-keybinding nil)
  :config (evil-mode 1))

;; ---------- Modos para Kotlin (no viene en Emacs 29) ----------
(use-package kotlin-mode :ensure t)

;; ---------- Asignaciones de extensión -> major-mode ----------
;; Forzamos los modos tree-sitter (mejor resaltado) para los lenguajes
;; que Emacs 29 ya trae, y Kotlin vía el paquete de arriba.
(add-to-list 'auto-mode-alist '("\\.kt\\'"   . kotlin-mode))
(add-to-list 'auto-mode-alist '("\\.kts\\'"  . kotlin-mode))
(add-to-list 'auto-mode-alist '("\\.ts\\'"   . typescript-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'"  . tsx-ts-mode))
(add-to-list 'auto-mode-alist '("\\.jsx\\'"  . tsx-ts-mode))
(add-to-list 'auto-mode-alist '("\\.mjs\\'"  . js-mode))
(add-to-list 'auto-mode-alist '("\\.cjs\\'"  . js-mode))
(add-to-list 'auto-mode-alist '("\\.cs\\'"   . csharp-ts-mode))
(add-to-list 'auto-mode-alist '("\\.json\\'" . json-ts-mode))
(add-to-list 'auto-mode-alist '("\\.html?\\'" . html-mode))
(add-to-list 'auto-mode-alist '("\\.css\\'"  . css-ts-mode))

;; ---------- Estilo de indentación C ----------
(setq c-default-style "linux"
      c-basic-offset 4)

;; ============================================================
;; LSP — eglot (integrado en Emacs 29)
;; ============================================================
;; eglot arranca el servidor adecuado según el major-mode. Aquí mapeamos
;; cada modo con el mismo servidor que ya instaló Mason para nvim.
(use-package eglot
  :defer t
  :hook
  ((java-mode           . eglot-ensure)
   (c-mode              . eglot-ensure)
   (c++-mode            . eglot-ensure)
   (kotlin-mode         . eglot-ensure)
   (csharp-mode         . eglot-ensure)
   (csharp-ts-mode      . eglot-ensure)
   (typescript-mode     . eglot-ensure)
   (typescript-ts-mode  . eglot-ensure)
   (tsx-mode            . eglot-ensure)
   (tsx-ts-mode         . eglot-ensure)
   (js-mode             . eglot-ensure)
   (json-mode           . eglot-ensure)
   (json-ts-mode        . eglot-ensure)
   (html-mode           . eglot-ensure)
   (html-ts-mode        . eglot-ensure)
   (css-mode            . eglot-ensure)
   (css-ts-mode         . eglot-ensure)
   (sh-mode             . eglot-ensure)
   (bash-ts-mode        . eglot-ensure)
   (lua-mode            . eglot-ensure))
  :config
  ;; mapeo modo -> servidor (los binarios están ya en PATH)
  (setq eglot-server-programs
        '((java-mode       . ("jdtls"))
          (c-mode c++-mode . ("clangd"))
          (kotlin-mode     . ("kotlin-language-server"))
          (csharp-mode csharp-ts-mode . ("omnisharp"))
          (typescript-mode typescript-ts-mode tsx-mode tsx-ts-mode js-mode . ("vtsls"))
          (json-mode json-ts-mode . ("vscode-json-language-server"))
          (html-mode html-ts-mode . ("vscode-html-language-server"))
          (css-mode css-ts-mode . ("vscode-css-language-server"))
          (sh-mode bash-ts-mode . ("bash-language-server"))
          (lua-mode         . ("lua-language-server"))))
  ;; atajos parecidos a los de nvim (cuidado: ninguna tecla puede ser
  ;; prefijo de otra, por eso "rename" usa un prefijo distinto de "refs")
  (define-key eglot-mode-map (kbd "K")                'eldoc-doc-buffer)
  (define-key eglot-mode-map (kbd "C-c g d")          'xref-find-definitions)
  (define-key eglot-mode-map (kbd "C-c g r")          'xref-find-references)
  (define-key eglot-mode-map (kbd "C-c g a")          'eglot-code-actions)
  (define-key eglot-mode-map (kbd "C-c g e")          'eglot-rename)
  (define-key eglot-mode-map (kbd "C-c g h")          'eldoc))

;; ---------- Autocompletado: corfu ----------
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)                          ; autocompletar conforme escribes
  (corfu-auto-delay 0.15)
  (corfu-cycle t)
  :init (global-corfu-mode))

;; (orderless) filtrado smart de candidatos, opcional pero cómodo
(use-package orderless
  :ensure t
  :config (setq completion-styles '(orderless basic)))

;; ============================================================
;; Formateo al guardar — apheleia (igual que conform en nvim)
;; ============================================================
(use-package apheleia
  :ensure t
  :config
  ;; Qué formateador usar por major-mode. Los binarios ya están en PATH
  ;; (Mason): prettier, google-java-format, clang-format, ktlint, etc.
  (setf (alist-get 'c-mode           apheleia-mode-alist) 'clang-format)
  (setf (alist-get 'c++-mode         apheleia-mode-alist) 'clang-format)
  (setf (alist-get 'java-mode        apheleia-mode-alist) 'google-java-format)
  (setf (alist-get 'kotlin-mode      apheleia-mode-alist) 'ktlint)
  (setf (alist-get 'csharp-mode      apheleia-mode-alist) 'csharpier)
  (setf (alist-get 'csharp-ts-mode   apheleia-mode-alist) 'csharpier)
  (setf (alist-get 'typescript-mode  apheleia-mode-alist) 'prettier)
  (setf (alist-get 'typescript-ts-mode apheleia-mode-alist) 'prettier)
  (setf (alist-get 'tsx-mode         apheleia-mode-alist) 'prettier)
  (setf (alist-get 'tsx-ts-mode      apheleia-mode-alist) 'prettier)
  (setf (alist-get 'js-mode          apheleia-mode-alist) 'prettier)
  (setf (alist-get 'json-mode        apheleia-mode-alist) 'prettier)
  (setf (alist-get 'json-ts-mode     apheleia-mode-alist) 'prettier)
  (setf (alist-get 'html-mode        apheleia-mode-alist) 'prettier)
  (setf (alist-get 'html-ts-mode     apheleia-mode-alist) 'prettier)
  (setf (alist-get 'css-mode         apheleia-mode-alist) 'prettier)
  (setf (alist-get 'css-ts-mode      apheleia-mode-alist) 'prettier)
  (setf (alist-get 'sh-mode          apheleia-mode-alist) 'shfmt)
  (setf (alist-get 'lua-mode         apheleia-mode-alist) 'stylua)
  ;; activar formateo al guardar
  (add-hook 'after-save-hook 'apheleia-format-buffer))

;; ---------- Cierre / limpieza ----------
;; Regenerado automáticamente por Custom; no editar a mano.
(custom-set-variables
 '(package-selected-packages '(evil corfu orderless apheleia pdf-tools mines)))
(custom-set-faces)
