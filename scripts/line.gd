extends Line2D

const ARROW_SCENE = preload("res://Arrow.tscn")


# Minimum padding around the path
const PADDING = 20.0 
# Distance along the line segment where to place the arrow (0.0 to 1.0)
const ARROW_PLACEMENT_RATIO = 0.5

@onready var visual_area = $"../linePanel"
func _ready():
	# Generate the path and visualize it
	# Using CallDeferred to ensure the VisualArea size is correctly calculated
	call_deferred("generate_and_fit_path", DIRECTION_PATH, visual_area.size)

func generate_and_fit_path(directions: Array, area_size: Vector2):
	# Step 1: Generate raw path points starting from (0,0)
	var raw_points = PackedVector2Array()
	raw_points.append(Vector2(0, 0))
	
	var current_point = Vector2(0, 0)
	for direction in directions:
		# Need to convert from Vector2i to Vector2 for fractional scaling
		var step = Vector2(direction.x, direction.y)
		current_point += step
		raw_points.append(current_point)
	
	if raw_points.size() < 2:
		printerr("Error: Path must have at least one step.")
		return

	# Step 2: Calculate bounding box of raw points
	var min_pos = raw_points[0]
	var max_pos = raw_points[0]
	for point in raw_points:
		min_pos.x = min(min_pos.x, point.x)
		min_pos.y = min(min_pos.y, point.y)
		max_pos.x = max(max_pos.x, point.x)
		max_pos.y = max(max_pos.y, point.y)
	
	var path_size_raw = max_pos - min_pos
	
	# If the path is just a vertical or horizontal line, avoid division by zero
	if path_size_raw.x == 0: path_size_raw.x = 1
	if path_size_raw.y == 0: path_size_raw.y = 1

	# Step 3: Calculate scale and offset to fit the container
	# Define a target area with padding
	var target_area = area_size - Vector2(PADDING * 2, PADDING * 2)
	
	# Find the best scale for each axis
	var scale_x = target_area.x / path_size_raw.x
	var scale_y = target_area.y / path_size_raw.y
	
	# We want to keep the aspect ratio uniform, so we pick the *smallest* scale factor
	# This ensures the entire path fits within both dimensions.
	var final_scale = min(scale_x, scale_y)
	
	# Calculate the shift to move the path's top-left (min_pos) to the padded origin
	# and then center the scaled path inside the container.
	var total_scaled_size = path_size_raw * final_scale
	var centering_offset = (target_area - total_scaled_size) / 2.0
	var shift = (min_pos * -1) * final_scale + Vector2(PADDING, PADDING) + centering_offset
	
	# Apply transformation to generate scaled points
	var scaled_points = PackedVector2Array()
	for point in raw_points:
		var new_point = (point * final_scale) + shift
		scaled_points.append(new_point)

	# Step 4: Populate the Line2D and add Arrows
	path_line.points = scaled_points
	
	# Clear previous arrows
	for child in arrow_container.get_children():
		child.queue_free()
		
	# Add an arrow for each step
	for i in range(0, directions.size()):
		var start_point = scaled_points[i]
		var end_point = scaled_points[i+1]
		
		# Instance the arrow
		var arrow = ARROW_SCENE.instance()
		arrow_container.add_child(arrow)
		
		# Position the arrow along the segment
		arrow.position = start_point.linear_interpolate(end_point, ARROW_PLACEMENT_RATIO)
		
		# Rotate the arrow to point from start to end
		arrow.look_at(end_point)
		
		# You can optionally scale the arrow image relative to the path scaling
		# arrow.scale = Vector2(0.2, 0.2) # This overrides the scene scale
