// alarm 0 is used to loop every 60 FPS to contnuously patrol or chase the player

if (instance_exists(obj_player) && distance_to_object(obj_player) < chasePlayerDistance)
{
    targetLocationX = obj_player.x;
    targetLocationY = obj_player.y;
}
else
{
    targetLocationX = random_range(xstart - 100, xstart + 100);
    targetLocationY = random_range(ystart - 100, ystart + 100);
}

alarm[0] = 60;