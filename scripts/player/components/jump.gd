extends Node2D
class_name PlayerJump

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

const JUMP_VELOCITY: float = -200.0

func StateJump(_delta: float) -> void:
	if Player.is_on_floor():
		Player.velocity.y = JUMP_VELOCITY
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.JUMP and Player.is_on_floor():
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.IDLE)

	var direction: float = Input.get_axis("Left", "Right")
	Player.velocity.x = direction * Player.SPEED
	if direction:
		Player.PlayerSprite.flip_h = direction > 0
