extends Node2D
class_name TileEvents

@export_group("Nodes")
@export var Character2D: CharacterBody2D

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
