extends Node2D
class_name TileEvents

@export_group("Nodes")
@export var Character2D: CharacterBody2D

@export_group("Variables")
@export var wallSlide: StringName = &"WallSlide"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func GetTileData(tileLayerName: TileMapLayer, globalTilePos: Vector2, tileDataName: StringName) -> Variant:
	var localTilePos: Vector2 = tileLayerName.to_local(globalTilePos)
	var mapCoordinates: Vector2i = tileLayerName.local_to_map(localTilePos)
	var tileData: TileData = tileLayerName.get_cell_tile_data(mapCoordinates)
	if tileData == null: 
		return null
	return tileData.get_custom_data(tileDataName)

func CheckForWallSlide(body2D: CharacterBody2D) -> bool:
	if body2D == null or not body2D.is_on_wall():
		return false
	
	var collisionKinematic: KinematicCollision2D = body2D.get_last_slide_collision()
	if collisionKinematic == null:
		return false

	var colliderOBJ: Object = collisionKinematic.get_collider()
	if colliderOBJ is TileMapLayer:
		var hitPos: Vector2 = collisionKinematic.get_position() - collisionKinematic.get_normal()
		var canWallSlide: Variant = GetTileData(colliderOBJ, hitPos, wallSlide)
		return canWallSlide == true

	return false