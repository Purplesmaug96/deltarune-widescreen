cur_alpha = battlealpha;
if (obj_mainchara.battlemode == 1)
{
    if (battlealpha < 0.5)
    {
        battlealpha += 0.04;
    }
}
else if (battlealpha > 0)
{
    battlealpha -= 0.04;
}
if (tile_fade == 1)
{
    if (cur_alpha != battlealpha)
    {
        for (var i = 0; i < array_length_1d(tilearray); i++)
        {
            tile_set_alpha(tilearray[i], battlealpha * 2);
        }
    }
}
draw_set_alpha(battlealpha);
draw_set_color(c_black);
xx = raw_camerax();
yy = raw_cameray();
draw_rectangle(xx, yy, xx + ww, yy + hh, false);
draw_set_alpha(1);
if (instance_exists(obj_caterpillarchara))
{
    obj_caterpillarchara.image_blend = merge_color(c_white, c_black, battlealpha);
    if (battlealpha <= 0)
    {
        obj_caterpillarchara.image_blend = c_white;
    }
}
