class_name StatusEffect
extends RefCounted

# Estados alterados que puede tener un personaje
enum Type { POISONED, BURNED, CONFUSED }

# Nombre en español de cada estado (para la interfaz)
const NAMES: Dictionary = {
	Type.POISONED: "Envenenado",
	Type.BURNED: "Quemado",
	Type.CONFUSED: "Confundido",
}
