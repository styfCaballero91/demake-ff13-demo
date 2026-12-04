class_name ControlStation
extends Interactable

# Se emite cuando el jugador activa la estación
signal activated

func interact() -> void:
	# Avisa que la estación fue activada
	activated.emit()
