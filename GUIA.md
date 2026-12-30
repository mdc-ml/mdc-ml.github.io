# Guía de actualización del sitio

Los comandos se ejecutan en la terminal, desde la carpeta del repositorio:

```bash
cd ~/software/mdc-ml.github.io
```

**Tres reglas:**

1. Cada push a `main` publica el sitio de inmediato.
2. Todo cambio de contenido va en español (`es/`) y en inglés (`en/`).
3. El repositorio es público, con todo su historial. Nada interno ni pendiente entra en un commit, aunque después se borre.

## 1. Pasos de todo cambio

1. Traer la última versión: `git pull`
2. Abrir la vista local: `quarto preview`. Se actualiza al guardar cada archivo, y se cierra con Ctrl+C.
3. Editar la página en ambos idiomas.
4. Revisar (sección 7).
5. Hacer el commit, nombrando los archivos, y el push:

   ```bash
   git status
   git add es/publicaciones.qmd en/publications.qmd
   git commit -m "Add new talk"
   git push
   ```

6. Esperar uno o dos minutos y mirar la página en https://mdc-ml.cl. El avance se ve en la pestaña [Actions](https://github.com/mdc-ml/mdc-ml.github.io/actions). Si aparece la versión anterior, recargar con Cmd+Shift+R o esperar 10 minutos.

En varias páginas, la línea `descripcion` del encabezado repite una fecha o una frase del texto. Es lo que muestran los buscadores y WhatsApp, por lo que se actualiza junto con el texto.

## 2. Seminario: inscripción y expositores

Páginas: `es/seminario-2027.qmd` y `en/seminar-2027.qmd`. Su nombre no se cambia, porque es la dirección del afiche.

**Inscripción.** El botón "Inscribirse" / "Register" está en dos páginas por idioma: Inicio (en `aviso`, dentro del encabezado, que es la franja amarilla) y Seminario (bajo el lugar). Si cambia el enlace, el costo o el plazo, actualizar todas, y probar el enlace en una ventana privada, para confirmar que el formulario abre sin una cuenta.

**Cuando cierre la inscripción** (12 de marzo de 2027, o antes si se llenan los cupos):

1. En `es/index.qmd` y `en/index.qmd`, borrar de `aviso` el botón y cambiar "Entrada gratuita, con inscripción previa." / "Free admission, with prior registration." por "Inscripciones cerradas." / "Registration is closed."
2. En las páginas del seminario, borrar el botón y reemplazar el párrafo de la inscripción por esa misma frase.

**Expositores.** Agregar cada uno cuando confirme:

1. En la tabla del programa, reemplazar "Primera charla invitada" por el título y el nombre, como en la fila de tu charla.
2. Cuando estén todos, borrar "Los expositores se anunciarán en esta página." / "The speakers will be announced on this page."
3. Si no son cuatro, corregir la tabla.

**Si cambia la fecha, la hora o el lugar,** está en tres páginas por idioma: Inicio, Actividades y Seminario, incluidas sus `descripcion`. Para encontrar todas las menciones:

```bash
grep -nE "17 de marzo|17 March|9:00|Auditori" es/*.qmd en/*.qmd
```

## 3. Seminario: después del 17 de marzo de 2027

| Página | Qué cambiar |
|---|---|
| `es/index.qmd`, `en/index.qmd` | La franja amarilla: `aviso`, en el encabezado, con las líneas que le siguen. Se borra completa o se reemplaza por otra actividad |
| `es/actividades.qmd`, `en/activities.qmd` | El título "Próxima actividad" / "Next activity" y la `descripcion` |
| `es/seminario-2027.qmd`, `en/seminar-2027.qmd` | Los textos en futuro y la `descripcion`. Quitar la inscripción. Agregar las presentaciones o fotos, con permiso de los expositores y de quienes aparecen |

La página del seminario no se borra: el afiche seguirá apuntando a ella.

## 4. Publicación o charla nueva

Páginas: `es/publicaciones.qmd` y `en/publications.qmd`.

**Charla.** Agregar una línea al principio de "Presentaciones" / "Talks" (van de la más nueva a la más antigua):

```markdown
- **5 de mayo de 2027.** [*Title of the talk*]{lang="en"}. Nombre del congreso, Universidad, Ciudad.
```

```markdown
- **5 May 2027.** *Title of the talk*. Name of the conference, University, City, Country.
```

En la página en español, los títulos en inglés van entre corchetes con `{lang="en"}`, para que los lectores de pantalla los pronuncien bien.

**Publicación.** Copiar la entrada del preprint, desde su título (`###`) hasta la licencia, y cambiar los datos, el resumen y el BibTeX. Si no es un preprint, va bajo un título propio (`## Artículos` / `## Articles`), antes de "Preprint".

**Cuando el artículo de la DCC-NN salga en una revista,** revisar además "Código y datos" / "Code and data", que promete el código para ese momento, y "Primer resultado" / "First result" en Inicio.

## 5. Integrante nuevo o foto

Páginas: `es/equipo.qmd` y `en/team.qmd`.

**Integrante.** Agregar la entrada antes de "Contacto" / "Contact":

```markdown
## Nombre Apellido {foto="sin-foto.svg"}
**Cargo**

Descripción breve.
```

**Foto.** Se publica solo con permiso de la persona. El original se guarda fuera del repositorio.

1. Duplicar el original y abrir la copia en Vista Previa. Recortarla en un cuadrado (al seleccionar con Mayúsculas presionada, la selección queda cuadrada), con los ojos centrados y a una altura similar a la de las otras fotos. Guardarla.
2. Ajustarla a 440 x 440 px. El paso por BMP elimina los metadatos, como la ubicación:

   ```bash
   sips -s format bmp -z 440 440 ~/Desktop/recorte.jpg --out /tmp/foto.bmp
   sips -s format jpeg -s formatOptions 80 /tmp/foto.bmp --out recursos/equipo/nombre.jpg
   ```

3. En el título de su entrada, reemplazar `{foto="sin-foto.svg"}` por:
   - español: `{foto="nombre.jpg" alt="Foto de Nombre Apellido"}`
   - inglés: `{foto="nombre.jpg" alt="Photo of Nombre Apellido"}`

4. Agregar la foto al commit: `git add recursos/equipo/nombre.jpg`

Al reemplazar una foto publicada, usar otro nombre de archivo, para que los navegadores no muestren la anterior.

## 6. Página nueva

1. Crear los dos archivos, con el nombre en el idioma de cada uno y sin tildes, espacios ni eñes. Por ejemplo, `es/datos.qmd`:

   ```markdown
   ---
   title: "Datos"
   equivalente: ../en/data.qmd
   descripcion: "Una frase que resume la página."
   ---

   ## Primera sección

   Texto.
   ```

   Y `en/data.qmd`, con `equivalente: ../es/datos.qmd`. De ahí sale el enlace entre idiomas.
2. Enlazarla desde otra página: `[Ver los datos](datos.qmd){.enlace}`.
3. Ubicarla en el menú, de una de estas dos formas:
   - **Como subpágina** (la más simple). Agregar al encabezado `seccion: actividades.qmd` (`activities.qmd` en inglés), para que esa entrada quede marcada.
   - **Como entrada propia.** Agregar una línea en `es/_metadata.yml` y otra en `en/_metadata.yml`, con el nombre terminado en `.html`. Una sexta entrada no cabe en ventanas medianas y corta las palabras del menú en español. Para evitarlo, subir el `980px` de `estilos/sitio.css`, que es el ancho bajo el cual aparece el menú de celular. Con una entrada corta, como "Datos", basta con `1040px`.

Una vez publicada, no cambiarle el nombre, porque se rompen los enlaces de otros sitios.

## 7. Revisar antes del push

1. Generar el sitio completo y buscar marcas de pendiente:

   ```bash
   quarto render
   bash .github/scripts/revisar-pendientes.sh
   ```

   No debe haber errores ni avisos `WARN`, y al final debe decir "Sin marcas de pendiente." GitHub repite este control, pero **después** del push: impide publicar la página, no que la marca se vea en el repositorio.
2. Mirar en la vista local las páginas cambiadas, en ambos idiomas y también con ancho de celular (en Chrome, Cmd+Option+I y luego Cmd+Shift+M). Probar los enlaces nuevos.
3. Leer los cambios línea por línea con `git diff`. Los archivos nuevos no aparecen ahí, sino en `git status`.

## 8. Deshacer

| Situación | Qué hacer |
|---|---|
| Cambio sin commit | `git restore --staged --worktree es/equipo.qmd` (se pierde lo editado en ese archivo) |
| Commit sin push | `git reset --soft HEAD~1` (deshace el commit y conserva los cambios) |
| Último commit, ya publicado | `git revert --no-edit HEAD` y `git push` |
| Commit anterior, ya publicado | `git log --oneline` para ver su código, `git revert --no-edit CODIGO` y `git push` |

`git revert` publica un commit nuevo que anula el otro, y el sitio se corrige en uno o dos minutos. No usar `git push --force`.

Si `git revert` avisa de un conflicto (`CONFLICT`), es porque un cambio posterior tocó las mismas líneas. En ese caso, cancelar con `git revert --abort` y corregir la página a mano, con un commit normal.

**Si se publicó algo que no debía ser público,** `git revert` lo saca del sitio, pero no del historial:

1. Si es una clave o un enlace privado, anularlo de inmediato donde se creó.
2. Hacer el `git revert` y el push.
3. Si no puede quedar en el historial, hacer privado el repositorio (Settings > General > Danger Zone). Según el plan de GitHub, eso puede bajar el sitio completo. Después hay que limpiar el historial, lo que conviene hacer con ayuda. Lo que alguien haya copiado antes no se puede recuperar.

**Si la publicación falla,** la pestaña Actions muestra el error y el sitio sigue en línea con la versión anterior.
