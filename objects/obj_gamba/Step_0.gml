if (global.paused) exit;
if (!rozdano) {
    if (keyboard_check_pressed(ord("D"))) {
        sazka = min(sazka + 1, global.gold);
    }

    if (keyboard_check_pressed(ord("A"))) {
        sazka = max(sazka - 1, 0);
    }
}
if (keyboard_check_pressed(ord("E")) && !rozdano && sazka > 0 && global.gold >= sazka) {

   
    deale = vytvor_kartu_dealer(450, 50);
    deale.image_xscale = 2;
    deale.image_yscale = 2;

   
    hrac = vytvor_kartu(450, 300);
    hrac.image_xscale = 2;
    hrac.image_yscale = 2;

    rozdano = true;


    if (hrac.karta_hodnota > deale.karta_hodnota) {
        vysledek = "Hrac vitezi - R nove kolo";
        global.gold += sazka;
    }
    else if (hrac.karta_hodnota < deale.karta_hodnota) {
        vysledek = "Dealer vitezi - R nove kolo";
        global.gold -= sazka;
        audio_play_sound(prohra, 1, false);
    }
    else {
        vysledek = "Je to remiza - R nove kolo";
    }
}
if (keyboard_check_pressed(ord("R"))&& rozdano)
{

    room_restart();
}





