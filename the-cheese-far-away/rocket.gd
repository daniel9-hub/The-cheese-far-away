extends RigidBody3D
@onready var neck = get_tree().current_scene.get_node("neck")			#$neck
@onready var neck2 = get_tree().current_scene.get_node("neck/neck2")			#$neck/neck2
@onready var player = get_tree().current_scene.get_node("player")
@onready var moon: Node3D = get_node("../moon")
@export var thrust :=30000000.0
@export var rotation_speed := 3.0
var close_to_moon
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var moon_distance = global_position.distance_to(moon.global_position)
	if moon_distance < 15000:
		close_to_moon = true
	else:
		close_to_moon = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta):
	if $"../neck/neck2/Camera3D".is_current():
		if Input.is_action_pressed("thrust"):
			apply_central_force(global_transform.basis.y * thrust)
		var input_rotation = Vector3.ZERO
		#roll
		if Input.is_action_pressed("roll_ccv"):
			input_rotation.y += 1
			print("roll_ccv")
			#neck.rotate_y(deg_to_rad(-1))
		if Input.is_action_pressed("roll_cv"):
			input_rotation.y -= 1
			print("roll_cv")
			#neck.rotate_y(deg_to_rad(1))
		#pitch
		if Input.is_action_pressed("pitch_f"):
			input_rotation.x -= 1
			print("pitch_f")
			#neck.rotate_x(deg_to_rad(1))
		if Input.is_action_pressed("pitch_b"):
			input_rotation.x += 1
			print("pitch_b")
			#neck.rotate_x(deg_to_rad(-1))
		if Input.is_action_pressed("yaw_l"):
			input_rotation.z += 1
			print("yaw_l")
			#$neck/neck2/Camera3D.rotation.z -= deg_to_rad(1)
		if Input.is_action_pressed("yaw_r"):
			input_rotation.z -= 1
			print("yaw_r")
			#$neck/neck2/Camera3D.rotation.z += deg_to_rad(1)
		if Input.is_action_just_pressed("exit"):
			player.global_position = global_position+Vector3(2,0,0)
			player.get_node("neck/Camera3D").make_current()
		angular_velocity = global_transform.basis * input_rotation * rotation_speed
		if not close_to_moon and is_instance_valid(moon):
			var moon_distance = global_position.distance_to(moon.global_position)
			if moon_distance < 15000 and close_to_moon == false:
				print("close")
				#neck.rotation = Vector3(0,0,PI)
				gravity_scale = 1.5
				close_to_moon = true
				get_tree().change_scene_to_file("res://moon_test_3.tscn")
				return
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		$"../neck/neck2/Camera3D".make_current()
		pass
func _input(event:InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	#if Input.MOUSE_MODE_CAPTURED:
		#if event is InputEventMouseMotion:
			#neck2.rotate_x(-event.relative.y*0.002)
			#neck.rotate_y(-event.relative.x*0.002)
			#neck.rotate_z(-event.relative.x*0.001)
			#if neck.rotation_degrees.x > 90:
				#neck.rotation_degrees.x = 90
			#elif neck.rotation_degrees.x < -90:
				#neck.rotation_degrees.x = -90
