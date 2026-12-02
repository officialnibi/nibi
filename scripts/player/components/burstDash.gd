extends Node2D

@export var PLAYERDATA: PlayerData
@export var PLAYER: Player
@export var BurstDashDuration: Timer
@export var BurstDashCooldown: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PLAYERDATA.isPerformingBurstDash and PLAYER.is_on_wall():
		BurstDashDuration.stop()
		_on_burst_dash_duration_timeout()

func _on_player_burst_dash(direction: Variant) -> void:
	if PLAYERDATA.isDash and not PLAYERDATA.isPerformingDash and not PLAYERDATA.isPerformingBurstDash:
		PLAYERDATA.isBurstDash = true
		BurstDashCooldown.start()
		return

	if PLAYERDATA.isBurstDash and not BurstDashCooldown.is_stopped() and not PLAYERDATA.isPerformingBurstDash:
		if direction == 0.0:
			direction = 1.0 if PLAYER.Sprite.flip_h else -1.0

		PLAYERDATA.isBurstDash = false
		PLAYERDATA.isPerformingDash = false
		PLAYERDATA.isPerformingBurstDash = true
		BurstDashCooldown.stop()
		BurstDashDuration.start()

		PLAYER.velocity = Vector2(direction * PLAYERDATA.BURST_DASH_SPEED, 0.0)
		PLAYER.AnimPlayer.play(PLAYERDATA.ANIM_BURST_DASH)

func _on_burst_dash_cooldown_timeout() -> void:
	PLAYERDATA.isBurstDash = false


func _on_burst_dash_duration_timeout() -> void:
	PLAYERDATA.isPerformingBurstDash = false
	PLAYER.velocity.x = 0.0
	PLAYER.AnimPlayer.play(PLAYERDATA.ANIM_IDLE)
