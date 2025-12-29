inputX = keyboard_check(ord("D")) - keyboard_check(ord("A"));
inputY = keyboard_check(ord("S")) - keyboard_check(ord("W"));

move_and_collide(inputX * moveSpeed, inputY * moveSpeed, tilemapCollision, undefined, undefined, undefined, moveSpeed, moveSpeed);

if (inputX != 0 || inputY != 0)
{
    if (inputY > 0)
    {
        sprite_index = spr_player_walk_down;
    }
    else if  (inputY < 0)
    {
        sprite_index = spr_player_walk_up;
    }
    else if (inputX > 0)
    {
        sprite_index = spr_player_walk_right;
    }
    else
    {
        sprite_index = spr_player_walk_left;
    }
    
    facingDirection = point_direction(0, 0, inputX, inputY);
}
else // when no input is present; gotta check for each condition to prevent unwanted default idle animation
{
    if (sprite_index == spr_player_walk_down)
    {
        sprite_index = spr_player_idle_down;
    }
    else if (sprite_index == spr_player_walk_up)
    {
        sprite_index = spr_player_idle_up;
    }
    else if (sprite_index == spr_player_walk_right)
    {
        sprite_index = spr_player_idle_right;
    }
    else if (sprite_index == spr_player_walk_left)
    {
        sprite_index = spr_player_idle_left;
    }
}

if (keyboard_check_pressed(vk_space))
{
    playerAttackInstance = instance_create_depth(x, y, depth, obj_player_attack);
    playerAttackInstance.image_angle = facingDirection;
    playerAttackInstance.playerDamageAmount *= multiplicativeDamageAmount;
}