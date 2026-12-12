extends Node

@export var PlayerConfig: PlayerData
@export var playerMovement: PlayerMovement

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if playerMovement.currentState != PlayerConfig.ENUM_STATE.IDLE:
		return
	if Input.is_action_just_pressed("Look Up"):
		print("Looked up")
	
	if Input.is_action_just_released("Look Down"):
		print("Looked down")
