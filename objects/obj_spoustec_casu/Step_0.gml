if (global.paused) exit;
var kontakt = place_meeting(x, y, obj_player);

if (kontakt && !byl_v_kontaktu) {

    if (!global.prosel) {
        global.prosel = true;

        with (obj_Controler) {
            alarm[0] = room_speed * global.cas;
        }
    }
    else {
        global.prosel = false;

        with (obj_Controler) {
            alarm[0] = -1;
        }
    }
}

byl_v_kontaktu = kontakt;