# meniques-emacs

Configuración de Emacs orientada a programar: **use-package** para los paquetes, **eglot** como cliente LSP, **corfu** para autocompletado, **apheleia** para formatear al guardar, **evil** para atajos de Vim y un tema claro de la familia *almost-mono*.

## Estructura

```
init.el              Configuración principal.
elisp/               Código auxiliar (selector de temas almost-mono).
themes/              Temas (aalto, acme, almost-mono, anti-zenburn…).
.gitignore           Excluye paquetes instalados, cachés y ficheros de respaldo.
```

## Requisitos

- Emacs **29 o superior** (trae `use-package` y tree-sitter).
- Servidores de lenguaje en el `PATH`. `init.el` espera encontrarlos en `~/.local/share/nvim/mason/bin`, donde los instala Mason de Neovim. Si no usas Neovim con Mason, cambia esa ruta.

## Instalación

Copia la configuración a `~/.emacs.d/`, porque `init.el` carga los temas y `elisp/` desde ahí:

```bash
git clone https://github.com/fersanzenrique-cell/meniques-emacs.git ~/meniques-emacs
cp ~/meniques-emacs/init.el ~/.emacs.d/
cp -r ~/meniques-emacs/elisp ~/meniques-emacs/themes ~/.emacs.d/
```

Al arrancar por primera vez, Emacs descarga los paquetes. Reinicia después de la instalación.

## Qué configura

- **Aspecto:** sin pantalla de inicio, sin menús ni barras de herramientas, números de línea, resaltado de la línea actual y ventana maximizada al arrancar.
- **Tipografía:** DejaVu Sans Mono 14 (Courier New no existe en Linux).
- **Tema:** `almost-mono-white`, claro, con fondo blanco.
- **Edición:** cierre automático de paréntesis y comillas, atajos de Vim con evil.
- **Lenguajes:** Kotlin con `kotlin-mode`. Los que trae Emacs 29 usan sus modos tree-sitter.

## Ficheros que no se suben

El `.gitignore` excluye `elpa/` (paquetes instalados), `eln-cache/` (caché de compilación nativa), gramáticas de tree-sitter, el historial de eshell y los ficheros de autoguardado. Todo eso se regenera en cada máquina.
