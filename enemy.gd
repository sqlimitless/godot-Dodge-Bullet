extends CharacterBody2D

var speed = 150

func _physics_process(delta: float) -> void:
	move_and_slide()

func _draw() -> void:
	draw_circle(Vector2.ZERO, 30, Color.BLUE)
