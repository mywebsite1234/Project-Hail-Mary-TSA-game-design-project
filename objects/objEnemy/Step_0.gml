if instance_exists(objPlayerSmall)
{
	if sqrt(sqr(abs(objPlayerSmall.x - self.x)) + sqr(abs(objPlayerSmall.y - self.y))) <= 300
	{
		if alarm[0] <= 0
			{
			alarm_set(0, 1)
			}
	}
}

if self.varHealth <= 0
{
	instance_destroy(self)
	instance_create_layer(self.x, self.y-15, "ItemLayer", objArtemisJuice)
	objGame.varBallAmount++
}