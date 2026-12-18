extends Node3D
@onready var cheese = $cheese
@onready var rocket = get_parent()
var points: Array[Vector3] = []
var last_pos
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	last_pos = rocket.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("thrust"):
		spawn_ball()

func _physics_process(delta: float) -> void:
	var distance = rocket.global_position.distance_to(last_pos)
	if distance >= 0.35:
		points.push_front(rocket.global_position - Vector3(0,2,0))
		last_pos = rocket.global_position - Vector3(0,2,0)
		if points.size() > 500:
			points.pop_back()
	
	#generate_mesh()

func spawn_ball():
	var ball = MeshInstance3D.new()
	var sphere = SphereMesh.new()
	sphere.radius = 0.5
	sphere.height = 1
	ball.mesh = sphere
	ball.material_override = preload("res://cheese_material.tres")
	get_tree().current_scene.add_child(ball)
	ball.global_transform = global_transform
	print("ball")



#func generate_mesh():		# This func was generated with ai because it would take me way too long to make and when i was making this i found out that my aliexpress order is delayed by almost 2 weeks because the dumb seller didnt disclose that they would ship it 1 and a half weeks after i ordered it, even though their policy says they ship within 48-72 hours so my christmas gift wont come on christmas and if i also tried to write this code my laptop would probably not survive it
	#if points.size() < 2:
		#return
#
	#var vertices = PackedVector3Array()
	#var indices = PackedInt32Array() 
#
	#var sides = 16
	#var radius = 0.6
#
	#for i in range(points.size()):
		#var direction: Vector3
		#radius = randf_range(0.35, 0.65)
		#if i == 0:
			#direction = (points[0] - points[1]).normalized()
		#elif i == points.size() - 1:
			#direction = (points[i - 1] - points[i]).normalized()
		#else:
			#direction = (points[i - 1] - points[i + 1]).normalized()
#
		#var right = direction.cross(Vector3.UP).normalized()
#
		#if right.length() < 0.01:
			#right = direction.cross(Vector3.RIGHT).normalized()
#
		#var up = right.cross(direction).normalized()
#
		#for j in range(sides):
			#var angle = TAU * j / sides
#
			#var offset = (
				#right * cos(angle) +
				#up * sin(angle)
			#) * radius
#
			#vertices.append(
				#cheese.to_local(points[i] + offset)
			#)
#
	#for i in range(points.size() - 1):
		#for j in range(sides):
			#var a = i * sides + j
			#var b = i * sides + (j + 1) % sides
			#var c = (i + 1) * sides + j
			#var d = (i + 1) * sides + (j + 1) % sides
#
			#indices.append_array([a, c, b, b, c, d])
#
	#var arrays = []
	#arrays.resize(Mesh.ARRAY_MAX)
	#arrays[Mesh.ARRAY_VERTEX] = vertices
	#arrays[Mesh.ARRAY_INDEX] = indices
#
	#var mesh = ArrayMesh.new()
	#mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
#
	#cheese.mesh = mesh
	#cheese.material_override = preload("res://cheese_material.tres")
