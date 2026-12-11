function cameray_set(arg0, view_index = view_current)
{
    var __xpos = camera_get_view_x(view_camera[view_index]);
    var __ypos = arg0;
    camera_set_view_pos(view_camera[view_index], __xpos, __ypos);
}
