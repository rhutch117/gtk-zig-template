const c = @cImport({
    @cInclude("gtk/gtk.h");
});

fn activate(app: ?*c.GtkApplication, _: ?*anyopaque) callconv(.c) void {
    const win = c.gtk_application_window_new(app);

    c.gtk_window_set_title(@ptrCast(win), "Hello from Zig + GTK4\x00");
    c.gtk_window_set_default_size(@ptrCast(win), 400, 200);
    c.gtk_window_present(@ptrCast(win));
}

pub fn main() void {
    const app = c.gtk_application_new(
        "com.example.ziggtk\x00",
        c.G_APPLICATION_DEFAULT_FLAGS,
    );
    defer c.g_object_unref(app);

    _ = c.g_signal_connect_data(
        app,
        "activate\x00",
        @ptrCast(&activate),
        null,
        null,
        0,
    );

    _ = c.g_application_run(@ptrCast(app), 0, null);
}
