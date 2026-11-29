var varVx = /*camera_get_view_x(view_camera[0])*/ 0
var varVy = /*camera_get_view_y(view_camera[0]) +*/ 0
var varVWidth = camera_get_view_width(view_camera[0])
var varVHeight = camera_get_view_height(view_camera[0])

if instance_exists(objPlayerSmall)
{
	if objPlayerSmall.varMenuOpened = true
	{
		draw_sprite(sprMenu, 0, varVx+435, varVy+225)
		draw_sprite(sprRustyBatUI, 0, varVx+240, varVy+120)
		draw_sprite(sprRustySlingShotUI, 0, varVx+470, varVy+120)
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
		draw_text(varVx+513, varVy+338, "10")
		draw_text(varVx+283, varVy+338, "10")
		
	}
}