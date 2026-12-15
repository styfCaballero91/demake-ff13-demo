class_name DialogueLine
extends Resource

# Nombre de quien habla
@export var speaker: String = ""

# Texto que se muestra en el subtítulo
@export_multiline var text: String = ""

# Tiempo en segundos que la línea permanece en pantalla
@export var duration: float = 3.0
