extends Node2D

@onready var timer = $Timer
@onready var words = []
@onready var numberOfWords = 100
@onready var destroyedWord = null
var word_list: Array = ["hello", "world", "cat", "town", "godot"]

@onready var frontWord = null
@onready var frontWordIndex = 0

func update_labels():
	print("hi")
	
	if words:
	
		$CurrentWord.text = frontWord.substr(frontWordIndex)
		$WordsLabel.text = ""
		print(words)
		for c in words:
			$WordsLabel.text += c + " "
	else:
		$CurrentWord.text = ""
		$WordsLabel.text = ""

func destroy_word():
	destroyedWord = words.pop_front()
	if words:
		frontWord = words[0]
	update_labels()
	frontWordIndex = 0
	
func rand_pos() -> Array:
	# Returns an x,y list where the x is randomized of the size
	# of the x viewport and y is constant
	var viewport_size = get_viewport().get_visible_rect().size
	randomize()
	var x = randf_range(0, viewport_size.x)
	var y = 5
	return [x,y]
	
func spawn_word() -> void:
	var randPos = rand_pos()
	var enemy = Enemy.new_enemy(frontWord, 50.0, len(frontWord), randPos)
	add_child(enemy)

func _on_timer_timeout() -> void:
	words.append(word_list.pick_random())
	if (words):
		frontWord = words[0]
	spawn_word()
	update_labels()
	numberOfWords -= 1

func _process(delta: float) -> void:
	if (numberOfWords <= 0):
		timer.stop()
	if (words):
		if (frontWordIndex + 1 > len(frontWord)):
			destroy_word()

func _input(event):
	# Check if the event is a keyboard key press
	if event is InputEventKey and event.pressed:
		# Convert character to unicode and compare
		$Current.text = event.as_text()
		if words and event.unicode == frontWord[frontWordIndex].unicode_at(0):
			frontWordIndex += 1
			update_labels()
