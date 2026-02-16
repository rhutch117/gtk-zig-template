const std = @import("std");
const c = @cImport({
    @cInclude("gtk/gtk.h");
});

fn print_hello(_: *c.GtkWidget, _: c.gpointer) void {
    c.g_print("Hello World\n\x00");
}

fn activate(app: ?*c.GtkApplication, _: ?*anyopaque) callconv(.c) void {
    const win = c.gtk_application_window_new(app);

    c.gtk_window_set_title(@ptrCast(win), "Hello from Zig + GTK4\x00");
    c.gtk_window_set_default_size(@ptrCast(win), 400, 200);

    const box = c.gtk_box_new(c.GTK_ORIENTATION_VERTICAL, 0);
    c.gtk_widget_set_halign(box, c.GTK_ALIGN_CENTER);
    c.gtk_widget_set_valign(box, c.GTK_ALIGN_CENTER);

    c.gtk_window_set_child(@ptrCast(win), box);

    const button = c.gtk_button_new_with_label("Hello World\x00");

    _ = c.g_signal_connect_data(button, "clicked", @as(c.GCallback, @ptrCast(&print_hello)), null, null, 0);
    _ = c.g_signal_connect_data(button, "clicked", @as(c.GCallback, @ptrCast(&c.gtk_window_destroy)), win, null, c.G_CONNECT_SWAPPED);

    c.gtk_box_append(@as(*c.GtkBox, @ptrCast(box)), button);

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

    const status = c.g_application_run(@ptrCast(app), 0, null);
    std.process.exit(@intCast(status));
}
