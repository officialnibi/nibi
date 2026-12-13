extends Node2D
class_name PlayerInputs

signal JumpPressed
signal InteractPressed
signal LookUpPressed
signal LookDownPressed

@onready var actionSignals: Dictionary = {
	&"Jump": JumpPressed,
	&"Interact": InteractPressed,
	&"Look Up": LookUpPressed,
	&"Look Down": LookDownPressed,
}

# -> (e.g. JUMP[JumpPressed] -> Call JumpPressed)
func _unhandled_input(event: InputEvent) -> void:
	for action: StringName in actionSignals:
		if event.is_action_pressed(action):
			actionSignals[action].emit()