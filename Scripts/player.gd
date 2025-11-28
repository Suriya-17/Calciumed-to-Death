extends CharacterBody2D


const SPEED = 120.0
const JUMP_VELOCITY = -350.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

const BONE_SCENE = preload("res://Scenes/Props/bones.tscn") 
const NUM_BONES = 1
@export var respawn_point: Vector2 = Vector2(100, 200)
@onready var death_sfx: AudioStreamPlayer2D = $Death_SFX

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	
	var direction := Input.get_axis("move_left", "move_right")
	
	#Flippin the Sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	#Changing animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("walk")
	else:
		animated_sprite.play("jump")

	
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
func die_and_respawn(death_position: Vector2):
	
	#Spawn the bone pile at the death location
	death_sfx.play()
	_spawn_bone_pile(death_position)
	
	#Determine the marked respawn point
	var new_respawn_point = Vector2.ZERO
	var level = get_parent()
	
	
	if level != null and level.has_node("Respawn_Point"):
		var respawn_marker = level.get_node("Respawn_Point")
		new_respawn_point = respawn_marker.global_position
	else:
		# Fallback to original spawn location if the marker is not there
		push_error("Respawn Marker 'Respawn_Point' not found in the current Level scene. Using (0, 0).")
		new_respawn_point = Vector2.ZERO
		
	#Reset the state
	
	
	velocity = Vector2.ZERO 
	
	
	global_position = new_respawn_point 
	
	
	
	print("Player died at %s and respawned at %s. Bone spawned!" % [death_position, new_respawn_point])


func _spawn_bone_pile(death_position: Vector2):
	
	var parent_node = get_parent() 

	if parent_node == null:
		push_error("Player is not in the scene tree, cannot spawn bones!")
		return
	
	
	var bone_height_offset = 7.0 
	var vertical_stack_start = 30.0 

	for i in range(NUM_BONES):
		var bone = BONE_SCENE.instantiate()
		
		
		var stack_y = death_position.y - vertical_stack_start - (i * bone_height_offset)
		bone.global_position = Vector2(death_position.x, stack_y)
		
		
		bone.angular_velocity = 0.0
		bone.linear_velocity = Vector2.ZERO
		
		
		parent_node.add_child(bone)
