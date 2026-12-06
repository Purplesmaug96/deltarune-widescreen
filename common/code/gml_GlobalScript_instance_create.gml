function instance_create(arg0, arg1, arg2)
{
    if (is_undefined(arg2)) {
        var msg = "instance_create: undefined object (" + string(object_index) + ")";
        debug_message(msg);
        show_error(msg, true);
        return;
    }
    var myDepth = object_get_depth(arg2);
    return instance_create_depth(arg0, arg1, myDepth, arg2);
}
