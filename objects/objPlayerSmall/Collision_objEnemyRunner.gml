if varAttacking = false
{
	if varCanGetHit = true
	{
		objGame.varLives--
		varCanGetHit = false
		alarm_set(1, 45)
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
		if objGame.varBatLevel = 1
		{
			other.varHealth-=100
			varCanDamage = false
			alarm_set (2, 60)
		}
		
		if objGame.varBatLevel = 2
		{
			other.varHealth-=125
			varCanDamage = false
			alarm_set (2, 60)
		}
		
	}
	
}