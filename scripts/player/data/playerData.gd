extends Resource
class_name PlayerData

@export_category("Main")
@export_group("Enum")
enum ENUM_STATE { 
    IDLE,
    MOVE,
    JUMP,
    LOOK_UP, 
    LOOK_DOWN,
    INTERACT,
    INTERACT_ZIPLINE,
    INTERACT_WATER_ASCEND,
    }

@export_category("Misc")
@export_group("Anim")
@export var ANIM_IDLE: StringName = &"Player/Idle"
@export var ANIM_WALK: StringName = &"Player/Walk"