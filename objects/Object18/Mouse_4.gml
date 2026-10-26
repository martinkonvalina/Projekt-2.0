if  (!karta_vytvorena) {
    var nahoda = irandom_range(2, 19);

    var nova = instance_create_layer(4, 3, "Instances", obj_karta);

    switch (nahoda) {
        case 2: nova.sprite_index = kary_02; global.dealer_karta = 2; break;
        case 3: nova.sprite_index = kary_03; global.dealer_karta = 3;break;
        case 4: nova.sprite_index = kary_04; global.dealer_karta = 4;break;
        case 5: nova.sprite_index = kary_05; global.dealer_karta = 5;break;
        case 6: nova.sprite_index = kary_06; global.dealer_karta = 6;break;
        case 7: nova.sprite_index = kary_07; global.dealer_karta = 7;break;
        case 8: nova.sprite_index = kary_08; global.dealer_karta = 8;break;
        case 9: nova.sprite_index = kary_09; global.dealer_karta = 9;break;
        case 10: nova.sprite_index = kary_10; global.dealer_karta = 10;break; 
    }

    nova.karta_hodnota = nahoda;
    karta_vytvorena = true;
}
else if(karta_vytvorena)
{
    instance_destroy(obj_karta);
    karta_vytvorena = false;
}