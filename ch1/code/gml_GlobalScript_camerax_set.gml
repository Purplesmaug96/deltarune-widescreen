function camerax_set(arg0, view_index = view_current)
{
    var __xpos = arg0;
    var __ypos = camera_get_view_y(view_camera[view_index]);
    camera_set_view_pos(view_camera[view_index], __xpos, __ypos);
}
