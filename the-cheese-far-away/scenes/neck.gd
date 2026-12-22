extends Node3D
@onready var rocket = get_tree().current_scene.get_node("rocket")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = rocket.global_position + Vector3(0,2,0)

func _input(event:InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			$neck2.rotate_x(-event.relative.y*0.002)
			rotate_y(-event.relative.x*0.002)
			#rotate_z(-event.relative.x*0.001)
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
