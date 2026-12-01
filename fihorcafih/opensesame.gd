extends Node3D


## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("e") and inside):
		Number.dolla+=1

var inside = false
signal a 

func getin(body: Node3D) -> void:
	inside = true
	
	


func getout(body: Node3D) -> void:
	inside = false;
