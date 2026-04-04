extends CanvasLayer

var score = 0
var score_label: Label
var hp_label: Label

func _ready() -> void:
	score_label = $ScoreLabel
	hp_label = $HPLabel

func _process(delta: float) -> void:
	var player = get_parent().get_node_or_null("Player")
	if player:
		hp_label.text = "HP: " + str(player.hp)
	else:
		hp_label.text = "HP: 0"

func add_score(amount: int) -> void:
	score += amount
	score_label.text = "Score: " + str(score)
