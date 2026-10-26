if  (!karta_vytvorenaa) {
    var nahoda = irandom_range(2, 19);

    var nova = instance_create_layer(100, 1, "Instances", obj_kartaa);

    switch (nahoda) {
        case 2: nova.sprite_index = kary_02; global.player_karta = 2 break;
        case 3: nova.sprite_index = kary_03; global.player_karta = 3 break;
        case 4: nova.sprite_index = kary_04; global.player_karta = 4 break;
        case 5: nova.sprite_index = kary_05; global.player_karta = 5 break;
        case 6: nova.sprite_index = kary_06; global.player_karta = 6 break;
        case 7: nova.sprite_index = kary_07; global.player_karta = 7 break;
        case 8: nova.sprite_index = kary_08; global.player_karta = 8 break;
        case 9: nova.sprite_index = kary_09; global.player_karta = 9 break;
        case 10: nova.sprite_index = kary_10; global.player_karta = 10 break; 
    }

    nova.karta_hodnota = nahoda;
    karta_vytvorenaa= true;
}
else if(karta_vytvorenaa)
{
    instance_destroy(obj_karta);
    karta_vytvorenaa = false;
}