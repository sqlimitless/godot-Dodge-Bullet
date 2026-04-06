extends Area2D

var speed = 400
var direction = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	
	var screen_size = get_viewport_rect().size
	if position.x < 0 or position.x > screen_size.x or position.y < 0 or position.y > screen_size.y:
		queue_free()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 8, Color.YELLOW)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and is_instance_valid(body):
		body.take_damage(1)
		queue_free()
