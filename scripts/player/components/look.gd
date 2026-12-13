extends Node

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

@export_group("Nodes")
@export var LookCooldownTimer: Timer
@export var LookDurationTimer: Timer
@export var PlayerCamera: Camera2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_UP:
		if Input.is_action_just_released("Look Up"):
			EndLook()
	elif PlayerConfigStates.currentState == PlayerData.ENUM_STATE.LOOK_DOWN:
		if Input.is_action_just_released("Look Down"):
			EndLook()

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
