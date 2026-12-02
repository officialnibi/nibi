extends Node2D

@export var PLAYERDATA: PlayerData
@export var PLAYER: Player
@export var DashDuration: Timer
@export var DashCooldown: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PLAYERDATA.isPerformingDash and PLAYER.is_on_wall():
		DashDuration.stop()
		_on_dash_duration_timeout()


func _on_player_dash(direction: float) -> void:
	if PLAYERDATA.isDash and not PLAYERDATA.isPerformingDash:
		
		PLAYERDATA.isDash = false
		PLAYERDATA.isPerformingDash = true
		PLAYERDATA.isBurstDash = true
		DashDuration.start()
		DashCooldown.start()

		PLAYER.velocity = Vector2(direction * PLAYERDATA.DASH_SPEED, 0.0)
		PLAYER.AnimPlayer.play(PLAYERDATA.ANIM_DASH)


func _on_dash_duration_timeout() -> void:
	PLAYERDATA.isPerformingDash = false
	PLAYER.velocity.x = 0.0


func _on_dash_cooldown_timeout() -> void:
	PLAYERDATA.isDash = true

