extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


@onready var camera = get_viewport().get_camera_3d()

func _physics_process(delta):
	var mouse_position = get_viewport().get_mouse_position()

# Cast a ray from the camera through the mouse
	var ray_origin = camera.project_ray_origin(mouse_position)
	var ray_direction = camera.project_ray_normal(mouse_position)

	var ray_length = 1000.0
	var ray_end = ray_origin + ray_direction * ray_length

	var space_state = get_world_3d().direct_space_state

	var query = PhysicsRayQueryParameters3D.create(
	ray_origin,
	ray_end
	)

	var result = space_state.intersect_ray(query)

	if result:
		var target_position = result.position

		# Keep rotation on the Y axis only
		target_position.y = global_position.y

		# Rotate toward the mouse
		look_at(target_position, Vector3.UP)
