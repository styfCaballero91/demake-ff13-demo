class_name SaveStation
extends Interactable

# Escena del menú temporal de guardado
const SAVE_MENU_SCENE: PackedScene = preload("res://iu/menu_guardado_temporal/menu_guardado_temporal.tscn")

func interact() -> void:
	# Abre el menú temporal de guardado
	get_tree().current_scene.add_child(SAVE_MENU_SCENE.instantiate())
