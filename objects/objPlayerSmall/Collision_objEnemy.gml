if varAttacking = true and self.image_index > 2
{
	if varCanDamage = true
	{
		other.varHealth-=100
		varCanDamage = false
		alarm_set (2, 60)
	}
}
