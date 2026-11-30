if (!global.skilltree_open) exit;

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

draw_sprite_ext(menu, 0, 560, 360, 1.2, 1.2, 0, c_white, 1);

draw_set_font(fn_1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(224, 168, 28));
draw_text(1050, 400, "SKILLTREE");

draw_sprite(okno, 0, 672, 465);
draw_sprite_ext(rychlost, 0, 760, 539, 2, 2, 0, c_white, 1);

if (global.rychlost>= 1) draw_sprite(kolecko, 1, 724, 619); else draw_sprite(kolecko, 0, 724, 619);
if (global.rychlost >= 2) draw_sprite(kolecko, 1, 742, 619); else draw_sprite(kolecko, 0, 742, 619);
if (global.rychlost >= 3) draw_sprite(kolecko, 1, 760, 619); else draw_sprite(kolecko, 0, 760, 619);
if (global.rychlost >= 4) draw_sprite(kolecko, 1, 778, 619); else draw_sprite(kolecko, 0, 778, 619);
if (global.rychlost >= 5) draw_sprite(kolecko, 1, 796, 619); else draw_sprite(kolecko, 0, 796, 619);

if (global.rychlost >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(760, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 744, 647);
    draw_set_color(c_white);
    draw_text(766, 647, string(global.rychlost * 10));
}

draw_sprite(okno, 0, 872, 465);
draw_sprite_ext(cas, 0, 960, 539, 2, 2, 0, c_white, 1);

if (global.cas_up >= 1) draw_sprite(kolecko, 1, 924, 619); else draw_sprite(kolecko, 0, 924, 619);
if (global.cas_up >= 2) draw_sprite(kolecko, 1, 942, 619); else draw_sprite(kolecko, 0, 942, 619);
if (global.cas_up >= 3) draw_sprite(kolecko, 1, 960, 619); else draw_sprite(kolecko, 0, 960, 619);
if (global.cas_up >= 4) draw_sprite(kolecko, 1, 978, 619); else draw_sprite(kolecko, 0, 978, 619);
if (global.cas_up >= 5) draw_sprite(kolecko, 1, 996, 619); else draw_sprite(kolecko, 0, 996, 619);

if (global.cas_up >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(960, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 944, 647);
    draw_set_color(c_white);
    draw_text(966, 647, string(global.cas_up * 10));
   
}

draw_sprite(okno, 0, 1072, 465);
draw_sprite_ext(magnet, 0, 1160, 539, 2, 2, 0, c_white, 1);

if (global.magnet >= 1) draw_sprite(kolecko, 1, 1124, 619); else draw_sprite(kolecko, 0, 1124, 619);
if (global.magnet >= 2) draw_sprite(kolecko, 1, 1142, 619); else draw_sprite(kolecko, 0, 1142, 619);
if (global.magnet >= 3) draw_sprite(kolecko, 1, 1160, 619); else draw_sprite(kolecko, 0, 1160, 619);
if (global.magnet >= 4) draw_sprite(kolecko, 1, 1178, 619); else draw_sprite(kolecko, 0, 1178, 619);
if (global.magnet >= 5) draw_sprite(kolecko, 1, 1196, 619); else draw_sprite(kolecko, 0, 1196, 619);

if (global.magnet >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(1160, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 1144, 647);
    draw_set_color(c_white);
    draw_text(1166, 647, string(global.magnet * 10));
}

draw_sprite(okno, 0, 1272, 465);
draw_sprite_ext(sila, 0, 1360, 539, 2, 2, 0, c_white, 1);

if (global.sila >= 1) draw_sprite(kolecko, 1, 1324, 619); else draw_sprite(kolecko, 0, 1324, 619);
if (global.sila >= 2) draw_sprite(kolecko, 1, 1342, 619); else draw_sprite(kolecko, 0, 1342, 619);
if (global.sila >= 3) draw_sprite(kolecko, 1, 1360, 619); else draw_sprite(kolecko, 0, 1360, 619);
if (global.sila >= 4) draw_sprite(kolecko, 1, 1378, 619); else draw_sprite(kolecko, 0, 1378, 619);
if (global.sila >= 5) draw_sprite(kolecko, 1, 1396, 619); else draw_sprite(kolecko, 0, 1396, 619);

if (global.sila >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(1360, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 1344, 647);
    draw_set_color(c_white);
    draw_text(1366, 647, string(global.sila * 10));
}

if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(mx, my, 672, 465, 848, 665))
    {
        if (global.rychlost < 5 && global.gold >= global.rychlost* 10)
        {
            global.gold -= global.move_speed * 10;
            global.rychlost +=1
            global.move_speed += 0.5;
        }
    }

    if (point_in_rectangle(mx, my, 872, 465, 1048, 665))
    {
        if (global.cas_up < 5 && global.gold >= global.cas_up * 10)
        {
            global.gold -= global.cas_up * 10;
            global.cas_up += 1;
            global.max_cas += 15;

        }
    }

    if (point_in_rectangle(mx, my, 1072, 465, 1248, 665))
    {
        if (global.magnet < 5 && global.gold >= global.magnet * 10)
        {
            global.gold -= global.magnet * 10;
            global.magnet += 1;
        }
    }
    
if (point_in_rectangle(mx, my, 1272, 465, 1448, 665))
{
    if (global.sila < 5 && global.gold >= global.sila * 10)
    {
        global.gold -= global.sila * 10;
        global.sila += 1;
        global.itemy_max +=5;
    }
}
}


draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
