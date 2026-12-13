extends Node

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

@export_group("Nodes")
@export var LookCooldownTimer: Timer
@export var LookDurationTimer: Timer
@export var PlayerCamera: Camera2D

const LOOK_OFFSET_Y: float = 48.0
const CAM_PAN_SPEED: float = 160.0

func _process(delta: float) -> void:
	# CAMERA VARIABLE OFFSET TARGET
	var targetOffsetY: float = 0.0

	# BASE LOOK UP / LOOK DOWN
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_UP:
		targetOffsetY = -LOOK_OFFSET_Y
		if Input.is_action_just_released("Look Up"):
			EndLook()
	elif PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_DOWN:
		targetOffsetY = LOOK_OFFSET_Y
		if Input.is_action_just_released("Look Down"):
			EndLook()

	# CAMERA PAN TOWARDS LOOK_OFFSET_Y
	PlayerCamera.offset.y = move_toward(PlayerCamera.offset.y, targetOffsetY, CAM_PAN_SPEED * delta)

func TimerStart() -> void:
	LookDurationTimer.start()
	LookCooldownTimer.start()

func EndLook() -> void:
	LookDurationTimer.stop()
	PlayerConfigStates.ReturnToPreviousState()

func _onLookUpPressed() -> void:
	if LookCooldownTimer.is_stopped():
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.LOOK_UP)
		TimerStart()

func _onLookDownPressed() -> void:
	if LookCooldownTimer.is_stopped():
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.LOOK_DOWN)
		TimerStart()

func _onLookDurationTimeout() -> void:
	EndLook()
