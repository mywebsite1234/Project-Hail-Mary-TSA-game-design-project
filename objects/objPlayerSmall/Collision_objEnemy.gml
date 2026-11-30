if varAttacking = true and self.image_index > 2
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
