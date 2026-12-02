extends Node2D

@export var PLAYERDATA: PlayerData
@export var PLAYER: Player
@export var DoubleJumpDuration: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PLAYER.is_on_floor():
		PLAYERDATA.isDoubleJump = true

func _on_player_double_jump() -> void:
	if not PLAYER.is_on_floor() and PLAYERDATA.isDoubleJump and PLAYERDATA.jumps < PLAYERDATA.maxDoubleJump:
		PLAYERDATA.isDoubleJump = false
		PLAYERDATA.jumps += 1
		PLAYER.velocity.y = PLAYERDATA.JUMP_VELOCITY
		PLAYER.JumpHeight.start()
		DoubleJumpDuration.start()
		PLAYER.AnimPlayer.play(PLAYERDATA.ANIM_DOUBLE_JUMP)
