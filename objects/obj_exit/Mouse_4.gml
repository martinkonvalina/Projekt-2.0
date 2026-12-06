if (global.return_room != noone&&!global.skilltree_open) {

    room_goto(global.return_room);
}
if(global.skilltree_open)
{
    skilltree_close();
}