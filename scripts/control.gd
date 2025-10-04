extends Node2D
var speed: float = 0
var max_speed: float = 500

@onready var sprite:Sprite2D = get_node("ShipArea/ShipSprite/Sprite2D")
@onready var flame:Sprite2D = get_node("ShipArea/ShipSprite/Flame")

func _ready()->void:
	flame.visible=false;

func change_flame()->void:
	if speed==0:
		flame.visible=false;
	else:
		flame.visible=true;
		var s = remap(speed, 0, max_speed, 1.0, 3.0);
		flame.scale = Vector2(s,s);
		flame.offset.y=(s-1)*flame.texture.get_size().y/10
		
func _process(delta: float) -> void:
	var label:Label = get_node("ShipArea/ShipSprite/PositionLabel")
	label.text = "Position %v" % position
	if Input.is_action_pressed("ui_left"):
		rotation -= 0.1
	if Input.is_action_pressed("ui_right"):
		rotation += 0.1
	if Input.is_action_pressed("ui_up"):
		speed+=5
		if speed >= max_speed:
			speed = max_speed
		change_flame()
	if Input.is_action_pressed("ui_down"):
		speed-=5
		if speed <= 0:
			speed = 0
		change_flame()
	var x = 0.1 * cos(rotation+PI/2)
	var y = 0.1 * sin(rotation+PI/2)
	position += speed*delta * Vector2(x,y).normalized()



func damage():
	sprite.visible = false
	
	
