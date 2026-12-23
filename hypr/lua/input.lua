-- Keyboard & Touchpad Input

hl.config({
    -- keyboard first: the pointer gets out of the way
    cursor = {
        hide_on_key_press = true,
        inactive_timeout  = 5,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,

        touchpad = {
            natural_scroll          = true,
            tap_to_click            = true,
            middle_button_emulation = true,
            disable_while_typing    = true,
            clickfinger_behavior    = true,
        },
    },
})
