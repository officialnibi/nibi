extends Node2D

@export_group("Classes")
@export var PlayerConfig: PlayerData
@export var Player: PlayerMovement
@export var PlayerConfigStates: PlayerStates
@export var WorldTileEvents: TileEvents

@export_group("Nodes")
@export var WallSlideDurationTimer: Timer
@export var WallJumpDurationTimer: Timer

const WALL_SLIDE_SPEED: float = 45.0
const WALL_JUMP_DIAGONAL_VELOCITY: Vector2 = Vector2(160.0, -210.0) # INCREASE Y (_, -Y) FOR MORE HEIGHT
const WALL_CONSTANT_JUMP_VELOCITY: Vector2 = Vector2(10.0, -210.0) # X = WALL GRAB PX, -Y = UPWARD HEIGHT)
const WALL_CONSTANT_JUMP_X: float = 10.0

func _physics_process(delta: float) -> void:
	# VARIABLE WALL JUMP TRIGGER
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.WALL_JUMP:
		if WallJumpDurationTimer.is_stopped() or Player.is_on_floor():
			if Input.get_axis("Left", "Right") != 0:
				PlayerConfigStates.SetState(PlayerData.ENUM_STATE.MOVE)
			else:
				PlayerConfigStates.SetState(PlayerData.ENUM_STATE.IDLE)
		return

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
	if Input.get_axis("Left", "Right") != 0:
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.MOVE)
	else:
		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.IDLE)

func _onJumpPressed() -> void:
	# WALLSLIDE -> WALLJUMP
	if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.WALL_SLIDE or (not Player.is_on_floor() and WorldTileEvents.CheckForWallSlide(Player)):
		var wallNormal: Vector2 = Player.get_wall_normal()
		if wallNormal == Vector2.ZERO:
			return

		WallSlideDurationTimer.stop()

		PlayerConfigStates.SetState(PlayerData.ENUM_STATE.WALL_JUMP)
		if PlayerConfigStates.currentState == PlayerData.ENUM_STATE.WALL_JUMP:
			var inputDir: float = Input.get_axis("Left", "Right")
			Player.PlayerSprite.flip_h = wallNormal.x < 0

			if inputDir == 0:
				# CONSTANT JUMP
				Player.velocity.x = -wallNormal.x * WALL_CONSTANT_JUMP_VELOCITY.x
				Player.velocity.y = WALL_CONSTANT_JUMP_VELOCITY.y
			else:
				# DIRECTIONAL WALL JUMP
				Player.velocity.x = wallNormal.x * WALL_JUMP_DIAGONAL_VELOCITY.x
				Player.velocity.y = WALL_JUMP_DIAGONAL_VELOCITY.y

			WallJumpDurationTimer.start()
