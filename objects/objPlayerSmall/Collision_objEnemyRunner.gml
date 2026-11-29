if varAttacking = false
{
	if varCanGetHit = true
	{
		objGame.varLives--
		varCanGetHit = false
		if objGame.varLives = 0
		{
			instance_change(objPlayerDead, true)
		}
		else
		{
			varSpriteOverride = true
			sprite_index = sprVGetHit
			image_speed = 1
			alarm_set(3, 60)
		}
	}
}
else if varAttacking = true and image_index > 2
{
	if varCanDamage = true
	{
		other.varHealth-=100
		varCanDamage = false
		alarm_set (2, 60)
	}
	
}