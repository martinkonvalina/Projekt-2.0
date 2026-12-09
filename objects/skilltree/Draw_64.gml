if (!global.skilltree_open) exit;

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

draw_sprite_ext(menu, 0, 683, 500, 1.2, 1.2, 0, c_white, 1);

draw_set_font(fn_1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(224, 168, 28));
draw_text(683, 400, "SKILLTREE");


draw_sprite(okno, 0, 319, 465);
draw_sprite_ext(rychlost, 0, 407, 539, 2, 2, 0, c_white, 1);

if (global.rychlost>= 1) draw_sprite(kolecko, 1, 371, 619); else draw_sprite(kolecko, 0, 371, 619);
if (global.rychlost >= 2) draw_sprite(kolecko, 1, 389, 619); else draw_sprite(kolecko, 0, 389, 619);
if (global.rychlost >= 3) draw_sprite(kolecko, 1, 407, 619); else draw_sprite(kolecko, 0, 407, 619);
if (global.rychlost >= 4) draw_sprite(kolecko, 1, 425, 619); else draw_sprite(kolecko, 0, 425, 619);
if (global.rychlost >= 5) draw_sprite(kolecko, 1, 443, 619); else draw_sprite(kolecko, 0, 443, 619);

if (global.rychlost >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(407, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 391, 647);
    draw_set_color(c_white);
    draw_text(413, 647, string(global.rychlost * 10));
}

draw_sprite(okno, 0, 503, 465);
draw_sprite_ext(cas, 0, 591, 539, 2, 2, 0, c_white, 1);

if (global.cas_up >= 1) draw_sprite(kolecko, 1, 555, 619); else draw_sprite(kolecko, 0, 555, 619);
if (global.cas_up >= 2) draw_sprite(kolecko, 1, 573, 619); else draw_sprite(kolecko, 0, 573, 619);
if (global.cas_up >= 3) draw_sprite(kolecko, 1, 591, 619); else draw_sprite(kolecko, 0, 591, 619);
if (global.cas_up >= 4) draw_sprite(kolecko, 1, 609, 619); else draw_sprite(kolecko, 0, 609, 619);
if (global.cas_up >= 5) draw_sprite(kolecko, 1, 627, 619); else draw_sprite(kolecko, 0, 627, 619);

if (global.cas_up >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(591, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 575, 647);
    draw_set_color(c_white);
    draw_text(597, 647, string(global.cas_up * 10));
   
}


draw_sprite(okno, 0, 687, 465);
draw_sprite_ext(magnet, 0, 775, 539, 2, 2, 0, c_white, 1);

if (global.magnet >= 1) draw_sprite(kolecko, 1, 739, 619); else draw_sprite(kolecko, 0, 739, 619);
if (global.magnet >= 2) draw_sprite(kolecko, 1, 757, 619); else draw_sprite(kolecko, 0, 757, 619);
if (global.magnet >= 3) draw_sprite(kolecko, 1, 775, 619); else draw_sprite(kolecko, 0, 775, 619);
if (global.magnet >= 4) draw_sprite(kolecko, 1, 793, 619); else draw_sprite(kolecko, 0, 793, 619);
if (global.magnet >= 5) draw_sprite(kolecko, 1, 811, 619); else draw_sprite(kolecko, 0, 811, 619);

if (global.magnet >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(775, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 759, 647);
    draw_set_color(c_white);
    draw_text(781, 647, string(global.magnet * 10));
}


draw_sprite(okno, 0, 871, 465);
draw_sprite_ext(sila, 0, 959, 539, 2, 2, 0, c_white, 1);

if (global.sila >= 1) draw_sprite(kolecko, 1, 923, 619); else draw_sprite(kolecko, 0, 923, 619);
if (global.sila >= 2) draw_sprite(kolecko, 1, 941, 619); else draw_sprite(kolecko, 0, 941, 619);
if (global.sila >= 3) draw_sprite(kolecko, 1, 959, 619); else draw_sprite(kolecko, 0, 959, 619);
if (global.sila >= 4) draw_sprite(kolecko, 1, 977, 619); else draw_sprite(kolecko, 0, 977, 619);
if (global.sila >= 5) draw_sprite(kolecko, 1, 995, 619); else draw_sprite(kolecko, 0, 995, 619);

if (global.sila >= 5)
{
    draw_set_color(make_color_rgb(224, 168, 28));
    draw_text(959, 647, "MAX");
}
else
{
    draw_sprite(mince, 0, 943, 647);
    draw_set_color(c_white);
    draw_text(965, 647, string(global.sila * 10));
}


if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(mx, my, 319, 465, 495, 665))
    {
        if (global.rychlost < 5 && global.gold >= global.rychlost* 10)
        {
            global.gold -= global.rychlost * 10;
            global.rychlost +=1
            global.move_speed += 0.15;
        }
    }

    if (point_in_rectangle(mx, my, 503, 465, 679, 665))
    {
        if (global.cas_up < 5 && global.gold >= global.cas_up * 10)
        {
            global.gold -= global.cas_up * 10;
            global.cas_up += 1;
            global.max_cas += 15;

        }
    }

    if (point_in_rectangle(mx, my, 687, 465, 863, 665))
    {
        if (global.magnet < 5 && global.gold >= global.magnet * 10)
        {
            global.gold -= global.magnet * 10;
            global.magnet += 1;
        }
    }
    
    if (point_in_rectangle(mx, my, 871, 465, 1047, 665))
    {
        if (global.sila < 5 && global.gold >= global.sila * 10)
        {
            global.gold -= global.sila * 10;
            global.sila += 1;
            global.itemy_max +=5;
        }
    }
    

}
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_black);


