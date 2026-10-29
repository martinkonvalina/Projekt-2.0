
if (keyboard_check_pressed(ord("E")) && !rozdano && global.gold !=0) {

     hrac = vytvor_kartu(450, 300);
     hrac.image_xscale = 2;
     hrac.image_yscale = 2;

    rozdano = true;
    
    if (hrac.karta_hodnota > deale.karta_hodnota) {
        vysledek = "Hrac vitezi";
        global.gold += global.gold;
    }
    else if (hrac.karta_hodnota < deale.karta_hodnota) {
        vysledek = "Dealer vitezi";
        global.gold -= global.gold;
    }
    else {
        vysledek = "Je to remiza";
        
    }
}
if (keyboard_check_pressed(ord("R"))&& rozdano)
{

    room_restart();
}


