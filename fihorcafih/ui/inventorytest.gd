extends Control
var x = false;

func appear() -> void:
	
	if Input.is_action_just_pressed("inv"):
		print("cheese");
		if(visible):
			hide();
		if(not visible):
			show();
		
		


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hi it shows up");
	hide();

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
