extends CharacterBody2D


@export var PlayerSprite: Sprite2D
@export var AnimPlayer: AnimationPlayer

const SPEED: float = 120.0
const JUMP_VELOCITY: float = -200.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("Left", "Right")

	if direction:
		velocity.x = direction * SPEED
		PlayerSprite.flip_h = direction > 0
		AnimPlayer.play("Player/Walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		AnimPlayer.play("Player/Idle")

	move_and_slide()
