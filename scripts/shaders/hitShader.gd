extends Node2D

@export var TargetSprite: CanvasItem
@export var FlashDuration: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_shader_took_damage() -> void:
	if not TargetSprite:
		return
	TargetSprite.set_instance_shader_parameter("isFlashing", true)
	FlashDuration.start()
	
func _on_flash_duration_timeout() -> void:
	if not TargetSprite:
		return
	TargetSprite.set_instance_shader_parameter("isFlashing", false)