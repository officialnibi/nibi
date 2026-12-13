extends Node2D
class_name PlayerJump

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

@export_group("Nodes")
@export var JumpDurationTimer: Timer
@export var JumpCooldownTimer: Timer
@export var JumpBufferDurationTimer: Timer
@export var JumpBufferCooldownTimer: Timer
@export var JumpCoyoteDurationTimer: Timer

# MAX: -200.0 UPWARDS; MIN: -100.0 UPWARDS
const JUMP_VELOCITY: float = -200.0
const JUMP_CUT_MULTIPLIER: float = 0.5

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("Jump") and Player.velocity.y < 0.0:
		JumpDurationTimer.stop()
		Player.velocity.y *= JUMP_CUT_MULTIPLIER

	if PlayerConfigStates.currentState != PlayerData.ENUM_STATE.JUMP:
		return

	# JUMP COOLDOWN TIMER FINISHED
	if Player.is_on_floor() and Player.velocity.y == 0.0:
		if JumpCooldownTimer.is_stopped():
			StateJump(delta)
			print("test")
		else:
			PlayerConfigStates.ReturnToPreviousState()

	if Player.is_on_floor():
		StateJumpLand(delta)

func TimerStart(_delta: float) -> void:
	JumpDurationTimer.start()
	JumpCooldownTimer.start()

func StateJump(delta: float) -> void:
	Player.velocity.y = JUMP_VELOCITY
	TimerStart(delta)

func StateJumpLand(_delta: float) -> void:
	PlayerConfigStates.ReturnToPreviousState()

func _onJumpDurationTimeout() -> void:
	if Player.velocity.y < 0.0:
		Player.velocity.y *= JUMP_CUT_MULTIPLIER
