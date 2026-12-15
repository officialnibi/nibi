extends Node2D

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates
@export var WorldTileEvents: TileEvents

@export_group("Nodes")
@export var WallSlideDurationTimer: Timer

const WALL_SLIDE_SPEED: float = 45.0
const WALL_JUMP_VELOCITY: Vector2 = Vector2(160.0, -210.0)
const JUMP_CUT_MULTIPLIER: float = 0.5

func _process(delta: float) -> void:
	# WALL SLIDE TRIGGER
	if PlayerConfigStates.currentState != PlayerData.ENUM_STATE.WALL_SLIDE:
		if not Player.is_on_floor() and Player.velocity.y > 0.0 and WorldTileEvents.CheckForWallSlide(Player):
			PlayerConfigStates.SetState(PlayerConfig.ENUM_STATE.WALL_SLIDE)
			if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.WALL_SLIDE:
				WallSlideDurationTimer.start()
		return

	# END WALL SLIDE TRIGGER
	if Player.is_on_floor() or not WorldTileEvents.CheckForWallSlide(Player) or WallSlideDurationTimer.is_stopped():
		EndWallSlide()
		return
	
	StateWallSlide(delta)

func StateWallSlide(_delta) -> void:
	Player.velocity.y = min(Player.velocity.y, WALL_SLIDE_SPEED)

func EndWallSlide() -> void:
	WallSlideDurationTimer.stop()
	PlayerConfigStates.ReturnToPreviousState()
