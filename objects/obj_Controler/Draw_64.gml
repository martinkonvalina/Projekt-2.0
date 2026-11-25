draw_set_font(fn_1);
draw_set_color(c_yellow);
draw_text(20, 10, "Money: " + string(global.gold));
draw_set_color(c_purple);
draw_text(20, 40, "Itemy: " + string(global.pocet_item) + " / " + string(global.itemy_max));

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

if(room == les)
{
draw_text(640, 30, "Zbyva cas: " + string(global.cas ) + " s");
}
if(room == les && global.prosel == true)
{
if (alarm[0] > 0) {
    global.cas  = ceil(alarm[0] / room_speed);
}
    else
    {
        draw_text(50,100,"Dosel cas ztrata vsech itemu");
    }
}