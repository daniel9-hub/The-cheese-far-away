extends RigidBody3D

@export var thrust := 120000.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta):
	if Input.is_action_pressed("thrust"):
		apply_central_force(global_transform.basis.y * thrust)


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		$neck/Camera3D.make_current()
