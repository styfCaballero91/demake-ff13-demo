class_name PauseController
extends Node

# Escena del menú de pausa
const PAUSE_MENU_SCENE: PackedScene = preload("res://iu/menu_pausa/menu_pausa.tscn")

func _unhandled_input(event: InputEvent) -> void:
	# Abre el menú al presionar Escape, solo si el juego no está en pausa
	if event.is_action_pressed("pausa") and not get_tree().paused:
		get_viewport().set_input_as_handled()
		get_tree().current_scene.add_child(PAUSE_MENU_SCENE.instantiate())
