
function vytvor_kartu(_x, _y) {
    var cislo = irandom_range(2, 10);

    var spr = kary_02;

    switch (cislo) {
        case 2: spr = kary_02; break;
        case 3: spr = kary_03; break;
        case 4: spr = kary_04; break;
        case 5: spr = kary_05; break;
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
    karta.karta_hodnota = karty(spr);

    return karta;
}
