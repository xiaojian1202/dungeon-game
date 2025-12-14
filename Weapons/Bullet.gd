extends Area2D
class_name Bullet

# Bullet script for dungeon crawler
# Moves forward at fixed speed, detects collisions with enemies/walls, deals damage, and frees on impact

@export var speed := 500.0
@export var damage := 10

var direction := Vector2.RIGHT
var lifetime_timer: Timer

func _ready():
	# Connect to body_entered signal to detect collisions
	body_entered.connect(_on_body_entered)
	
	# Create and setup lifetime timer (2 seconds)
	lifetime_timer = Timer.new()
	lifetime_timer.wait_time = 2.0
	lifetime_timer.one_shot = true
	lifetime_timer.timeout.connect(queue_free)
	add_child(lifetime_timer)
	lifetime_timer.start()
	
	# Set collision layer/mask if needed (can be configured in editor)
	# Make sure collision detection is enabled

func _physics_process(delta):
	# Move bullet forward
	var movement = direction * speed * delta
	global_position += movement

func _on_body_entered(body: Node2D):
	# Check if the body is in the 'Enemy' group
	if body.is_in_group("Enemy"):
		# Deal damage to the enemy
		if body.has_method("take_damage"):
			body.take_damage(damage)
		# Destroy bullet on impact
		queue_free()
	# If it hits anything else (walls, etc.), also destroy it
	else:
		queue_free()
