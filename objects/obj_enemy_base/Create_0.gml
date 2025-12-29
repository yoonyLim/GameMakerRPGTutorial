currentHealth = maxHealth;

targetLocationX = x;
targetLocationY = y;

alarm[0] = 60; // alarm 0 set to trigger after 60 FPS

tilemapCollision = layer_tilemap_get_id("Tiles_Collision");

knockbackX = 0;
knockbackY = 0;