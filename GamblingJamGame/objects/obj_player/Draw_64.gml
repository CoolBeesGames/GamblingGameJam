for (i=0; i < maxHealth; i++)
{
	var heartSprite = spr_heart;
	if i > currentHealth
	{
		heartSprite = spr_heart_Damaged
	}
	draw_sprite(heartSprite, 0, 10 + i*74, 10)
}