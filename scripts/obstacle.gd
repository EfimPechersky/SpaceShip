extends Area2D
signal damaged

var angular_velocity: float = 1.0
var velocity: Vector2i = Vector2i(0,0)
var rng = RandomNumberGenerator.new()

@onready var shiparea = get_parent().get_parent().get_node("Player/ShipArea")

@onready var window = get_parent().get_window()
@onready var size = get_node("Asteroid").texture.get_size()

func _ready()-> void:
	print(shiparea)
	velocity = Vector2i(rng.randi_range(0,100), rng.randi_range(0,100))
	angular_velocity = rng.randf_range(0.1,0.5)

func _process(delta: float):
	global_position += velocity*delta*2
	rotation += angular_velocity*delta
	if global_position.x > (window.size.x - size.x/2):
		velocity.x *=-1
	if global_position.y > (window.size.y - size.y/2):
		velocity.y *=-1
	if global_position.y < size.y/2:
		velocity.y *=-1
	if global_position.x < size.x/2:
		velocity.x *=-1
		
	
		
	
	

func _on_area_entered(area:Area2D)->void:
	if area==shiparea:
		damaged.emit()
