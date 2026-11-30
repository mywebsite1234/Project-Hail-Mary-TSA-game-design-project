
if varAttacking {
	instance_destroy(other)
} else {
	objGame.varLives--
	instance_destroy(other)
	varSpriteOverride = true
	sprite_index = sprVGetHit
	image_speed = 1
	alarm_set(3, 60)
}

if objGame.varLives == 0 {
	instance_change(objPlayerDead, true)
}