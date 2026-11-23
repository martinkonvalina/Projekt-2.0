
function vytvor_kartu_dealer(_x, _y) {
    var cislo = irandom_range(2, 10);

    var spr = kary_06;

    switch (cislo) {
        case 2:
            if (global.magnet >= 5) spr = kary_02;
            break;

        case 3:
            if (global.magnet >= 4) spr = kary_03;
            break;

        case 4:
            if (global.magnet >= 3) spr = kary_04;
            break;

        case 5:
            if (global.magnet >= 2) spr = kary_05;
            break;
        case 6: spr = kary_06; break;
        case 7: spr = kary_07; break;
        case 8: spr = kary_08; break;
        case 9: spr = kary_09; break;
        case 10: spr = kary_10; break;
    }

    var karta = instance_create_layer(
        _x, _y, "Instances", obj_karta
    );

    karta.sprite_index = spr;
    karta.karta_hodnota = karty_dealer(spr);

    return karta;
}
