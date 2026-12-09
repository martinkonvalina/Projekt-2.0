if (global.paused) exit;
var hor = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var ver = keyboard_check(ord("S")) - keyboard_check(ord("W"));

// Kroky v trávě (jen v místnosti les)
if (room == les)
{
    if (hor != 0 || ver != 0)
    {
        krok_timer -= 1;
        if (krok_timer <= 0)
        {
            var zvuk = choose(krok_trva_1, krok_trva_2, krok_trva_3);
            var inst = audio_play_sound(zvuk, 1, false);
            audio_sound_gain(inst, 0.85, 0);
            audio_sound_pitch(inst, random_range(0.92, 1.08));
            krok_timer = room_speed * 0.32;
        }
    }
    else
    {
        krok_timer = 0;
    }
}

var dx = global.move_speed * hor;
var dy = global.move_speed * ver;

x = clamp(x, 10, 1490);
y = clamp(y, 8, 992);

if(hor!=0 or ver!=0)
{
    if (ver>0) sprite_index = player_down_go; 
    else if (ver<0) sprite_index = player_up_go;
    else if (hor>0) sprite_index = player_right_go; 
    else if (hor<0) sprite_index = player_left_go;
        
    facing = point_direction(0, 0, hor, ver);
}
else 
{
    if (sprite_index == player_down_go) sprite_index = player_down;
    else if (sprite_index == player_up_go) sprite_index = player_up;
    else if (sprite_index == player_right_go) sprite_index = player_right;
    else if (sprite_index == player_left_go) sprite_index = player_left;
}

if (!place_meeting(x + dx, y, obj_obchod) && !place_meeting(x + dx, y, obj_voda) && !place_meeting(x + dx, y, obj_ohen) && !place_meeting(x + dx, y, obj_kmen) && !place_meeting(x + dx, y, obj_maliny)&&(global.prosel || !place_meeting(x + dx, y, obj_zabrana)))
{
    move_and_collide(dx, 0, tilemap, undefined, undefined, undefined, global.move_speed, global.move_speed);
}
if (!place_meeting(x, y + dy, obj_obchod) && !place_meeting(x, y + dy, obj_voda) && !place_meeting(x, y + dy, obj_ohen) && !place_meeting(x, y + dy, obj_kmen) && !place_meeting(x, y + dy, obj_maliny)&& (global.prosel || !place_meeting(x, y + dy, obj_zabrana)))
{
    move_and_collide(0, dy, tilemap, undefined, undefined, undefined, global.move_speed, global.move_speed);
}

var noviny = instance_nearest(x, y, obj_noviny);
var jablko = instance_nearest(x, y, obj_jabko);
if(global.pocet_item < global.itemy_max)
{
if(distance_to_object(obj_noviny)<5&&keyboard_check(ord("E")))
{
    with (noviny)
    {
        instance_destroy();
    }
    global.pocet_item++;
    global.pocet_novin++;
    global.celkem_sebrano++;
}
if(distance_to_object(obj_jabko)<5&&keyboard_check(ord("E")))
{
    with (jablko)
    {
        instance_destroy();
    }
    global.pocet_item++;
    global.pocet_jablek++;
    global.celkem_sebrano++;
}

}