if (!global.skilltree_open) exit;
draw_sprite(menu, 0, 735, 315);

draw_sprite_ext(rychlost, 0, 810, 540, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(cas,      0, 960, 540, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(magnet,   0, 1110, 540, 1.5, 1.5, 0, c_white, 1);

draw_set_font(fn_1);
draw_set_color(c_white);
draw_set_halign(fa_center);

if (global.rychlost >= 5) draw_text(810, 602, "MAX");
else draw_text(810, 602, string(global.rychlost) + "/5\ncena: " + string(global.rychlost*10));

if (global.cas >= 5) draw_text(960, 602, "MAX");
else draw_text(960, 602, string(global.cas) + "/5\ncena: " + string(global.cas*10));

if (global.magnet >= 5) draw_text(1110, 602, "MAX");
else draw_text(1110, 602, string(global.magnet) + "/5\ncena: " + string(global.magnet*10));

draw_set_halign(fa_left);

var pozice_x = device_mouse_x_to_gui(0);
var pozice_y = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left)) {
    if (point_in_rectangle(pozice_x, pozice_y, 762, 492, 858, 588))
    {
        if (global.rychlost < 5 && global.gold >= global.rychlost*10)
        {
            global.gold -= global.rychlost *10;
            global.rychlost +=1;
        }
    }
    if (point_in_rectangle(pozice_x, pozice_y, 912, 492, 1008, 588))
    {
        if (global.cas < 5 && global.gold >= global.cas*10)
        {
            global.gold -= global.cas *10;
            global.cas +=1;
        }
    }
    if (point_in_rectangle(pozice_x, pozice_y, 1062, 492, 1158, 588))
    {
        if (global.magnet < 5 && global.gold >= global.magnet*10)
        {
            global.gold -= global.magnet *10;
            global.magnet +=1;
        }
    }
}