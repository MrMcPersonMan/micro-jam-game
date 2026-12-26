extends TileMapLayer

@export var probability:float = 0.5
@export var load_radius: int = 5
@export var line:Line2D

var directionList:Array = []
var previusPointPos = null

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)



var patterns:Dictionary[Array,Global.Ability] = {}


const STAR = 0

var loaded_cells: Dictionary = {} # Stores Vector2i -> true
var last_player_cell: Vector2i = Vector2i(999999, 999999)

func _ready() -> void:
	Global.unlockAbility.connect(newAbility)

func newAbility(abil:Global.Ability):
	var key = Global.allPatterns.find_key(abil)
	patterns.set(key,abil)


func newPoint(pos):
	
	print("previus point")
	
	var local = local_to_map(pos)
	
	if previusPointPos == null:
		previusPointPos = local
		line.add_point(pos)
		return
	
	print("local: ",local)
	print("previus: ",previusPointPos)
	match local-previusPointPos:
		DOWN:
			print("down")
			directionList.append(local-previusPointPos)
		RIGHT:
			print("right")
			directionList.append(local-previusPointPos)
		UP:
			print("up")
			directionList.append(local-previusPointPos)
		LEFT:
			print("left")
			directionList.append(local-previusPointPos)
		Vector2i(0,0):
			print("same")
			return
		_:
			print("other: ",local-previusPointPos)
			directionList = []
			previusPointPos = null
			line.clear_points()
			Global.cannot_connect.emit()
			return
	
	previusPointPos = local
	line.add_point(pos)
		

func _process(_delta: float) -> void:
	

		
	var local_pos: Vector2 = to_local(Global.playerPos)
	var current_cell: Vector2i = local_to_map(local_pos)
	
	
	if current_cell != last_player_cell:
		last_player_cell = current_cell
		update_surrounding_cells(current_cell)
		
	if Input.is_action_just_pressed("down"):
		handlePattern(directionList)
		directionList = []
		previusPointPos = null
		line.clear_points()

		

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

func handlePattern(list):
	print(list)
	
	if list in patterns:
		Global.doAbility.emit(patterns[list])
		print(patterns[list])
	else:
		Global.incorrect.emit()
		print("incorrect")
	
	
	
	
