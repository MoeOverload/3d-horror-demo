extends CharacterBody3D
@onready var attack_cooldown = $"./attack_cooldown"
var can_attack = true
@onready var animation_player: AnimationPlayer = $zombieModel/Zombie_Nurse/AnimationPlayer
@export var speed: float = 2.0
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D
@onready var player: CharacterBody3D = get_tree().get_first_node_in_group("player")
@onready var current_state = state.IDLE
#states
enum state{
	IDLE,
	CHASE,
	ATTACK,
	HURT,
	DEATH,
}

func _ready():
	pass
	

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
	if player == null:
		return
	current_state = state.CHASE

func handle_chase(delta):
	speed = 4.0
	animation_player.play("Run")
	if player != null:
		
		navigation_agent.target_position = player.global_position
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

func handle_attack(delta):
	pass
	
	


		

func handle_hurt(delta):
	pass

func handle_death(delta):
	pass

func _on_attack_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body = player
		if player != null and can_attack == true:
			current_state = state.ATTACK
			animation_player.play("Attack")
			attack_cooldown.start()
			can_attack = false


func _on_attack_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body = null
		current_state= state.CHASE


func _on_attack_cooldown_timeout() -> void:
	can_attack = true
