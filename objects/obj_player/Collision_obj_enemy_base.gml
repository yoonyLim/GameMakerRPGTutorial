if (alarm[0] < 0)
{
    currentHealth -= other.enemyDamageAmount;
    image_blend = c_red;
    alarm[0] = 60; // grace time for 60 FPS
    
    if (currentHealth <= 0)
    {
        room_restart();
    }
}