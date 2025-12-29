DrawX = 16;
DrawY = 16;
BarWidth = 256;
BarHeight = 32;

// GUI properties
draw_set_font(fnt_basic);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// health bar
HealthBarWidth = BarWidth * (currentHealth / maxHealth);
draw_sprite_stretched(spr_box, 0, DrawX, DrawY, BarWidth, BarHeight);
draw_sprite_stretched_ext(spr_box, 1, DrawX, DrawY, HealthBarWidth, BarHeight, c_red, 0.6);
draw_text(DrawX + BarWidth / 2, DrawY + BarHeight / 2, "HP");

// exp bar
ExpBarWidth = BarWidth * (playerExp / expThreshold);
DrawY += BarHeight + 8;
draw_sprite_stretched(spr_box, 0, DrawX, DrawY, BarWidth, BarHeight);
draw_sprite_stretched_ext(spr_box, 1, DrawX, DrawY, ExpBarWidth, BarHeight, c_aqua, 0.6);
draw_text(DrawX + BarWidth / 2, DrawY + BarHeight / 2, $"LEVEL {playerLevel}");

// reset properties
draw_set_halign(fa_left);
draw_set_valign(fa_top);