extends Node2D

var enemy_scene = preload("res://enemy.tscn")
var enemy_count = 3

func _ready() -> void:
	spawn_enemies()

func _draw() -> void:
	var screen_size = get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.1, 0.1, 0.2))

func spawn_enemies() -> void:
	var screen_size = get_viewport_rect().size
	for i in range(enemy_count):
		var enemy = enemy_scene.instantiate()
		enemy.position = Vector2(
			randf_range(100, screen_size.x - 100),
			randf_range(100, screen_size.y - 100)
		)
		add_child(enemy)
