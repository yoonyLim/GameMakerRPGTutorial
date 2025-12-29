// if damaged so that the alarm1 is set
if (alarm[1] > 0)
{
    targetLocationX = x + knockbackX;
    targetLocationY = y + knockbackY;
}

inputX = clamp(targetLocationX - x, -1, 1);
inputY = clamp(targetLocationY - y, -1, 1);

move_and_collide(inputX * movementSpeed, inputY * movementSpeed, [tilemapCollision, obj_enemy_base], undefined, undefined, undefined, movementSpeed, movementSpeed);