extends Node2D
class_name PlayerJump

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

const JUMP_VELOCITY: float = -200.0

func _physics_process(delta: float) -> void:
	if PlayerConfigStates.currentState != PlayerData.ENUM_STATE.JUMP:
		return

	if Player.is_on_floor() and Player.velocity.y == 0.0:
		StateJump(delta)
	if Player.is_on_floor():
		StateJumpLand(delta)

func StateJump(_delta: float) -> void:
	Player.velocity.y = JUMP_VELOCITY

func StateJumpLand(_delta: float) -> void:
	PlayerConfigStates.ReturnToPreviousState()
