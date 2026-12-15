extends Node2D
class_name PlayerStates

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement

@export_group("Nodes")
@export var AnimPlayer: AnimationPlayer

@export_group("Variables")
@export var currentState: PlayerData.ENUM_STATE
@export var previousState: PlayerData.ENUM_STATE

func SetState(state: PlayerData.ENUM_STATE) -> void:
	if state == currentState:
		return
	if not PlayerData.CONST_VALID_STATE_TRANSITION.get(currentState, []).has(state):
		return
	previousState = currentState
	currentState = state

	PaintAnimSprite()

func PaintAnimSprite():
	match currentState:
		PlayerData.ENUM_STATE.IDLE:
			AnimPlayer.play(PlayerConfig.ANIM_IDLE)
		PlayerData.ENUM_STATE.MOVE:
			AnimPlayer.play(PlayerConfig.ANIM_WALK)
		PlayerData.ENUM_STATE.LOOK_UP:
			AnimPlayer.play(PlayerConfig.ANIM_LOOKUP)
		PlayerData.ENUM_STATE.LOOK_DOWN:
			AnimPlayer.play(PlayerConfig.ANIM_LOOKDOWN)
		PlayerData.ENUM_STATE.WALL_SLIDE:
			AnimPlayer.play(PlayerConfig.ANIM_WALLSLIDE)
		PlayerData.ENUM_STATE.WALL_JUMP:
			AnimPlayer.play(PlayerConfig.ANIM_WALLJUMP)

func ReturnToPreviousState() -> void:
	SetState(previousState)

func _onJumpPressed() -> void:
	if Player.is_on_floor():
		SetState(PlayerData.ENUM_STATE.JUMP)