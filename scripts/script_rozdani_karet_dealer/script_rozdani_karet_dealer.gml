
function vytvor_kartu_dealer(_x, _y) {
    var cislo = irandom_range(6, 10);

    var spr = kary_02;

    switch (cislo) {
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
