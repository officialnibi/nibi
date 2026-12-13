extends CharacterBody2D
class_name PlayerMovement

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var JumpState: PlayerJump

@export_group("Nodes")
@export var PlayerSprite: Sprite2D
@export var AnimPlayer: AnimationPlayer

@export_group("Variables")
@export var currentState: PlayerData.ENUM_STATE

const SPEED: float = 120.0
const JUMP_VELOCITY: float = -200.0

func SetState(state: PlayerData.ENUM_STATE) -> void:
	if state == currentState:
		return
	if not PlayerData.CONST_VALID_STATE_TRANSITION.get(currentState, []).has(state):
		return
	currentState = state

	match currentState:
		PlayerData.ENUM_STATE.IDLE:
			AnimPlayer.play(PlayerConfig.ANIM_IDLE)
		PlayerData.ENUM_STATE.MOVE:
			AnimPlayer.play(PlayerConfig.ANIM_WALK)

func _physics_process(delta: float) -> void:
	# GRAVITY
	if not is_on_floor():
		velocity += get_gravity() * delta

	match currentState:
		PlayerConfig.ENUM_STATE.IDLE:
			StateIdle(delta)
		PlayerConfig.ENUM_STATE.MOVE:
			StateMove(delta)
		PlayerConfig.ENUM_STATE.JUMP:
			JumpState.StateJump(delta)

	move_and_slide()

func StateIdle(_delta: float) -> void:
	velocity.x = move_toward(velocity.x, 0, SPEED)
	if Input.get_axis("Left", "Right") != 0:
		SetState(PlayerData.ENUM_STATE.MOVE)
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		SetState(PlayerData.ENUM_STATE.JUMP)

func StateMove(_delta: float) -> void:
	var direction: float = Input.get_axis("Left", "Right")

	if direction == 0:
		SetState(PlayerData.ENUM_STATE.IDLE)
		return
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		SetState(PlayerData.ENUM_STATE.JUMP)

	velocity.x = direction * SPEED
	PlayerSprite.flip_h = direction > 0
