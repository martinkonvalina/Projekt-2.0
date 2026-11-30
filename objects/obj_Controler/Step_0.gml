if (global.paused) exit;
if(room == les && global.prosel == true)
{
if (alarm[0] > 0) {
    global.cas  = ceil(alarm[0] / room_speed);
}
    else
    {
     global.pocet_item = 0;   
    }
}