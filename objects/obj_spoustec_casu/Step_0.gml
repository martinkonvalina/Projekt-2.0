if (global.paused) exit;
var kontakt = place_meeting(x, y, obj_player);

/*if (kontakt && !byl_v_kontaktu&&global.ohen = true) {*/

if (kontakt && !byl_v_kontaktu) {
    if (!global.prosel) {
        global.prosel = true;

        with (obj_Controler) {
            alarm[0] = room_speed * global.cas;
        }
    }
}
byl_v_kontaktu = kontakt;