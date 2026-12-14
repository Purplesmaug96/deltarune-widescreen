function scr_outside_camera_verbose(leftx, rightx, topy, bottomy, arg0, view_index)
{
    var xx = raw_camerax(view_index);
    var yy = raw_cameray(view_index);
    var ww = camerawidth(view_index);
    var hh = cameraheight(view_index);
    if (x > (xx + ww + arg0))
    {
        return true;
    }
    if (rightx < (xx - arg0))
    {
        return true;
    }
    if (y > (yy + hh + arg0))
    {
        return true;
    }
    if (bottomy < (yy - arg0))
    {
        return true;
    }
    return false;
}


function scr_outside_camera(arg0 = 0, view_index = 0)
{
    var rightx = x + sprite_width;
    var leftx = x;
    var bottomy = y + sprite_height;
    var topy = y;

    return scr_outside_camera_verbose(leftx, rightx, topy, bottomy, arg0, view_index);
}
