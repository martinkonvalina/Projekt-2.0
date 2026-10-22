draw_self();
var offset_y = 20;
var offset_x = 25; 

 if(distance_to_object(obj_player)<5)
{
    draw_set_font(fn_2)
    draw_set_color(c_black);
    draw_text(x-offset_x, y + offset_y, "E - Další den");
    if(keyboard_check_pressed(ord("E")))
    { 
        room_restart();
    }
}