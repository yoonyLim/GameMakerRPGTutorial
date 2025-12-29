if (alarm[1] < 0) // alarm is not set
{
    currentHealth -= other.playerDamageAmount;
    image_blend = c_red;
    
    knockbackX = sign(x - other.x);
    knockbackY = sign(y - other.y);
    
    alarm[1] = 20;
}