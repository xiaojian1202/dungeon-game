extends CharacterBody2D
class_name Enemy

# Enemy script for dungeon crawler
# Handles enemy AI, movement, and combat behavior

enum State {
    IDLE,
    CHASE,
    ATTACK
}

@export var speed := 100
@export var chase_range := 200
@export var attack_range := 80
@export var attack_cooldown := 1.0 # Seconds

var player: Node2D = null
var state := State.IDLE
var attack_timer := 0.0

var velocity := Vector2.ZERO

# Area2D node for detection is assumed to be a child named "DetectionArea"
# Set its collision shape radius to chase_range in the editor or manually

func _ready():
    $DetectionArea.body_entered.connect(_on_detection_area_body_entered)
    $DetectionArea.body_exited.connect(_on_detection_area_body_exited)

func _physics_process(delta):
    _process_state(delta)
    move_and_slide()

func _process_state(delta):
    match state:
        State.IDLE:
            velocity = Vector2.ZERO
            # If player is detected (assigned), transition to CHASE if in range
            if player and global_position.distance_to(player.global_position) <= chase_range:
                state = State.CHASE

        State.CHASE:
            if player:
                var dist = global_position.distance_to(player.global_position)
                if dist <= attack_range:
                    state = State.ATTACK
                    attack_timer = 0.0
                    velocity = Vector2.ZERO
                elif dist <= chase_range:
                    velocity = (player.global_position - global_position).normalized() * speed
                else:
                    # Player left chase range
                    state = State.IDLE
                    player = null
                    velocity = Vector2.ZERO
            else:
                state = State.IDLE
                velocity = Vector2.ZERO

        State.ATTACK:
            velocity = Vector2.ZERO
            if player:
                var dist = global_position.distance_to(player.global_position)
                if dist > attack_range:
                    state = State.CHASE
                else:
                    attack_timer -= delta
                    if attack_timer <= 0.0:
                        _shoot_at_player()
                        attack_timer = attack_cooldown
            else:
                state = State.IDLE

func _on_detection_area_body_entered(body):
    if body.is_in_group("Player"):
        player = body

func _on_detection_area_body_exited(body):
    if body == player:
        player = null
        state = State.IDLE

func _shoot_at_player():
    # Shoot once at player (instantiate a bullet -- implementation depends on your project setup)
    # Example:
    if not player:
        return
    var bullet_scene = preload("res://Weapons/Bullet.tscn")
    var bullet = bullet_scene.instantiate()
    get_parent().add_child(bullet)
    bullet.global_position = global_position
    bullet.direction = (player.global_position - global_position).normalized()
    # Optionally, set other bullet properties like damage, etc.

