;; quita la pantalla principal
(setq inhibit-splash-screen t)

;; tipo de font
(set-face-attribute 'default nil :font "Courier New-15")

;; maximizar pantalla
(add-hook 'window-setup-hook 'toggle-frame-maximized t)

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode)
;; arregla
(display-line-numbers-type 'relative)

;; "set gnu indenting style for c"
(setq c-default-style "linux"
      c-basic-offset 4)

;; "turn on electric pair mode"
(electric-pair-mode 1)

;; rutas para temas
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")

;; ruta para el elisp, (dependencias de temas etc)
(add-to-list 'load-path "~/.emacs.d/elisp")
;; tema que escogi
(load-theme 'almost-mono-gray t)
