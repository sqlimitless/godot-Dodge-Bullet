extends CanvasLayer

var score = 0
var score_label: Label
var hp_label: Label
var gameover_label: Label
var restart_label: Label
var is_gameover = false
var hp_bar: ProgressBar

func _ready() -> void:
	score_label = $HBoxContainer/ScoreLabel
	gameover_label = $VBoxContainer/GameOverLabel
	restart_label = $VBoxContainer/RestartLabel
	hp_bar = $HBoxContainer/HPBar
	gameover_label.visible = false
	restart_label.visible = false

func _process(_delta: float) -> void:
	var player = get_parent().get_node_or_null("Player")
	if player:
		hp_bar.value = player.hp
	else:
		hp_bar.value = 0
		if not is_gameover:
			show_gameover()

func _input(event: InputEvent) -> void:
	if is_gameover and event is InputEventKey and event.pressed and event.keycode == KEY_R:
		get_tree().reload_current_scene()

func show_gameover() -> void:
	is_gameover = true
	gameover_label.visible = true
	restart_label.visible = true

func add_score(amount: int) -> void:
	score += amount
	score_label.text = "Score: " + str(score)
