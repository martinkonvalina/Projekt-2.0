draw_self();
if(room ==Navod)
{
    draw_set_font(fn_3) 
    draw_set_color(c_white); 
    draw_text(x, y, "Vítámě vás u naší hry s názvem Veřejně prospěné práce neboli VPP.\nPrincip této hry je velice jednoduchý za určitý čas musíš pozbírat itemy na mapě.\nČas i jiné věci lze vylepšovat v domečku u spawnu u mistra vylepšovalete.\nV budově je také obchodník na prodávání itemů a dealer pokud byste si chtěli vydělat i jiným způsobem.\nPokus musíte vždy záhájí u ohně, ale jen pokud čas uplynul a nemáte u sebe žádné itemy.\nZákladní ovládání:\nW - Pohyb nahoru\nA - Pohyb doleva\nS - Pohyb dolů\nD - Pohyb doprava\nE - Sbírání a interakce\nTo je vše co potřebujete vědět a přeji příjemné hraní :)");
}
else if(room == Konec)
{
    draw_set_font(fn_3) 
    draw_set_color(c_white); 
    draw_text(x, y, "Gratuluji dohrál jsi naší hru! Doufám že jste si ji užívál!\nJako odměnu pro vás máme tento virtuálnípohár tak snad si ho budete vážit!\nTuto hru pro vás připravil BRUZLINURA GANG");

}