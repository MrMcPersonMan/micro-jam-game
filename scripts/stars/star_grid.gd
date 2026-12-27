extends TileMapLayer

@export var baseCol:Color
@export var connectedCol:Color

@export var probability:float = 0.5
@export var load_radius: int = 6
@export var line:Line2D
@export var line2:Line2D
@export var patternManager:Node

var directionList:Array = []
var previusPointPos = null

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)

var loaded_cells: Dictionary = {}
var last_player_cell: Vector2i = Vector2i(999999, 999999)

func _ready() -> void:
	Global.resetHint.connect(checkAgain)
	reset()

func newPoint(rootPos,actualPos) -> bool:
	
	
	var local = local_to_map(rootPos)
	
	if previusPointPos == null:
		previusPointPos = local
		line.add_point(actualPos)
		line2.add_point(actualPos)
		return true

	match local-previusPointPos:
		DOWN:
			#print("down")
			directionList.append(local-previusPointPos)
		RIGHT:
			#print("right")
			directionList.append(local-previusPointPos)
		UP:
			#print("up")
			directionList.append(local-previusPointPos)
		LEFT:
			#print("left")
			directionList.append(local-previusPointPos)
		Vector2i(0,0):
			#print("same")
			return false
		_:
			#print("other: ",local-previusPointPos)
			reset()
			Global.cannot_connect.emit()
			previusPointPos = local
			line.add_point(actualPos)
			line2.add_point(actualPos)
			
			
			return true
	
	previusPointPos = local
	
	addPoint(actualPos)
	
	return true

func addPoint(pos):
	line.add_point(pos)
	line2.add_point(pos)
	patternManager.checkPattern(directionList)

func _process(_delta: float) -> void:
	
	var local_pos: Vector2 = to_local(Global.playerPos)
	var current_cell: Vector2i = local_to_map(local_pos)
	
	if current_cell != last_player_cell:
		last_player_cell = current_cell
		update_surrounding_cells(current_cell)
		
func update_surrounding_cells(center: Vector2i) -> void:
	var cells_to_keep: Dictionary = {}
	
	for x in range(center.x - load_radius, center.x + load_radius + 1):
		for y in range(center.y - load_radius, center.y + load_radius + 1):
			var cell := Vector2i(x, y)
			cells_to_keep[cell] = true
			
			if not loaded_cells.has(cell):
				
				generate_cell(cell)
				loaded_cells[cell] = true
				

	for cell in loaded_cells.keys():
		if not cells_to_keep.has(cell):
			erase_cell(cell)
			loaded_cells.erase(cell)

func generate_cell(cell: Vector2i) -> void:

	var cell_hash: int = hash(cell)
	var roll: float = abs(cell_hash % 1000) / 1000.0
	
	if roll < probability:
			set_cell(cell, 0, Vector2i(0, 0), 1)

func checkAgain():
	#print("checking cause timer ran out (got reset hint)")
	patternManager.checkPattern(directionList)

func reset():
	Global.currentlyCorrect = null
	directionList = []
	previusPointPos = null
	line.clear_points()
	line2.clear_points()
	for child in get_children():
		if child is Star:
			child.resetCol()
	
	
