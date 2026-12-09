var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var px = (display_get_gui_width() - sprite_get_width(spr_pauza)) / 2;
var py = (display_get_gui_height() - sprite_get_height(spr_pauza)) / 2;

if (nastaveni_otevreno)
{
    if (keyboard_check_pressed(vk_escape))
    {
        nastaveni_otevreno = false;
        tahnu_hlasitost = false;
        if (room == rm_menu) instance_destroy();
        exit;
    }

    var xx = px + 390;
    var yy = py + 166;
    if (mouse_check_button_pressed(mb_left))
    {
        tahnu_hlasitost = point_in_rectangle(mx, my, xx, yy, xx + 200, yy + 18);

        if (point_in_rectangle(mx, my, px + 391, py + 225, px + 433, py + 266))
        {
            window_set_fullscreen(!window_get_fullscreen());
        }
    }

    if (!mouse_check_button(mb_left)) tahnu_hlasitost = false;
    if (tahnu_hlasitost)
    {
        global.hlasitost = clamp((mx - xx) / 200, 0, 1);
        audio_master_gain(global.hlasitost);
    }
    exit;
}

if (global.paused)
{
    if (keyboard_check_pressed(vk_escape))
    {
        global.paused = false;
        audio_resume_sound(soundtrack);
        with (obj_Controler) alarm[0] = global.paused_cas;
    }
    else if (mouse_check_button_pressed(mb_left))
    {
        if (point_in_rectangle(mx, my, px + 120, py + 36, px + 520, py + 116))
        {
            nastaveni_otevreno = true;
            exit;
        }

        if (point_in_rectangle(mx, my, px + 120, py + 130, px + 520, py + 210))
        {
            global.paused = false;
            audio_resume_sound(soundtrack);
            with (obj_Controler) alarm[0] = global.paused_cas;
        }

        if (point_in_rectangle(mx, my, px + 120, py + 225, px + 520, py + 305))
        {
            game_restart();
        }

        if (point_in_rectangle(mx, my, px + 120, py + 320, px + 520, py + 400))
        {
            game_end();
        }
    }
}
else if (keyboard_check_pressed(vk_escape))
{
    if (global.skilltree_open)
    {
        skilltree_close();
    }
    else
    {
        global.paused = true;
        audio_pause_sound(soundtrack);

        with (obj_Controler)
        {
            global.paused_cas = alarm[0];
            alarm[0] = -1;
        }
    }
}
