extends Node3D

# Define terrain types as an enum
enum TerrainType { GRASS, FOREST, MOUNTAIN, WATER, DESERT }


#  Export variables - they will appear in the Inspector
@export var grid_width: int = 3
@export var grid_height: int = 3
@export var hex_size: float = 2.0


# Color mapping for terrain types
var terrain_colors = {
	TerrainType.GRASS: Color(0.2, 0.8, 0.2),  # Green
	TerrainType.FOREST: Color(0.1, 0.5, 0.1), # Darkgreen
	TerrainType.MOUNTAIN: Color(0.8, 0.8, 0.8), # LightGray
	TerrainType.WATER: Color(0.2, 0.5, 0.9), # Blue
	TerrainType.DESERT: Color(0.9, 0.8, 0.2), # Yellow
}

var hex_grid = [] # Array to keep track of each hex
var hex_meshes = [] # 2D array to store references to the MeshInstance3D nodes


func initialize_hex_grid():
	hex_grid.clear()

	for y in range(grid_height):
		var row = []
		var mesh_row = []
		for x in range(grid_width):
			var random_terrain = randi() % TerrainType.size()
			row.append(random_terrain)
			var color = terrain_colors[random_terrain]
			print("Random terrain: ", random_terrain)
			# print("Terrain type: ", TerrainType[random_terrain])

			var mesh_instance = create_hex_at_position(x, y, color)
			mesh_row.append(mesh_instance)

		hex_grid.append(row)
		hex_meshes.append(mesh_row)

	print(hex_grid)


# Get the terrain type at a specific grid position
func get_hex_terrain(grid_x: int, grid_y: int) -> int:
	# check if position is valid
	if grid_x < 0 or grid_x >= grid_width or grid_y < 0 or grid_y >= grid_height:
		return -1 # Return -1 is out of bounds

	return hex_grid[grid_y][grid_x]


#  Set the terrain type at a specific grid position
func set_hex_terrain(grid_x: int, grid_y: int, terrain: int):
	if grid_x < 0 or grid_x >= grid_width or grid_y < 0 or grid_y >= grid_height:
		return

	hex_grid[grid_y][grid_x] = terrain

	var mesh_instance = hex_meshes[grid_y][grid_x]
	var new_color = terrain_colors[terrain]

	var material = StandardMaterial3D.new()
	material.albedo_color = new_color
	mesh_instance.set_surface_override_material(0, material)

	print("Upstated hex at (", grid_x, ", ", grid_y, ") to terrain: ", terrain)

	pass

func _ready():
	initialize_hex_grid()

	print("The mountain terrain: ", TerrainType.GRASS)

	# Test: Get terrain at position (1, 1)
	var terrain = get_hex_terrain(1, 1)
	print("Terrain at (1,1): ", terrain)
	
	# Test: Set new terrain and update color
	set_hex_terrain(1, 1, TerrainType.MOUNTAIN)
	set_hex_terrain(0, 0, TerrainType.MOUNTAIN)
	set_hex_terrain(0, 1, TerrainType.MOUNTAIN)
	print("Changed (1,1) to MOUNTAIN")


func create_hex_at_position(grid_x: int, grid_y: int, color: Color) -> MeshInstance3D:

	var static_body = StaticBody3D.new()
	# Create a MeshInstance3D node
	var mesh_instance = MeshInstance3D.new()
	var mesh = ArrayMesh.new()

	# Create vertices for a hexagon
	var vertices = []

	# Create 6 corners vertices
	for i in range(6):
		var angle = (PI / 3) * i + (PI / 6) # 60 degrees between each point
		var x = cos(angle) * hex_size
		var z = sin(angle) * hex_size
		vertices.append(Vector3(x, 0, z))

	# Add center vertex
	vertices.append(Vector3(0, 0, 0))


	# Create indices (Triangles)
	var indices = []
	var center_index = 6


	# Create 6 triangles from center to each edge
	for i in range(6):
		var next_i = (i + 1) % 6
		indices.append(center_index)
		indices.append(i)
		indices.append(next_i)
		


	# Pack the arrays (Godot requires packed arrays)
	var arrays = []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = PackedVector3Array(vertices)
	arrays[Mesh.ARRAY_INDEX] = PackedInt32Array(indices)


	# Add surface to the mesh
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)

	# Assign mesh to MeshInstance3D
	mesh_instance.mesh = mesh

	var pos_x = grid_x * sqrt(3) * hex_size

	# offset every odd row
	if grid_y % 2 == 1:
		pos_x += 0.5 * sqrt(3) * hex_size

	var pos_z = grid_y * 1.5 * hex_size
	
	# mesh_instance.position = Vector3(pos_x, 0, pos_z)
	mesh_instance.position = Vector3(0, 0, 0)

	# Apply material
	var material = StandardMaterial3D.new()
	material.albedo_color = color
	mesh_instance.set_surface_override_material(0, material)

	static_body.add_child(mesh_instance)

	# Add Meshinstance3D to the scene 
	# add_child(mesh_instance)

	var collision_shape = CollisionShape3D.new()
	var box_shape = BoxShape3D.new()
	box_shape.size = Vector3(hex_size * 1.5, 0.5, hex_size * 1.5)

	collision_shape.shape = box_shape
	static_body.add_child(collision_shape)

	static_body.position = Vector3(pos_x, 0, pos_z)

	add_child(static_body)
	return mesh_instance	
	


func _input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var mouse_pos = get_viewport().get_mouse_position()
			
			# Get ray origin (camera position)
			var ray_start_pos = get_node("GameCamera").project_ray_origin(mouse_pos)
			
			# Get ray direction (where the camera is looking through the mouse)
			var ray_direction = get_node("GameCamera").project_ray_normal(mouse_pos)
			
			# Calculate the end point: start + direction * distance
			# Use a large distance (1000) to make sure we can hit anything
			var ray_end_pos = ray_start_pos + ray_direction * 1000
			
			# Create the ray query with FROM and TO positions
			var ray_query = PhysicsRayQueryParameters3D.create(
				ray_start_pos, 
				ray_end_pos
			)
			
			# Perform the raycast
			var result = get_world_3d().direct_space_state.intersect_ray(ray_query)
			
			if result.is_empty():
				print("Nothing hit")
			else:
				print("Hit something!")
				# TODO: Now we need to figure out which hex was hit
		
