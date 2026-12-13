extends Node2D
class_name PlayerJump

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates

@export_group("Nodes")
@export var JumpDurationTimer: Timer # ACTION-BASED TIMER
@export var JumpCooldownTimer: Timer
@export var JumpBufferDurationTimer: Timer
@export var JumpBufferCooldownTimer: Timer
@export var JumpCoyoteDurationTimer: Timer
@export var RayDown: RayCast2D

# MAX: -200.0 UPWARDS; MIN: -100.0 UPWARDS
const JUMP_VELOCITY: float = -200.0
const JUMP_CUT_MULTIPLIER: float = 0.5

func _physics_process(delta: float) -> void:
	# COYOTE JUMP TRIGGER
	if not Player.is_on_floor() and RayDown.is_colliding() and Player.velocity.y >= 0.0:
		if JumpCoyoteDurationTimer.is_stopped():
			JumpCoyoteDurationTimer.start()
			print("e")

	# JUMP BUFFER TRIGGER
	if not JumpBufferDurationTimer.is_stopped() and Player.is_on_floor() and Player.velocity.y == 0.0:
		if JumpCooldownTimer.is_stopped():
			JumpBufferDurationTimer.stop()
			PlayerConfigStates.SetState(PlayerData.ENUM_STATE.JUMP)
			
	# BASE JUMP
	if Input.is_action_just_released("Jump") and Player.velocity.y < 0.0:
		JumpDurationTimer.stop()
		Player.velocity.y *= JUMP_CUT_MULTIPLIER

	if PlayerConfigStates.currentState != PlayerData.ENUM_STATE.JUMP:
		return

	# JUMP COOLDOWN TIMER FINISHED
	if Player.is_on_floor() and Player.velocity.y == 0.0:
		if JumpCooldownTimer.is_stopped():
			StateJump(delta)
		else:
			PlayerConfigStates.ReturnToPreviousState()

	if Player.is_on_floor():
		StateJumpLand(delta)

func TimerStart(_delta: float) -> void:
	JumpDurationTimer.start()
	JumpCooldownTimer.start()
	JumpBufferCooldownTimer.start()
	# NO JUMP BUFFER DURATION TIMER DUE TO BUGS INVOLVING AUTO-JUMP
	# NO JUMP COYOTE DURATION TIMER DUE TO COYOTE-TRIGGER ONLY BEING FALLING OFF A LEDGE 

func StateJump(delta: float) -> void:
	Player.velocity.y = JUMP_VELOCITY
	TimerStart(delta)

func StateJumpLand(_delta: float) -> void:
	PlayerConfigStates.ReturnToPreviousState()

func _onJumpDurationTimeout() -> void:
	if Player.velocity.y < 0.0:
		Player.velocity.y *= JUMP_CUT_MULTIPLIER

func _onJumpPressed() -> void:
	# COYOTE JUMP
	if not JumpCoyoteDurationTimer.is_stopped() and JumpCooldownTimer.is_stopped():
		JumpCoyoteDurationTimer.stop()
		StateJump(0.0)
		return

	# JUMP BUFFER
	if not Player.is_on_floor() and JumpBufferCooldownTimer.is_stopped():
		JumpBufferDurationTimer.start()
		JumpBufferCooldownTimer.start()
