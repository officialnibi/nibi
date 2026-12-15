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
const CAM_PAN_SPEED: float = 80.0

func _physics_process(delta: float) -> void:
	# CAMERA VARIABLE OFFSET TARGET
	var targetOffsetY: float = 0.0

	# BASE LOOK UP / LOOK DOWN
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_UP:
		# !! MAY PLAN TO REMOVE IF IT BREAKS MOVING PLATFORMS (PLAYER.VELOCITY.X = 0.0)
		Player.velocity.x = 0.0
		targetOffsetY = -LOOK_OFFSET_Y
		if Input.is_action_just_released("Look Up"):
			EndLook()
	elif PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_DOWN:
		Player.velocity.x = 0.0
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
	if LookCooldownTimer.is_stopped() and Player.is_on_floor() and Input.get_axis("Left", "Right") == 0:
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.LOOK_UP)
		if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_UP:
			TimerStart()

func _onLookDownPressed() -> void:
	if LookCooldownTimer.is_stopped() and Player.is_on_floor() and Input.get_axis("Left", "Right") == 0:
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.LOOK_DOWN)
		if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_DOWN:
			TimerStart()

func _onLookDurationTimeout() -> void:
	EndLook()
