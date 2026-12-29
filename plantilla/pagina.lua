-- Prepara los datos que usa pagina.html y arma las secciones de cada página.

local texto = pandoc.utils.stringify

-- Página del menú que se marca como activa. Una subpágina (el seminario)
-- indica la suya en `seccion`.
local function marcar_menu(meta)
  if not meta.sitio then return end
  local actual = pandoc.path.filename(quarto.doc.input_file):gsub("%.qmd$", ".html")
  local seccion = meta.seccion and texto(meta.seccion):gsub("%.qmd$", ".html")
  for _, item in ipairs(meta.sitio.menu) do
    local pagina = texto(item.pagina)
    if pagina == actual then
      item.actual = pandoc.MetaString("page")
    elseif pagina == seccion then
      item.actual = pandoc.MetaString("true")
    end
  end
end

-- Direcciones completas de la página y de sus versiones en cada idioma, para los
-- buscadores. La portada es la opción por defecto de Inicio y Home.
local function agregar_direcciones(meta)
  local base = texto(meta["url-sitio"]) .. "/"
  local archivo = pandoc.path.filename(quarto.doc.input_file):gsub("%.qmd$", ".html")
  local lista = {}
  local function agregar(lang, ruta)
    lista[#lista + 1] = { lang = lang, url = base .. ruta }
  end
  if meta.portada then
    meta.direccion = base
    agregar("es", "es/index.html")
    agregar("en", "en/index.html")
  else
    local ruta = texto(meta.lang) .. "/" .. archivo
    meta.direccion = base .. ruta
    agregar(texto(meta.lang), ruta)
    agregar(texto(meta.sitio.otro.lang), (texto(meta.equivalente):gsub("^%.%./", "")))
  end
  if meta.portada or meta.inicio then agregar("x-default", "") end
  meta.alternativas = lista
end

-- Cada h2 queda con su contenido en una sección: título a la izquierda y
-- contenido a la derecha. Lo que va antes del primer h2 es la apertura. Si el h2
-- indica una `foto` (de recursos/equipo) y su `alt`, va debajo del título.
-- Sin `alt` queda como imagen decorativa (la silueta de quien no tiene foto).
local function armar_secciones(bloques)
  local salida, contenido = pandoc.Blocks({}), pandoc.Blocks({})
  local titulo
  local function cerrar()
    if titulo then
      local clases = pandoc.List({ "seccion" })
      clases:extend(titulo.classes)
      titulo.classes = {}
      local foto, alt = titulo.attributes.foto, titulo.attributes.alt
      titulo.attributes.foto, titulo.attributes.alt = nil, nil
      local partes = pandoc.Blocks({ titulo })
      if foto then
        clases:insert("con-foto")
        partes:insert(pandoc.Plain({ pandoc.Image({}, "../recursos/equipo/" .. foto, "",
          { class = "retrato", alt = alt or "", width = "440", height = "440" }) }))
      end
      partes:insert(pandoc.Div(contenido, { class = "contenido" }))
      salida:insert(pandoc.Div(
        partes,
        pandoc.Attr("", clases)))
    elseif #contenido > 0 then
      salida:insert(pandoc.Div(contenido, { class = "apertura" }))
    end
    contenido = pandoc.Blocks({})
  end
  for _, bloque in ipairs(bloques) do
    if bloque.t == "Header" and bloque.level == 2 then
      cerrar()
      titulo = bloque
    else
      contenido:insert(bloque)
    end
  end
  cerrar()
  return salida
end

-- La primera columna de cada tabla son encabezados de fila.
local function encabezar_filas(tabla)
  local cuerpos = tabla.bodies
  for _, cuerpo in ipairs(cuerpos) do
    cuerpo.row_head_columns = 1
    for _, fila in ipairs(cuerpo.body) do
      local celdas = fila.cells
      celdas[1].attr = pandoc.Attr("", {}, { scope = "row" })
      fila.cells = celdas
    end
  end
  tabla.bodies = cuerpos
  return tabla
end

-- Resumen de la hoja de estilos. Va en su dirección para que, cuando cambia, los
-- navegadores no usen la copia anterior que tengan guardada.
local function version_estilos()
  local ruta = pandoc.path.join({ quarto.project.directory, "estilos", "sitio.css" })
  local archivo = assert(io.open(ruta, "rb"))
  local contenido = archivo:read("a")
  archivo:close()
  return pandoc.utils.sha1(contenido):sub(1, 8)
end

function Pandoc(doc)
  doc.meta["version-estilos"] = version_estilos()
  marcar_menu(doc.meta)
  if doc.meta.equivalente then
    doc.meta.equivalente = pandoc.MetaString(
      (texto(doc.meta.equivalente):gsub("%.qmd$", ".html")))
  end
  agregar_direcciones(doc.meta)
  if doc.meta.portada then
    -- Quarto mueve el h1 si no está en un encabezado con esta clase.
    doc.blocks = doc.blocks:walk({
      Header = function(h)
        if h.level == 1 then
          return pandoc.RawBlock("html", 
            '<header class="quarto-title-block"><h1 class="title">'
              .. texto(h.content) .. "</h1></header>")
        end
      end
    })
  else
    doc.blocks = armar_secciones(doc.blocks:walk({ Table = encabezar_filas }))
  end
  return doc
end
