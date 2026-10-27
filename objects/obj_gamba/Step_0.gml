
if (keyboard_check_pressed(ord("E")) && !rozdano) {

     hrac = vytvor_kartu(450, 300);
     hrac.image_xscale = 2;
     hrac.image_yscale = 2;

    rozdano = true;
    
    if (hrac.karta_hodnota > deale.karta_hodnota) {
        vysledek = "Hrac vitezi";
    }
    else if (hrac.karta_hodnota < deale.karta_hodnota) {
        vysledek = "Dealer vitezi";
    }
    else {
        vysledek = "Je to remiza";
    }
}
