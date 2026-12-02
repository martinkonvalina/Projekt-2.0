draw_self();
var offset_y = 20;
var offset_x = 25; 

 if(distance_to_object(obj_player)<20)
{
    draw_set_font(fn_2)
    draw_set_color(c_black);
    draw_text(x-offset_x, y + offset_y, "E - Vstup");
    if(keyboard_check_pressed(ord("E")))
    { 
        global.return_room = room;
        global.return_x = obj_player.x;
        global.return_y = obj_player.y;

        global.z_obchodu = true;
        with (obj_Controler) {
            global.cas_zbyva = alarm[0];
            alarm[0] = -1;
        }

        room_goto(obchod);
    }
}
