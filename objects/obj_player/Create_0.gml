tilemapCollision = layer_tilemap_get_id("Tiles_Collision");

currentHealth = maxHealth;

function AddExp(expToAdd)
{
    playerExp += expToAdd;
    
    if (playerExp >= expThreshold) // leveled up
    {
        // level up process
        playerLevel++;
        playerExp -= expThreshold;
        expThreshold *= 1.4;
        
        // increased stats
        maxHealth += 5;
        currentHealth = maxHealth;
        multiplicativeDamageAmount += 0.8;
    }
}