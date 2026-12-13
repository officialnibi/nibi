extends CharacterBody2D
class_name PlayerMovement

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var PlayerConfigStates: PlayerStates
@export var PlayerConfigInputs: PlayerInputs
@export var JumpState: PlayerJump

@export_group("Nodes")
@export var PlayerSprite: Sprite2D
@export var AnimPlayer: AnimationPlayer

const SPEED: float = 120.0

func _physics_process(delta: float) -> void:
	# GRAVITY
	if not is_on_floor():
		velocity += get_gravity() * delta

	match PlayerConfigStates.currentState:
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
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.MOVE)

func StateMove(_delta: float) -> void:
	var direction: float = Input.get_axis("Left", "Right")

	if direction == 0:
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.IDLE)
		return

	velocity.x = direction * SPEED
	PlayerSprite.flip_h = direction > 0
