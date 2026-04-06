extends CharacterBody2D

var speed = 600
var bullet_scene = preload("res://Enemy/enemy_bullet.tscn")
var player = null
var target_point = Vector2.ZERO

func _ready() -> void:
	player = get_parent().get_node("Player")
	pick_new_target()

func _physics_process(delta: float) -> void:
	var distance = position.distance_to(target_point)
	
	if distance < 10:
		pick_new_target()
	
	var direction = (target_point - position).normalized()
	velocity = direction * speed
	move_and_slide()


func _draw() -> void:
	draw_circle(Vector2.ZERO, 30, Color.BLUE)

func pick_new_target() -> void:
	var screen_size = get_viewport_rect().size
	var margin = 50
	target_point = Vector2(
		randf_range(margin, screen_size.x - margin),
		randf_range(margin, screen_size.y - margin)
	)

func shoot() -> void:
	if not is_instance_valid(player):
		return
	var bullet = bullet_scene.instantiate()
	bullet.position = position
	bullet.direction = (player.position - position).normalized()
	get_parent().add_child(bullet)

func _on_timer_timeout() -> void:
	shoot()
