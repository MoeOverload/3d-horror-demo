extends CharacterBody3D
@onready var attack_cooldown = $"./attack_cooldown"
var can_attack = true
@onready var animation_player: AnimationPlayer = $zombieModel/Zombie_Nurse/AnimationPlayer
@export var speed: float = 2.0
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var target_player: CharacterBody3D = get_tree().get_first_node_in_group("player")
@onready var current_state = state.IDLE
var target_dist
const NAVIGATION_TARGET_UPDATE_DISTANCE: float = 0.75
var last_navigation_target: Vector3
var navigation_target_is_set := false
var traversing_navigation_link := false
var navigation_link_exit_position: Vector3
#states
enum state{
	IDLE,
	CHASE,
	ATTACK,
	HURT,
	DEATH,
}

func _ready():
	navigation_agent.link_reached.connect(_on_navigation_agent_link_reached)
	

func _physics_process(delta: float) -> void:

	check_target_dist()
	match current_state:
		state.IDLE:
			handle_idle(delta)
		state.CHASE:
			handle_chase(delta)
		state.ATTACK:
			handle_attack(delta)
		state.HURT:
			handle_hurt(delta)
		state.DEATH:
			handle_death(delta)
	move_and_slide()
	if traversing_navigation_link and global_position.distance_to(navigation_link_exit_position) <= 0.4:
		traversing_navigation_link = false
		navigation_target_is_set = false
		

		
		

func handle_idle(delta):
	velocity= Vector3.ZERO
	animation_player.play("Idle")
	if target_player == null:
		return
	current_state = state.CHASE

func handle_chase(delta):
	speed = 4.0
	animation_player.play("Run")
	if target_player != null:
		var player_position: Vector3 = target_player.global_position
		var target_moved_far_enough := not navigation_target_is_set or last_navigation_target.distance_squared_to(player_position) >= NAVIGATION_TARGET_UPDATE_DISTANCE * NAVIGATION_TARGET_UPDATE_DISTANCE
		if not traversing_navigation_link and target_moved_far_enough:
			navigation_agent.target_position = player_position
			last_navigation_target = player_position
			navigation_target_is_set = true
	else:
		current_state = state.IDLE
	
	if navigation_agent.is_navigation_finished():
		return
	var next_position = navigation_agent.get_next_path_position()
	var direction = (next_position - global_position).normalized()
	direction.y = 0

	if direction.length() < 0.1:
		return

	direction = direction.normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z *speed
		

	if direction.length() > 0.1:
		var target_direction = Vector3(direction.x, 0, direction.z)

		if target_direction.length() > 0.1:
			rotation.y = atan2(-target_direction.x, -target_direction.z)

func _on_navigation_agent_link_reached(details: Dictionary) -> void:
	if details.has("link_exit_position"):
		navigation_link_exit_position = details["link_exit_position"]
		traversing_navigation_link = true
	
	if target_dist <= 2.0:
		current_state = state.ATTACK
		animation_player.play("Attack")
		attack_cooldown.start()
		can_attack = false
	else:
		current_state = state.CHASE


func handle_attack(delta):
	pass
	
	


		

func handle_hurt(delta):
	pass

func handle_death(delta):
	pass




func _on_attack_cooldown_timeout() -> void:
	can_attack = true

func check_target_dist():
	target_dist = target_player.global_position - global_position
