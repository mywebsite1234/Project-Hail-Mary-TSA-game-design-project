if place_meeting(x+self.hspeed, y, objEnemyTurnAround)
{
	self.hspeed = self.hspeed*-1
	self.image_xscale = self.image_xscale*-1
}

if self.varHealth <= 0
{
	instance_destroy(self)
}