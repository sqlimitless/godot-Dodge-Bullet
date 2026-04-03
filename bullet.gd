extends Area2D

var speed = 800
var direction = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _draw() -> void:
	draw_circle(Vector2.ZERO, 10, Color.RED)
