+++
title = "Reproductor multimedia"
description = "El Reproductor multimedia de MerlOS: te dice si la película llega a tu pantalla tal como se hizo y, si no, por qué. Hecho sobre mpv."
slug = "media-player"
weight = 4
[extra]
id = "mediaplayer"
repo = "merlon-mpv"
headline = "El cine, tal como se hizo"
short = "Te dice si la película llega a tu pantalla tal como es y, si no, por qué y cómo arreglarlo. Hecho sobre mpv."
more = "Conoce el Reproductor multimedia"
lead = "Cualquier reproductor te enseña la película. Este además te dice si la estás viendo como se hizo y, si no, por qué y qué puedes hacer. Hecho sobre mpv."
note = "Aún no viene en la imagen de MerlOS: se instala aparte."
shot = "player-fidelity"
frame = "window"
alt = "Una película con el panel Fidelidad abierto, que explica qué la cambia"
credit = "Las imágenes y los subtítulos son de Sintel y Big Buck Bunny, © Blender Foundation, con licencia CC BY 3.0."

[[extra.blocks]]
id = "fidelity"
kind = "flow"
nav = "Fidelidad"
title = "El camino de una película hasta tus ojos"
text = "En cada paso la imagen puede cambiar. El panel Fidelidad los repasa todos y te dice en cuál, y por qué."
items = [
  ["folder", "Archivo", "Su tamaño, su color y sus fotogramas por segundo."],
  ["flash", "Decodificación", "En la tarjeta gráfica o en el procesador, y si se pierde algún fotograma."],
  ["sparkle", "Procesado", "Si se escala, o si se adapta su brillo."],
  ["window", "Escritorio", "Si la luz nocturna o el perfil de color la tocan."],
  ["desktop", "Pantalla", "Su HDR, y si su ritmo encaja con el de la película."],
]

[[extra.blocks]]
id = "verdict"
kind = "features"
look = "cards"
title = "Y el veredicto, en una palabra"
items = [
  ["checkmark", "Fiel", "Nada cambia la imagen más de lo que tu pantalla obliga."],
  ["options", "Adaptado", "Hay una conversión, como una película HDR en una pantalla sin HDR."],
  ["alert", "Degradado", "Se está perdiendo calidad sin necesidad. Si tiene arreglo, ahí está el botón."],
]
notes = ["El reproductor responde de la señal que entrega, no de lo que haga con ella el panel de tu pantalla. Para eso hace falta un colorímetro."]

[[extra.blocks]]
id = "use"
kind = "rows"
nav = "Usarlo"
frame = "window"
title = "Rápido, y sin estorbar"
items = [
  ["player-palette", "Todo a una tecla", "Pulsa Ctrl + K y escribe lo que quieres hacer. Encuentra cualquier acción y te enseña su atajo."],
  ["player-subtitles", "Subtítulos a tu gusto", "Los que se llaman igual se cargan solos. Elige su tamaño y su altura, corrige el retraso o pon dos a la vez."],
  ["player-figures", "Los datos, sobre la película", "Ctrl + J dice qué se está decodificando, con qué y a qué ritmo. Para curiosos y desconfiados."],
  ["player-home", "Sigue donde lo dejaste", "Lo que estabas viendo y los vídeos de tus carpetas, con su imagen y listos para continuar."],
]

[[extra.blocks]]
id = "features"
kind = "features"
look = "grid"
nav = "Qué trae"
title = "Qué trae"
items = [
  ["video", "HDR sin tocar", "En una pantalla HDR la película sale tal cual. En las demás se adapta escena a escena."],
  ["timer", "Cada fotograma, a su hora", "Y si alguno llega tarde, lo cuenta y te lo dice."],
  ["play", "Mira antes de saltar", "Una imagen de cada momento al pasar por la barra."],
  ["speaker_2", "El sonido, a tu receptor", "Dolby y DTS pueden salir sin tocar. Está escrito, pero aún sin probar con un receptor de verdad."],
  ["folder_people", "Tus carpetas de red", "Abre películas de una carpeta compartida de Windows o por SSH."],
  ["code", "Todo mpv, si lo quieres", "Cualquiera de sus opciones cabe en el archivo de ajustes, también los sombreadores."],
]

[[extra.blocks]]
id = "speed"
kind = "table"
nav = "Comparado"
title = "Tu película, en un segundo"
text = "Esto tarda cada reproductor desde que lo abres hasta que la película se mueve, y lo que gasta mientras la ves. VLC arranca antes; en 4K, Merlon es el que menos memoria usa."
head = ["Reproductor", "Se mueve en", "Memoria", "Procesador"]
notes = [
  "Medido el 25 de diciembre de 2026 en un solo equipo: Ryzen 9 5900X, RTX 2080 Ti y Fedora 45, con los paquetes de Fedora. Es la mediana de cinco vueltas. El procesador, en % de un núcleo. Con otra gráfica el orden puede cambiar: falta probar con AMD e Intel.",
  "¹ Con el FFmpeg completo de RPM Fusion; con el que carga su paquete no abre estas películas.",
  "² Con la tarjeta gráfica activada (--hwdec=auto), que no viene de serie.",
]
link = "Cómo se ha medido, con todas las cifras"
url = "https://github.com/merl-os/merlon-mpv/blob/main/docs/comparison.md"
[[extra.blocks.tables]]
name = "Película 4K HDR"
rows = [
    ["VLC 3.0.24", "0,65 s", "1189 MiB", "77 %"],
    ["Merlon 0.1.0", "1,05 s", "326 MiB", "5,5 %"],
    ["Dragon 26.12", "1,32 s", "690 MiB", "14,5 %"],
    ["Haruna 1.9 ¹", "1,58 s", "562 MiB", "5 %"],
    ["mpv 0.41 ²", "1,61 s", "337 MiB", "3 %"],
    ["Showtime 50.1", "1,85 s", "657 MiB", "84 %"],
    ["mpv 0.41", "1,94 s", "1198 MiB", "59 %"],
    ["Celluloid 0.30", "2,05 s", "1596 MiB", "100 %"],
]
[[extra.blocks.tables]]
name = "Película 1080p"
rows = [
    ["VLC 3.0.24", "0,99 s", "389 MiB", "31 %"],
    ["Merlon 0.1.0", "1,02 s", "285 MiB", "4 %"],
    ["Dragon 26.12", "1,29 s", "471 MiB", "4 %"],
    ["Haruna 1.9 ¹", "1,53 s", "463 MiB", "4 %"],
    ["mpv 0.41 ²", "1,53 s", "277 MiB", "2 %"],
    ["mpv 0.41", "1,61 s", "405 MiB", "10 %"],
    ["Celluloid 0.30", "1,64 s", "611 MiB", "27 %"],
    ["Showtime 50.1", "1,72 s", "423 MiB", "29 %"],
]

[[extra.blocks]]
id = "keys"
kind = "keys"
nav = "Atajos"
title = "Las teclas de MPC-HC"
text = "Las de siempre, y todas se pueden cambiar. Estas son las que más usarás."
[[extra.blocks.groups]]
name = "Moverse"
items = [["Espacio", "Reproducir o pausar"], ["→", "Avanzar; con Mayús, un poco, y con Ctrl + Mayús, mucho"], ["Ctrl+→", "Fotograma siguiente"], ["Ctrl+G", "Ir a un momento"], ["[", "Principio del trozo que se repite; ] marca el final"]]
[[extra.blocks.groups]]
name = "Ver y oír"
items = [["F", "Pantalla completa"], ["S", "Subtítulo siguiente"], ["F1", "Adelantar los subtítulos; F2, retrasarlos"], ["A", "Pista de audio siguiente"], ["F5", "Guardar una imagen de la película"]]
[[extra.blocks.groups]]
name = "Paneles"
items = [["Ctrl+K", "Buscar cualquier acción"], ["Ctrl+4", "Fidelidad"], ["Ctrl+5", "Imagen"], ["Ctrl+6", "Subtítulos"], ["Ctrl+J", "Datos sobre la película"]]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "Solo se ha probado con una tarjeta de NVIDIA. Faltan AMD e Intel.",
  "No cambia solo el HDR ni la frecuencia de la pantalla: te lo dice, y abre la página donde se hace.",
  "No tiene menús de disco, ni busca subtítulos en Internet.",
  "Necesita Wayland y Plasma 6.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébalo"
title = "Pruébalo"
text = "Necesitas Podman. Se instala solo para tu cuenta, y trae lo que necesita para los formatos habituales:"
code = """
git clone https://github.com/merl-os/merlon-mpv.git && cd merlon-mpv
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # y uninstall, para quitarlo"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-mpv#install"
+++
