# mdc-ml.github.io

Sitio web del proyecto Fondecyt de Iniciación 11260160, *Developing Machine Learning Methods to Analyze Discrete-Continuous Choices*. / Website of the Fondecyt de Iniciación project 11260160.

## Estructura

| Ruta | Contenido |
|---|---|
| `index.qmd` | Portada, donde se elige el idioma |
| `es/`, `en/` | Páginas en español y en inglés. El menú y el pie de cada idioma están en su `_metadata.yml` |
| `estilos/` | Diseño: colores, tipografías y medidas |
| `plantilla/` | Estructura común de las páginas |
| `recursos/` | Imágenes, logos y tipografías |
| `_quarto.yml` | Configuración del sitio |
| `.github/` | Publicación en GitHub Pages |

Cada página indica en `equivalente` la misma página en el otro idioma. Si se agrega o se cambia el nombre de una, se debe actualizar la otra.

## Vista local

Requiere [Quarto](https://quarto.org) 1.11.10.

```bash
quarto preview
```

## Actualización

Los pasos para cada tipo de cambio están en [GUIA.md](GUIA.md).

## Licencias

- **Código** (configuración, plantilla, filtro, estilos y flujo de publicación): MIT, en `LICENSE`.
- **Textos y gráficos propios** (`barras.svg`, `franja.svg`, `icono.svg`, `icono-180.png` y `equipo/sin-foto.svg`): [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), en `LICENSE-CC-BY-4.0.txt`. Autor: José Ignacio Hernández.
- Las fotos, las tipografías y los logos no están incluidos en estas licencias (ver Créditos).

## Créditos

- Fotos del equipo (`recursos/equipo/`): publicadas con permiso de cada persona. No se pueden reutilizar.
- Foto `foto-supermercado.jpg`: J. Triepke, [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Produce_section_-_vegetables_(25785723674).jpg), [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/), recortada.
- Tipografías Source Sans 3 y Source Serif 4: Adobe, licencia SIL Open Font License 1.1 (textos en `recursos/tipografias/`).
- Los logos pertenecen a sus instituciones.
