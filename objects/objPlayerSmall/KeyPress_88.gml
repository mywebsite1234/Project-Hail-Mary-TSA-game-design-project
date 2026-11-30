if varHasBat = true
{
	if varAttacking = false
	{
		image_speed = 1
		varAttacking = true
	}
}

if varHasSlingShot = true and varCanShoot = true
{
	if objGame.varBallAmount > 0 and objGame.varSlingShotLevel = 1
	{
		image_speed = 1
		if instance_exists(objEnemy) or instance_exists(objEnemyRunner)
		{
			var varNearestEnemy = instance_nearest(x,y, objEnemyParent)
			var varRange = point_distance(x,y, varNearestEnemy.x, varNearestEnemy.y)
		
			if varRange < 600
			{
				if instance_exists(varNearestEnemy)
				{
					var varPlayerAttack = instance_create_layer(objPlayerSmall.x, objPlayerSmall.y, "PlayerLayer", objRustyBall)
					varPlayerAttack.direction = point_direction(self.x,self.y, varNearestEnemy.x, varNearestEnemy.y)
					varPlayerAttack.image_angle = varPlayerAttack.direction
					objGame.varBallAmount--
					varCanShoot = false
					alarm_set(5, 30)
				}
			}
			else
			{
				if instance_exists(varNearestEnemy)
				{
					var varPlayerAttack = instance_create_layer(objPlayerSmall.x, objPlayerSmall.y, "PlayerLayer", objRustyBall)
					varPlayerAttack.direction = objPlayerSmall.direction
					varPlayerAttack.image_angle = varPlayerAttack.direction
					objGame.varBallAmount--
					varCanShoot = false
					alarm_set(5, 30)
				}
			}
		}
	}
	
	//for woodenball
	if objGame.varBallAmount > 0 and objGame.varSlingShotLevel = 2
	{
		if instance_exists(objEnemy) or instance_exists(objEnemyRunner)
		{
			image_speed = 1
			var varNearestEnemy = instance_nearest(x,y, objEnemyParent)
			var varRange = point_distance(x,y, varNearestEnemy.x, varNearestEnemy.y)
		
			if varRange < 600
			{
				if instance_exists(varNearestEnemy)
				{
					var varPlayerAttack = instance_create_layer(objPlayerSmall.x, objPlayerSmall.y, "PlayerLayer", objWoodenBall)
					varPlayerAttack.direction = point_direction(self.x,self.y, varNearestEnemy.x, varNearestEnemy.y)
					varPlayerAttack.image_angle = varPlayerAttack.direction
					objGame.varBallAmount--
					alarm_set(5, 30)
					varCanShoot = false
				}
			}
			else
			{
				if instance_exists(varNearestEnemy)
				{
					var varPlayerAttack = instance_create_layer(objPlayerSmall.x, objPlayerSmall.y, "PlayerLayer", objWoodenBall)
					varPlayerAttack.direction = objPlayerSmall.direction
					varPlayerAttack.image_angle = varPlayerAttack.direction
					objGame.varBallAmount--
					varCanShoot = false
					alarm_set(5, 30)
				}
			}
		}
	}
}