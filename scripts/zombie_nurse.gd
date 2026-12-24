extends CharacterBody3D
@onready var attack_cooldown = $"./attack_cooldown"
var can_attack = true
@onready var animation_player: AnimationPlayer = $zombieModel/Zombie_Nurse/AnimationPlayer
@export var speed: float = 2.0
@export var attack_range = 1.5
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var target_player: CharacterBody3D = get_tree().get_first_node_in_group("player")
@onready var current_state = state.IDLE
const NAVIGATION_TARGET_UPDATE_DISTANCE: float = 0.75
var last_navigation_target: Vector3
var navigation_target_is_set := false
#states
enum state{
	IDLE,
	CHASE,
	ATTACK,
	HURT,
	DEATH,
}

func _physics_process(delta: float) -> void:
	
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
		

		
		

func handle_idle(delta):
	velocity= Vector3.ZERO
	animation_player.play("Idle")
	if target_player == null:
		return
	current_state = state.CHASE

func handle_chase(delta):
	
	var distance_to_player = global_position.distance_to(target_player.global_position)
	speed = 4.0
	animation_player.play("Run")
	
	if distance_to_player <= attack_range:
		start_attack()
		return
	if target_player != null:
		var player_position: Vector3 = target_player.global_position
		var target_moved_far_enough := not navigation_target_is_set or last_navigation_target.distance_squared_to(player_position) >= NAVIGATION_TARGET_UPDATE_DISTANCE * NAVIGATION_TARGET_UPDATE_DISTANCE
		if target_moved_far_enough:
			navigation_agent.target_position = player_position
			last_navigation_target = player_position
			navigation_target_is_set = true
	else:
		current_state = state.IDLE
	
	if navigation_agent.is_navigation_finished():
		velocity.x = 0
		velocity.z = 0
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
	

	
func handle_attack(delta):
	pass
	
	


		

func handle_hurt(delta):
	pass

func handle_death(delta):
	pass



func start_attack():
	print("start attacking")
	if can_attack:
		current_state = state.ATTACK
		velocity.x = 0
		velocity.z = 0
		animation_player.play("Attack")
		attack_cooldown.start()

func _on_attack_cooldown_timeout() -> void:
	can_attack = true


	

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	
	
	if anim_name == "Attack":
		can_attack = false
		print("returning to chase")
		current_state = state.CHASE
