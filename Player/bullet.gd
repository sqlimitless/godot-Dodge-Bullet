extends Area2D

var speed = 800
var direction = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	
	var screen_size = get_viewport_rect().size
	if position.x < 0 or position.x > screen_size.x or position.y < 0 or position.y > screen_size.y:
		queue_free()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 10, Color.RED)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.name != "Player":
		body.queue_free()
		get_parent().get_node("UI").add_score(100)
		queue_free()
