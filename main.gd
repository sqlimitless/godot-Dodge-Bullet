extends Node2D

var enemy_scene = preload("res://Enemy/enemy.tscn")
var enemy_count = 3

func _ready() -> void:
	spawn_enemies()
	$SpawnTimer.timeout.connect(_on_spawn_timer_timeout)

func _draw() -> void:
	var screen_size = get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, screen_size), Color(0.0, 0.0, 0.0, 1.0))

func spawn_enemies() -> void:
	for i in range(enemy_count):
		spawn_one_enemy()

func spawn_one_enemy() -> void:
	var screen_size = get_viewport_rect().size
	var enemy = enemy_scene.instantiate()
	enemy.position = Vector2(
		randf_range(100, screen_size.x - 100),
		randf_range(100, screen_size.y - 100)
	)
	add_child(enemy)

func _on_spawn_timer_timeout() -> void:
	if get_node_or_null("Player"):
		spawn_one_enemy()
	else:
		$SpawnTimer.stop()
