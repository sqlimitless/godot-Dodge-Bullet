extends CharacterBody2D

var speed = 400
var hp = 5
var bullet_scene = preload("res://Player/bullet.tscn")

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO

	input_vector.x = Input.get_axis("ui_left", "ui_right")
	input_vector.y = Input.get_axis("ui_up", "ui_down")

	input_vector = input_vector.normalized()

	velocity = input_vector * speed

	if input_vector != Vector2.ZERO:
		var target_rotation = input_vector.angle() + deg_to_rad(90)
		rotation = lerp_angle(rotation, target_rotation, 10 * delta)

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
		hp = 0
		play_destroy_animation()

func play_destroy_animation() -> void:
	$HitArea/CollisionPolygon2D.set_deferred("disabled", true)
	$CollisionPolygon2D.set_deferred("disabled", true)
	
	set_physics_process(false)

	var sprite = $Sprite2D
	for i in range(sprite.hframes):
		sprite.frame = i
		await get_tree().create_timer(0.1).timeout

	queue_free()

func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.name == "Enemy":
		take_damage(1)
