class_name Player
extends CharacterBody2D

@export var PLAYERDATA: PlayerData
@export var Sprite: Sprite2D
@export var AnimPlayer: AnimationPlayer
@export var JumpHeight: Timer
@export var JumpBuffer: Timer
@export var CoyoteTime: Timer
@export var RayL: RayCast2D
@export var RayR: RayCast2D

signal PlayerJump()
signal PlayerTookDamage()
signal PlayerDash(Direction)

enum Anim {IDLE, WALK, JUMP, FALL}

func _on_player_jump() -> void:
	if is_on_floor():
		PLAYERDATA.jumps = 1
		velocity.y = PLAYERDATA.JUMP_VELOCITY
		JumpHeight.start()
	
func _physics_process(delta: float) -> void:
	if is_on_floor():
		PLAYERDATA.jumps = 0
	else:
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("Jump"):
		PlayerJump.emit()

	if Input.is_action_pressed("Jump") and not JumpHeight.is_stopped():
		velocity.y = PLAYERDATA.JUMP_VELOCITY
	elif Input.is_action_just_released("Jump"):
		JumpHeight.stop()

	var direction: float = Input.get_axis("Left", "Right")

	if Input.is_action_just_pressed("Dash"):
		PlayerDash.emit(direction)

	if PLAYERDATA.isPerformingDash:
		velocity.y = 0.0
		move_and_slide()
		return

	if direction:
		velocity.x = direction * PLAYERDATA.SPEED
		Sprite.flip_h = direction > 0
		if is_on_floor():
			AnimPlayer.play(PLAYERDATA.ANIM_WALK)
	else:
		velocity.x = move_toward(velocity.x, 0, PLAYERDATA.SPEED)
		if is_on_floor():
			AnimPlayer.play(PLAYERDATA.ANIM_IDLE)

	move_and_slide()
