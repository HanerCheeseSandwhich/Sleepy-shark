extends CharacterBody2D
class_name player



const SPEED = 200.0
const JUMP_VELOCITY = -700.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var took_damage = false
func respawn():
	self.global_position = Vector2(326, 471)
	took_damage = false



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
		for i in get_slide_collision_count():
			var collision = get_slide_collision(i)
			
			if collision.get_collider().name == "sea_urchin_spikes": 
				if took_damage == false:
					took_damage = true
					respawn()
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	var isleft = velocity.x < 0
	$AnimatedSprite2D.flip_h = isleft
	if (velocity.x > 1 || velocity.x < -1):
		animated_sprite_2d.animation = "meow"
	
	
