extends CharacterBody3D

@onready var animation_player: AnimationPlayer = $zombieModel/Zombie_Nurse/AnimationPlayer
@export var speed: float = 2.0
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var player: CharacterBody3D = get_tree().get_first_node_in_group("player")

func _ready():
	await get_tree().physics_frame

	print("Navigation map: ", navigation_agent.get_navigation_map())
	print("Map iteration: ", NavigationServer3D.map_get_iteration_id(navigation_agent.get_navigation_map()))
	print("Path points: ", navigation_agent.get_current_navigation_path().size())
	animation_player.play("Idle")
	update_target()
func update_target():
	if player != null:
		navigation_agent.target_position = player.global_position
		await get_tree().physics_frame

		print("Path after target: ", navigation_agent.get_current_navigation_path().size())
	get_tree().create_timer(0.25).timeout.connect(update_target)
	print("Path points: ", navigation_agent.get_current_navigation_path().size())
func _physics_process(delta: float) -> void:
		

		
		if navigation_agent.is_navigation_finished():
			return
		var next_position = navigation_agent.get_next_path_position()
		var direction = next_position - global_position
		direction.y = 0

		if direction.length() < 0.1:
			return

		direction = direction.normalized()
		velocity.x = direction.x * speed
		velocity.z = direction.z *speed
		move_and_slide()

		if direction.length() > 0.1:
			var target_direction = Vector3(direction.x, 0, direction.z)

			if target_direction.length() > 0.1:
				rotation.y = atan2(-target_direction.x, -target_direction.z)
