function scr_onscreen_tolerance(arg0, arg1)
{
    obj = arg0;
    spacer = arg1;
    if ((obj.x + obj.sprite_width + spacer) < raw_camerax() || (obj.x - spacer) > (raw_camerax() + camerawidth()) || (obj.y + obj.sprite_height + spacer) < raw_cameray() || (obj.y - spacer) > (raw_cameray() + cameraheight()))
    {
        return false;
    }
    else
    {
        return true;
    }
}
