if instance_exists(objPlayerSmall)
{
	if sqrt(sqr(abs(objPlayerSmall.x - self.x)) + sqr(abs(objPlayerSmall.y - self.y))) <= 350
	{
		if alarm[0] <= 0
			{
			alarm_set(0, 1)
			}
		if sqrt(sqr(abs(objPlayerSmall.x - self.x)) + sqr(abs(objPlayerSmall.y - self.y))) <= 100
		{
			if alarm[0] <= 0 
			{
			alarm_set(0, 1)
			}

		}
	}
}

if self.varHealth <= 0
{
	instance_destroy(self)
	instance_create_layer(self.x, self.y-15, "ItemLayer", objArtemisJuice)
	objGame.varBallAmount+=2
}