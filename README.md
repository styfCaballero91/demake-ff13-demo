# DemakeFinalFantasyXIIIDEMO

Demake en 2D con vista cenital de Final Fantasy XIII, en formato de demo, desarrollado con Godot 4. Género: acción y RPG.

> Proyecto de fans no oficial y sin fines de lucro. No está afiliado ni respaldado por Square Enix. Final Fantasy es una marca registrada de Square Enix Holdings Co., Ltd.

## Estado del proyecto

En desarrollo. Se trabaja en la **Etapa A: pasillo de prueba (test room)**. Por ahora solo se desarrolla el modo aventura; el modo combate se desarrollará después.

## Características

### Modo aventura

- El personaje corre por el escenario en 8 direcciones. No camina.
- Un personaje secundario sigue siempre al personaje principal.
- Obstáculos que guían al personaje en ciertas direcciones.
- Objetos interactivos:
  - Estaciones de guardado.
  - Esferas con un objeto que se agrega al inventario.
  - Señales que hacen saltar al personaje para superar un obstáculo.
  - Estaciones de control que modifican el mapa o transportan al personaje.
- Sucesos en segundo plano que no afectan directamente al escenario donde está el personaje.
- Interfaz:
  - Título grande con el sector al iniciar la escena.
  - Título (lugar específico) y subtítulo (sector) en la parte inferior derecha.
  - Subtítulos de diálogos en la parte inferior izquierda.
  - Menú de pausa con Condición, Habilidades y Objetos.

### Modo combate

Pendiente de desarrollo. Se activará al entrar en contacto con un enemigo.

## Controles

Solo teclado.

| Acción | Teclas |
|---|---|
| Moverse | W, A, S, D o flechas |
| Interactuar | Espacio |
| Abrir y cerrar el menú de pausa | Escape |

## Cómo ejecutar el proyecto

Requisito: [Godot](https://godotengine.org/) 4.7.2.

1. Clona el repositorio:
   ```
      git clone https://github.com/styfCaballero91/demake-ff13-demo.git
   ```
2. Abre Godot, elige **Importar** y selecciona el archivo `project.godot`.
3. Abre la escena `niveles/pasillo_prueba/pasillo_prueba.tscn`.
4. Presiona F6 para ejecutar la escena actual.

## Hoja de ruta

### Etapa A: pasillo de prueba (test room)

- [x] 1. Fundamentos y preparación
- [x] 2. Personaje, movimiento y cámara
- [x] 3. Pasillo cortado en 2 y seguidor
- [x] 4. Interacción base y estado global
- [x] 5. Objetos interactivos
- [x] 6. Datos del personaje y guardado
- [x] 7. Interfaz
- [ ] 8. Sucesos en segundo plano
- [ ] 9. Prueba integrada del pasillo (Hito 1: test room completa)

### Etapa B: mapa final

- [ ] 10. Armado del mapa final
- [ ] 11. Pruebas, ajustes y exportación

## Versiones

- **V.0.22:** README actualizado: hoja de ruta, tabla de equivalencias de entidades y enlace de clonación.
- **V.0.21:** mensajes en pantalla: aviso del objeto obtenido al usar una esfera y aviso cuando la plataforma móvil no parte.
- **V.0.20:** submenú Objetos del menú de pausa, con nombre, cantidad y descripción de cada objeto del inventario.
- **V.0.19:** submenú Habilidades del menú de pausa, con nombre y descripción de cada habilidad del Jugador.
- **V.0.18:** submenú Condición del menú de pausa, con nombre, salud y estados alterados del Jugador.
- **V.0.17:** menú de pausa que se abre y se cierra con Escape, con la opción Continuar.
- **V.0.16:** datos de los objetos con nombre y descripción, y búsqueda de un objeto por su id.
- **V.0.15:** subtítulos de diálogo abajo a la izquierda y zona que activa un diálogo de muestra una sola vez.
- **V.0.14:** título y subtítulo de ubicación (lugar y sector) abajo a la derecha, con zonas que los activan al cambiar de lugar.
- **V.0.13:** título grande con el nombre del sector que aparece al iniciar la escena.
- **V.0.12:** guardado y carga completos: datos del personaje, posición y altura del Jugador y del Seguidor, y estado de la plataforma móvil.
- **V.0.11:** estación de guardado en cada mitad del pasillo, con menú temporal para guardar y cargar el inventario y las banderas.
- **V.0.10:** datos del Jugador: salud, estados alterados y habilidades de muestra.
- **V.0.9:** estación de control y plataforma móvil que lleva al jugador y al seguidor entre las dos mitades del pasillo.
- **V.0.8:** señales de salto, salto del personaje y del seguidor, obstáculo delgado y plataforma que se sube y se baja.
- **V.0.7:** esferas con objeto que se agregan al inventario con Espacio y no se pueden recoger dos veces.
- **V.0.6:** estado global (inventario y banderas) e interacción con objetos mediante la tecla Espacio.
- **V.0.5:** pruebas finales del pasillo de prueba y del seguidor, y corrección de errores del TileSet.
- **V.0.4:** personaje seguidor que recorre el camino del jugador y no se bloquea con él.
- **V.0.3:** pasillo de prueba en 2 mitades con tiles, colisiones y obstáculos.
- **V.0.2:** máquina de estados básica del jugador.

## Estructura del proyecto

```
demake-final-fantasy-xiii-demo/
├── activos/                  Arte y audio (por ahora, texturas provisionales)
├── actores/
│   ├── jugador/
│   └── seguidor/
├── autoload/                 Scripts globales
├── datos/                    Datos y constantes
│   ├── dialogos/
│   └── objetos/
├── interactuables/
│   ├── esfera_objeto/
│   ├── estacion_control/
│   ├── estacion_guardado/
│   └── senal_salto/
├── iu/
│   ├── mensaje_pantalla/
│   ├── menu_guardado_temporal/
│   ├── menu_pausa/
│   ├── subtitulos_dialogos/
│   ├── titulo_sector/
│   └── titulo_ubicacion/
├── niveles/
│   ├── mapa_principal/
│   └── pasillo_prueba/
├── sistemas/                 Sistemas reutilizables
│   ├── control_pausa/
│   ├── plataforma_movil/
│   ├── zona_dialogo/
│   └── zona_ubicacion/
├── project.godot
└── README.md
```

## Especificaciones técnicas

### Unidad de medida base

| Concepto | Valor | En tiles |
|---|---|---|
| Tamaño de tile | 32 × 32 px | 1 |
| Resolución base | 640 × 360 px (16:9) | 20 × 11,25 |
| Ventana | 1280 × 720 px | 40 × 22,5 |
| Fotograma del personaje | 32 × 48 px | 1 × 1,5 |
| Colisión del personaje (pies) | 24 × 16 px | 0,75 × 0,5 |
| Velocidad al correr | 160 px/s | 5 tiles/s |
| Distancia del seguidor al jugador | ≈ 80 px | 2,5 |
| Zona de interacción | 32 × 32 px frente al personaje | 1 |
| Alcance del salto de las señales | se configura en cada señal (valor inicial 64 px) | 2 |

- Los valores de zona de interacción y alcance del salto son iniciales y se ajustarán al probar.
- Modo de estiramiento de la ventana: `canvas_items`.
- El `TileSet` usa tiles de 32 × 32 px.
- Las constantes están en `datos/constantes_mapa.gd` (`MapConstants`).

### Pasillo de prueba

| Zona | Tamaño |
|---|---|
| Mitad 1 (suelo) | 20 × 12 tiles |
| Vacío entre mitades | 13 tiles de ancho (11 celdas vacías entre paredes) |
| Mitad 2 (suelo) | 26 × 12 tiles |
| Total, con paredes | 60 × 14 tiles (1920 × 448 px) |

- Las paredes rodean el suelo por fuera.
- La mitad 1 tiene un obstáculo normal, una plataforma que se sube y se baja con señales de salto y un obstáculo delgado que se salta. La mitad 2 no tiene obstáculos.
- Las dos mitades se unen con una plataforma móvil sobre el vacío. Cada pared tiene un hueco para acceder a ella.

### Capas de colisión

| Capa | Contenido |
|---|---|
| 1 | Mundo (paredes y obstáculos) |
| 2 | Jugador |
| 3 | Seguidor |
| 4 | Objetos interactivos |
| 5 | Plataformas (bloquean en el suelo) |
| 6 | Bordes de plataforma (bloquean encima de una plataforma) |

El jugador y el seguidor detectan la capa 1 y, según su altura, la 5 (en el suelo) o la 6 (encima de una plataforma). No se bloquean entre sí.
La zona de interacción del jugador solo detecta la capa 4.

### Estado global e interacción

- `EstadoGlobal` (Autoload en `autoload/estado_global.gd`): guarda el inventario y las banderas del juego.
- `ZonaInteraccion` (hijo del Jugador): área de 32 × 32 px frente al personaje que detecta los objetos interactivos.
- `Interactable` (`interactuables/interactuable.gd`): script base de los objetos interactivos.
- Acción del Mapa de entrada (Input Map): `interactuar` (Espacio).

### Datos del personaje

- `CharacterData` (`datos/datos_personaje.gd`): nombre (no se guarda en la partida), salud actual y máxima, estados alterados activos y habilidades del personaje.
- `StatusEffect` (`datos/estado_alterado.gd`): estados alterados Envenenado, Quemado y Confundido.
- `Ability` (`datos/habilidad.gd`): habilidad con nombre y descripción. Habilidades de muestra: Ataque y Ataque circular (`datos/habilidad_ataque.tres` y `datos/habilidad_ataque_circular.tres`).
- `EstadoGlobal` guarda los datos del Jugador en `player_data`.

### Objetos

- `Item` (`datos/objeto.gd`): datos de un objeto, con nombre y descripción. Cada objeto es un archivo `.tres` en `datos/objetos/` cuyo nombre es el id del objeto. Ejemplo: `objeto_prueba.tres` es la «Poción».
- `EstadoGlobal.get_item_data(item_id)` devuelve los datos de un objeto a partir de su id. Si no existe el archivo, usa el id como nombre.

### Guardado

- `SistemaGuardado` (Autoload en `autoload/sistema_guardado.gd`): guarda y carga la partida en el archivo `user://partida.dat`. Hay una sola ranura. Guarda el inventario, las banderas, los datos del personaje, la posición y la altura del Jugador y del Seguidor, y el estado de la plataforma móvil (en A o en B).
- `SaveStation` (`interactuables/estacion_guardado/`): estación de guardado con marcador verde. Se activa con Espacio y abre el menú temporal. Hay una en cada mitad del pasillo.
- Menú temporal (`iu/menu_guardado_temporal/`): opciones Guardar, Cargar y Cerrar. Se maneja con las flechas y Espacio, y Escape lo cierra. Pausa el juego mientras está abierto. Se modificará en fases futuras.
- Si no hay partida guardada o el archivo está dañado, Cargar no cambia nada.
- El Jugador, el Seguidor y la plataforma móvil pertenecen a los grupos `jugador`, `seguidor` y `plataforma_movil`. Cada uno tiene `get_save_data()` y `apply_save_data()`. Al cargar, el Seguidor reinicia su rastro.

### Saltos y plataformas

- Las señales de salto hacen saltar automáticamente al personaje y al seguidor. Cada señal define la dirección, la distancia y la altura de aterrizaje.
- Hay dos alturas: 0 (en el suelo) y 1 (encima de una plataforma).
- Los bordes de las plataformas son invisibles y solo bloquean a quien está encima.

### Plataforma móvil y estación de control

- La estación de control está sobre una plataforma que cruza el vacío entre las dos mitades del pasillo.
- Al activarla con Espacio, la plataforma lleva al jugador y al seguidor de un extremo al otro. Solo parte si ambos están completamente encima; si no, muestra un aviso en pantalla.
- Durante el viaje el personaje no responde al teclado.

### Interfaz

- `TituloSector` (`iu/titulo_sector/`): título grande con el nombre del sector. Aparece al iniciar la escena, se queda 3 s y se desvanece. Se muestra a la derecha, centrado verticalmente. El nombre se configura en el Inspector (`sector_name`).
- `TituloUbicacion` (`iu/titulo_ubicacion/`): título (lugar) y subtítulo (sector) abajo a la derecha. Se muestran 4 s con desvanecimiento después del título grande al iniciar la escena y cada vez que el Jugador entra en un lugar distinto del anterior. Se puede mostrar desde otros scripts con `show_location()` (por ejemplo, al salir del combate).
- `ZonaUbicacion` (`sistemas/zona_ubicacion/`): área que detecta al Jugador (capa 2) y avisa el nombre del lugar y del sector. Hay dos: «Pasillo oeste» y «Pasillo este».
- `SubtitulosDialogos` (`iu/subtitulos_dialogos/`): subtítulos abajo a la izquierda con el nombre de quien habla y el texto de cada línea. Las líneas avanzan solas según su duración y el juego no se detiene. Se muestran con `play_dialogue()`.
- `Dialogue` y `DialogueLine` (`datos/dialogo.gd` y `datos/linea_dialogo.gd`): un diálogo es una lista de líneas, cada una con hablante, texto y duración. El diálogo de muestra está en `datos/dialogos/dialogo_prueba.tres`.
- `ZonaDialogo` (`sistemas/zona_dialogo/`): área que muestra un diálogo una sola vez cuando entra el Jugador. Usa una bandera de `EstadoGlobal`, así que no se repite después de guardar y cargar. Hay una junto a la plataforma del pasillo oeste.
- `MenuPausa` (`iu/menu_pausa/`): menú de pausa que detiene el juego mientras está abierto. Se maneja con las flechas y Espacio, y Escape lo cierra o, dentro de un submenú, vuelve al menú principal. Opciones: Continuar, Condición (nombre, salud y estados alterados del Jugador; «Normal» si no tiene ninguno), Habilidades (nombre y descripción de cada habilidad del Jugador) y Objetos (nombre, cantidad y descripción de cada objeto del inventario; «Sin objetos» si está vacío).
- `ControlPausa` (`sistemas/control_pausa/`): abre el menú de pausa con Escape. No lo abre si el juego ya está en pausa, por ejemplo con el menú de guardado abierto.
- `MensajePantalla` (`iu/mensaje_pantalla/`): mensaje corto arriba al centro, con aparición y desvanecimiento (3 s visible). Un mensaje nuevo reemplaza al anterior. Se muestra con `show_message()`. Lo usan las esferas («Obtuviste: ...») y la plataforma móvil cuando no parte porque falta el Jugador o el Seguidor.

## Convenciones

### Idiomas

- Código (variables, funciones, señales y clases): inglés.
- Nodos y acciones del Mapa de entrada (Input Map): español.
- Comentarios: español.
- Archivos y carpetas: español.

### Nombres de archivos y carpetas

- Se usa `snake_case`: minúsculas y guion bajo entre palabras.
- No se usan tildes, eñes ni espacios (ejemplo: `senal_salto`).
- Extensiones: `.tscn` para escenas, `.gd` para scripts y `.tres` para recursos.

### Una carpeta por entidad

Cada entidad tiene su propia carpeta. Dentro van su escena y su script, con el mismo nombre que la carpeta.

Ejemplo: `actores/jugador/jugador.tscn` y `actores/jugador/jugador.gd`.

Excepciones:

- Los scripts sin escena (Autoload, constantes, datos) van directamente en su carpeta.
- Los sistemas reutilizables van en `sistemas/`, con carpeta propia si tienen escena.
- El arte y el audio van en `activos/`.

### Nombres dentro del código

- Variables y funciones: `snake_case` en inglés.
- Constantes: `MAYUSCULAS_CON_GUION_BAJO`.
- Señales: `snake_case` en pasado (`item_collected`).
- Clases (`class_name`): `PascalCase` en inglés (`Player`).
- Nodos: `PascalCase` en español (`Jugador`, `MarcadorVisual`).
- Acciones del Mapa de entrada (Input Map): `snake_case` en español (`mover_arriba`).
- Al adjuntar un script, Godot propone el nombre según el nodo (`player.gd`). Se cambia al nombre en español (`jugador.gd`).
- `class_name` se usa solo cuando otro script necesita referirse a esa clase.

### Equivalencias de entidades

| Carpeta o archivo | class_name |
|---|---|
| actores/jugador | Player |
| actores/seguidor | Follower |
| interactuables/esfera_objeto | ItemOrb |
| interactuables/estacion_control | ControlStation |
| interactuables/estacion_guardado | SaveStation |
| interactuables/senal_salto | JumpSign |
| iu/mensaje_pantalla | ScreenMessage |
| iu/menu_pausa | PauseMenu |
| iu/subtitulos_dialogos | DialogueSubtitles |
| iu/titulo_sector | SectorTitle |
| iu/titulo_ubicacion | LocationTitle |
| niveles/pasillo_prueba | TestRoom |
| niveles/mapa_principal | MainMap |
| sistemas/control_pausa | PauseController |
| sistemas/plataforma_movil | MovingPlatform |
| sistemas/zona_dialogo | DialogueZone |
| sistemas/zona_ubicacion | LocationZone |
| datos/estado_alterado.gd | StatusEffect |
| datos/habilidad.gd | Ability |
| datos/datos_personaje.gd | CharacterData |
| datos/objeto.gd | Item |
| datos/dialogo.gd | Dialogue |
| datos/linea_dialogo.gd | DialogueLine |
| interactuables/interactuable.gd | Interactable |
| autoload/estado_global.gd | EstadoGlobal (Autoload, sin class_name) |
| autoload/sistema_guardado.gd | SistemaGuardado (Autoload, sin class_name) |

## Licencia

Por definir.
