extends Area2D


@onready var death_sfx: AudioStreamPlayer2D = $Death_SFX

func _on_body_entered(body):
	
	if body is CharacterBody2D: 
		
		if body.has_method("die_and_respawn"):
			
			
			body.die_and_respawn(body.global_position)
