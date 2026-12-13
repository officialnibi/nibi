extends Node2D
class_name PlayerJump

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	pass

func StateJump(_delta: float) -> void:
	if Player.is_on_floor():
		Player.velocity.y = Player.JUMP_VELOCITY
	if Player.currentState == PlayerData.ENUM_STATE.JUMP and Player.is_on_floor():
		Player.SetState(PlayerData.ENUM_STATE.IDLE)

	var direction: float = Input.get_axis("Left", "Right")
	Player.velocity.x = direction * Player.SPEED
	if direction:
		Player.PlayerSprite.flip_h = direction > 0
