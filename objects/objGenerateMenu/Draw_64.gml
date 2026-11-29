var varVx = /*camera_get_view_x(view_camera[0])*/ 0
var varVy = /*camera_get_view_y(view_camera[0]) +*/ 0
var varVWidth = camera_get_view_width(view_camera[0])
var varVHeight = camera_get_view_height(view_camera[0])
var varMouseX = device_mouse_x_to_gui(0)
var varMouseY = device_mouse_y_to_gui(0)

if instance_exists(objPlayerSmall)
{
	if objPlayerSmall.varMenuOpened = true
	{
		draw_sprite(sprMenu, 0, varVx+435, varVy+225)
		
		if varGUIBatLevel = 1
		{
			draw_sprite(sprRustyBatUI, 0, varVx+240, varVy+120)
		}
		if varGUIBatLevel = 2
		{
			draw_sprite(sprWoodenBatUI, 0, varVx+240, varVy+120)
		}
		
		if varGUISlingLevel = 1
		{
			draw_sprite(sprRustySlingShotUI, 0, varVx+470, varVy+120)
		}
		if varGUISlingLevel = 2
		{
			draw_sprite(sprWoodenSlingShotUI, 0, varVx+470, varVy+120)
		}
		
		draw_sprite(sprUpgradeGUI, 0, varVx+470, varVy+295)
		draw_sprite(sprUpgradeGUI, 0, varVx+240, varVy+295)
		draw_sprite(sprArtemisCoinBiggerUI, 0, varVx+545, varVy+335)
		draw_sprite(sprArtemisCoinBiggerUI, 0, varVx+315, varVy+335)
		draw_set_font(fnMenu)
		draw_set_colour(c_silver)
		draw_set_halign(fa_left)
		draw_set_valign(fa_top)
		draw_text(varVx+330, varVy+55, "Switch Weapon?")
		draw_set_font(fnUpgrade)
		draw_set_colour(c_lime)
		draw_text(varVx+493, varVy+297.5, "Upgrade")
		draw_text(varVx+263, varVy+297.5, "Upgrade")
		draw_set_colour(c_yellow)
		draw_text(varVx+513, varVy+338, string(varUpgradeAmountSling))
		draw_text(varVx+283, varVy+338, string(varUpgradeAmountBat))
		draw_rectangle(varVx+470, varVy+120, varVx+630, varVy+280, true)
		
		//Clickable buttons for GUI
		
		//first Upgrade button
		var varHoveringUpgrade = false
		if point_in_rectangle(varMouseX, varMouseY,varVx+470, varVy+295, varVx+630, varVy+335)
		{
			varHoveringUpgrade = true
		}
		
		if varHoveringUpgrade and mouse_check_button_pressed(mb_left)
		{
			if objGame.varCoinAmount >= varUpgradeAmountBat
			{
				objGame.varCoinAmount -=varUpgradeAmountBat
				varGUISlingLevel++
				objPlayerSmall.varMenuOpened = false
				objGame.varSlingShotLevel++
				varUpgradeAmountSling+=5
				
			}
		}
		//second Upgrade Button
		var varHoveringUpgrade2 = false
		if point_in_rectangle(varMouseX, varMouseY,varVx+240, varVy+295, varVx+400, varVy+335)
		{
			varHoveringUpgrade2 = true
		}
		
		if varHoveringUpgrade2 and mouse_check_button_pressed(mb_left)
		{
			if objGame.varCoinAmount >= varUpgradeAmountSling
			{
				objGame.varCoinAmount -=varUpgradeAmountSling
				varGUIBatLevel++
				objPlayerSmall.varMenuOpened = false
				objGame.varBatLevel++
				varUpgradeAmountBat+=5
				
			}
		}
		
		//Switch Weapon Buttons
		var varHoveringBat = false
		if point_in_rectangle(varMouseX, varMouseY,varVx+240, varVy+120, varVx+400, varVy+280)
		{
			varHoveringBat = true
		}
		
		if varHoveringBat and mouse_check_button_pressed(mb_left)
		{
			if objPlayerSmall.varHasSlingShot = true
			{
				objPlayerSmall.varHasSlingShot = false
				objPlayerSmall.varHasBat = true
			}
			else
			{
				objPlayerSmall.varHasBat = true
			}
			objPlayerSmall.varMenuOpened = false
		}
		
		var varHoveringSling = false
		if point_in_rectangle(varMouseX, varMouseY,varVx+470, varVy+120, varVx+630, varVy+280)
		{
			varHoveringSling = true
		}
		
		if varHoveringSling and mouse_check_button_pressed(mb_left)
		{
			if objPlayerSmall.varHasBat = true
			{
				objPlayerSmall.varHasSlingShot = true
				objPlayerSmall.varHasBat = false
			}
			else
			{
				objPlayerSmall.varHasSlingShot = true
			}
			objPlayerSmall.varMenuOpened = false
		}
		
	}
}