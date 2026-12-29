+++
title = "Seguridad"
description = "Seguridad, el centro de protección de MerlOS: revisa el equipo, cifra los datos de tus aplicaciones, filtra la red y vigila las amenazas."
slug = "security"
weight = 7
[extra]
id = "security"
repo = "merlon-defender"
headline = "Sabes si estás protegido"
short = "Revisa el equipo entero, te explica cada punto con palabras normales y te dice cómo arreglarlo. Las bóvedas, la red y la vigilancia se manejan desde aquí."
more = "Conoce Seguridad"
lead = "Linux tiene protecciones excelentes, cada una con su programa y sus órdenes. Seguridad las junta en una ventana, te dice cuáles están activas y te explica lo que falta con palabras normales."
note = "En las imágenes, un equipo de ejemplo con todas las protecciones activadas."
shot = "security-home"
frame = "window"
alt = "La página de inicio de Seguridad: el equipo está protegido y todas las áreas están en verde"
facts = [["6", "escudos que revisan el equipo"], ["7", "reglas que vigilan en vivo"], ["256 bits", "en la clave de cada bóveda"], ["5", "distribuciones en las que funciona"]]

[[extra.blocks]]
id = "areas"
kind = "features"
look = "grid"
nav = "Qué revisa"
title = "Seis escudos, una respuesta"
text = "Cada uno revisa una parte del equipo. Si falta algo, ves qué es, por qué importa y el botón que lo arregla."
items = [
  ["globe_shield", "Red y DNS", "Que tus consultas van cifradas y no se le escapan a tu proveedor."],
  ["options", "Cortafuegos", "Lo que entra y lo que sale."],
  ["laptop", "Hardware y firmware", "El arranque seguro, el bloqueo del núcleo y los módulos firmados."],
  ["lock_closed", "Bóvedas", "Que los datos de tus aplicaciones están cifrados y se cierran solos."],
  ["window_shield", "Aislamiento", "Qué puede ver de tu equipo cada aplicación y cada navegador."],
  ["arrow_sync", "Sistema y actualizaciones", "SELinux, los ajustes del núcleo y las actualizaciones pendientes."],
]

[[extra.blocks]]
id = "network"
kind = "flow"
nav = "Red"
title = "Qué pasa cuando una aplicación se conecta"
text = "Tres filtros, uno detrás de otro. Cada uno para lo que el anterior no puede ver."
items = [
  ["window", "Una aplicación pide un sitio", "Tu navegador, un juego o algo que acabas de instalar."],
  ["globe_shield", "DNS con filtros", "¿Es publicidad, un rastreador o un sitio peligroso? Ni se carga."],
  ["options", "Cortafuegos de salida", "¿Dejas que esta aplicación se conecte ahí? Lo decides tú, y se acuerda."],
  ["person_key", "VPN", "Sale por un túnel cifrado, salvo que hayas dejado fuera esa aplicación."],
  ["globe_search", "Internet", "Y después puedes ver quién ha hablado con quién."],
]
notes = ["El asistente del primer arranque prepara el filtro y el cortafuegos, y la VPN si la pides. Llegará con la próxima imagen."]

[[extra.blocks]]
id = "control"
kind = "rows"
frame = "window"
items = [
  ["security-vpn", "Una VPN con excepciones", "Todo el equipo por el túnel, menos las aplicaciones y las direcciones que elijas: tu banco, un juego o la tele de casa."],
  ["security-firewall", "Tú decides quién sale", "Te pregunta cuando una aplicación se conecta a algo nuevo. Y aquí ves qué ha intentado cada una y qué hizo el cortafuegos, para crear una regla con un clic."],
  ["security-rules", "Reglas que se entienden", "Qué está permitido y qué bloqueado, aplicación por aplicación. Las buscas, las cambias o las apagas sin abrir otro programa."],
]

[[extra.blocks]]
id = "vaults"
kind = "rows"
nav = "Bóvedas"
frame = "window"
title = "Tus aplicaciones, bajo llave"
items = [
  ["security-vaults", "Una bóveda para cada una", "Firefox, Signal o el correo guardan sus datos cifrados. Ves qué bóvedas están abiertas y quién las usa."],
]

[[extra.blocks]]
id = "vault-steps"
kind = "flow"
items = [
  ["play", "Abres la aplicación", "Como siempre, desde Inicio."],
  ["person_key", "Das tu contraseña", "Una sola para todas las bóvedas. Cada una tiene su propia clave de 256 bits."],
  ["folder", "Se abre la bóveda", "La aplicación encuentra sus datos como siempre."],
  ["lock_closed", "Se cierra sola", "Unos segundos después de cerrar la aplicación."],
]

[[extra.blocks]]
id = "watch"
kind = "rows"
nav = "Protección en tiempo real"
frame = "window"
title = "Un vigilante que explica lo que ve"
items = [
  ["security-edr", "Siete cosas que no deberían pasar", "Un programa que lee los datos de otro, toca tus contraseñas, se ejecuta sin dejar rastro, cambia tu terminal, se cuela en el inicio, busca tus claves o esconde datos en sus consultas de DNS."],
]

[[extra.blocks]]
id = "layers"
kind = "features"
look = "cards"
title = "Tan a fondo como quieras"
text = "La primera capa está siempre. Las otras dos bajan hasta el núcleo, y las eliges tú."
items = [
  ["pulse", "1 · En vivo", "Vigila tu sesión sin permisos de administrador, y te avisa con lo que ha pasado y qué hacer."],
  ["document_search", "2 · auditd", "El propio núcleo apunta cada acceso a lo que importa. Sirve para saber qué pasó."],
  ["shield_lock", "3 · Tetragon", "Con eBPF, ve cada programa desde dentro del núcleo. Puede avisar o pararlo en el acto."],
]
notes = ["El asistente del primer arranque activa las tres, salvo que digas lo contrario. Tetragon empieza solo avisando. Llegará con la próxima imagen."]

[[extra.blocks]]
id = "more"
kind = "features"
look = "grid"
nav = "Y más"
title = "Lo pequeño también protege"
items = [
  ["window_shield", "Ábrelo aislado", "¿No te fías de un archivo? Botón derecho, y se abre sin red ni acceso a tus cosas."],
  ["pulse", "Quién habla con quién", "A qué sitios se conecta cada aplicación, y si lo hace por la VPN."],
  ["globe_shield", "Filtros a tu medida", "Siete proveedores de DNS y siete niveles de filtro, con una pausa cuando la necesites."],
  ["alert", "Avisa lo justo", "Un escudo junto al reloj cambia si algo necesita tu atención."],
  ["clipboard", "Un portapapeles que olvida", "Lo que copias se borra a los 30 segundos, cuando tú digas o nunca."],
  ["history", "Privacidad en lo pequeño", "Apaga el Bluetooth que no usas, y los programas que fallan no dejan una copia de su memoria en el disco."],
  ["checkmark", "Se arregla desde aquí", "Lo que tiene remedio tiene un botón. Lo que decides dejar apagado no se vuelve a mencionar."],
  ["code", "También desde la terminal", "Todo lo que hace la ventana, con órdenes, e informes en Markdown o JSON."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que debes saber"
items = [
  "Está en pleno desarrollo, y no la ha auditado nadie de fuera.",
  "Ningún programa protege de todo: reduce lo que puede salir mal y te avisa cuando algo pasa.",
  "Sus cambios en la red, el cortafuegos y el núcleo son de verdad. Fuera de MerlOS, mira antes qué haría con --dry-run.",
  "Haz una copia de recuperación de la cartera: sin ella, si olvidas la contraseña, nadie puede abrir tus bóvedas.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébala"
title = "Pruébala"
text = "MerlOS ya la incluye. También funciona en Fedora Kinoite y Silverblue, Fedora Workstation, Ubuntu, CachyOS y Bluefin Dakota:"
code = """
git clone https://github.com/merl-os/merlon-defender.git && cd merlon-defender
./scripts/dev-container.sh build    # una vez: prepara el contenedor
./install.sh --dry-run              # enseña qué haría, sin cambiar nada
./install.sh"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-defender#install"
+++
