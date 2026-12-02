class_name PlayerData
extends Resource

@export_group("Animations")
@export var ANIM_IDLE: StringName = &"Player/Idle"
@export var ANIM_WALK: StringName = &"Player/Walk"
@export var ANIM_DASH: StringName = &"Player/Dash"
@export var ANIM_BURST_DASH: StringName = &"Player/BurstDash"
@export var ANIM_DOUBLE_JUMP: StringName = &"Player/DoubleJump"
@export var ANIM_TRIPLE_JUMP: StringName = &"Player/TripleJump"
@export var ANIM_SLOW_FALL: StringName = &"Player/SlowFall"
@export var ANIM_WALL_SLIDE: StringName = &"Player/WallSlide"
@export var ANIM_WALL_JUMP: StringName = &"Player/WallJump"
@export var ANIM_HEAL: StringName = &"Player/Heal"
@export var ANIM_RESPAWN: StringName = &"Player/Respawn"
@export var ANIM_DEATH: StringName = &"Player/Death"
@export var ANIM_GATE_INTERACT: StringName = &"Player/GateInteract"
@export var ANIM_GATE_USED: StringName = &"Player/GateUsed"

@export_group("Movement")
@export var SPEED: float = 100.0
@export var JUMP_VELOCITY: float = -180.0
@export var jumps: int = 0

@export_group("Dash")
@export var DASH_SPEED: float = 300.0
@export var isDash: bool = true
@export var isPerformingDash: bool = false

@export_group("BurstDash")
@export var BURST_DASH_SPEED: float = 400.0
@export var isBurstDash: bool = false
@export var isPerformingBurstDash: bool = false

@export_group("DoubleJump")
@export var isDoubleJump: bool = false
@export var maxDoubleJump: int = 2

@export_group("TripleJump")
@export var isTripleJump: bool = false
@export var maxTripleJump: int = 3
