extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
#hi guys i only use java im s sadge 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Stats: \tHealth- %d \tDamage: %d \tExperience: %d" % [Number.HP, Number.atk, Number.exp]
