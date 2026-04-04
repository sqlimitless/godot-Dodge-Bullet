extends CharacterBody2D

var speed = 400
var hp = 5
var bullet_scene = preload("res://bullet.tscn")

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO

	input_vector.x = Input.get_axis("ui_left", "ui_right")
	input_vector.y = Input.get_axis("ui_up", "ui_down")

	input_vector = input_vector.normalized()

	velocity = input_vector * speed

	move_and_slide()

	var screen_size = get_viewport_rect().size
	position = position.clamp(Vector2.ZERO, screen_size)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		shoot()

func shoot() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.position = position
	bullet.direction = (get_global_mouse_position() - position).normalized()
	get_parent().add_child(bullet)

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		queue_free()

func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.name == "Enemy":
		take_damage(1)
