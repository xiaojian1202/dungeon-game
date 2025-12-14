extends CharacterBody2D
class_name Player

# Player script for dungeon crawler
# Handles movement (WASD + Dash), combat, and stats

var speed := 200

# Bullet scene reference - set this in the editor or via code
@export var bullet_scene: PackedScene

func _ready():
	# Load bullet scene if not set in editor
	if not bullet_scene:
		bullet_scene = load("res://Weapons/Bullet.tscn")

func _physics_process(delta):
	# Get input direction and normalize for diagonal movement
	var input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * speed
	move_and_slide()

	_rotate_weapon_holder_to_mouse()
	_handle_shooting()

func _rotate_weapon_holder_to_mouse():
	var weapon_holder := $WeaponHolder
	if weapon_holder:
		var mouse_pos = get_global_mouse_position()
		var to_mouse = mouse_pos - weapon_holder.global_position
		weapon_holder.rotation = to_mouse.angle()

func _handle_shooting():
	# Check for shoot input (left mouse button or "shoot" action)
	if Input.is_action_just_pressed("shoot"):
		_shoot()

func _shoot():
	if not bullet_scene:
		print("ERROR: bullet_scene is null!")
		return
	
	var weapon_holder := $WeaponHolder
	if not weapon_holder:
		print("ERROR: WeaponHolder not found!")
		return
	
	# Instantiate bullet
	var bullet = bullet_scene.instantiate()
	
	# Add bullet to scene tree - use get_tree().root or get_parent() depending on scene structure
	var parent_node = get_tree().current_scene
	if not parent_node:
		parent_node = get_tree().root.get_child(get_tree().root.get_child_count() - 1)
	parent_node.add_child(bullet)
	
	# Set bullet position slightly forward from weapon holder to avoid immediate collision
	var spawn_offset = Vector2.RIGHT.rotated(weapon_holder.rotation) * 20.0  # 20 pixels forward
	bullet.global_position = weapon_holder.global_position + spawn_offset
	
	# Set bullet rotation to match weapon holder's rotation
	bullet.rotation = weapon_holder.rotation
	
	# Set bullet direction based on rotation (forward direction)
	bullet.direction = Vector2.RIGHT.rotated(weapon_holder.rotation)
	
	print("Bullet spawned at: ", bullet.global_position, " with direction: ", bullet.direction)
