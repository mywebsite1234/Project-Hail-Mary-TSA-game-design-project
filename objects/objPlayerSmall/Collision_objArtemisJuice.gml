objGame.varJuiceAmount+=20

if objGame.varJuiceAmount > 100
{
	objGame.varJuiceAmount = 100
}
instance_destroy(other)