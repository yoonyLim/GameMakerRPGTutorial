// alarm 1 is used to trgger on damaged event

image_blend = c_white;

if (currentHealth <= 0)
{
    obj_player.AddExp(expValue);
    instance_destroy();
}