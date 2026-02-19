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

func _on_timer_timeout() -> void:
	words.append(word_list.pick_random())
	if (words):
		frontWord = words[0]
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
