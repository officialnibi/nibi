extends Node2D

@export var PLAYERDATA: PlayerData
@export var PLAYER: Player
@export var TripleJumpDuration: Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PLAYER.is_on_floor():
		PLAYERDATA.isTripleJump = false
	elif not PLAYERDATA.isDoubleJump and PLAYERDATA.jumps < PLAYERDATA.maxTripleJump:
		PLAYERDATA.isTripleJump = true

func _on_player_triple_jump() -> void:
	if not PLAYER.is_on_floor() and PLAYERDATA.isTripleJump and PLAYERDATA.jumps < PLAYERDATA.maxTripleJump:
		PLAYERDATA.isTripleJump = false
		PLAYERDATA.jumps += 1
		PLAYER.velocity.y = PLAYERDATA.JUMP_VELOCITY
		PLAYER.JumpHeight.start()
		TripleJumpDuration.start()
		PLAYER.AnimPlayer.play(PLAYERDATA.ANIM_TRIPLE_JUMP)
