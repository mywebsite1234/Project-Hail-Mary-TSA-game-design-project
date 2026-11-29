
/*global.bat_pickup = true
varZPressed = true
*/

if varCanPickupBat = true
{
	varHasBat = true
	objGame.varUnlockedBat = true
	varZPressed = true
	instance_destroy(objRustyBat)
	if varHasSlingShot = true
	{
		varHasSlingShot = false
	}
}

if varCanPickupSling = true
{
	instance_destroy(objRustySlingShot)
	objGame.varUnlockedSling = true
	varHasSlingShot = true
	if varHasBat = true
	{
		varHasBat = false
	}
}