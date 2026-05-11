extends CanvasLayer

@onready var score_label = $Score
@onready var lives = [
	$Lives/Life1,
	$Lives/Life2,
	$Lives/Life3,
	$Lives/Life4,
	$Lives/Life5
]
@onready var player = get_tree().get_first_node_in_group("Player")

func _ready():
	# Connect score updates
	ScoreManager.score_changed.connect(update_score)
	# Connect player lives updates
	if player.has_signal("lives_changed"):
		player.lives_changed.connect(update_lives)
	else:
		push_warning("Player script missing 'lives_changed' signal.")
	# Initialize HUD values
	update_score(ScoreManager.score)
	update_lives(player.lives)

func update_score(value):
	score_label.text = str(value)

func update_lives(current_lives):
	for i in range(lives.size()):
		lives[i].visible = i < current_lives
