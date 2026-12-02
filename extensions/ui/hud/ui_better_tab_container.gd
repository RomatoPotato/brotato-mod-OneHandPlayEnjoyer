extends "res://ui/hud/ui_better_tab_container.gd";

func _input(event):
    if not is_visible_in_tree():
	    return;

    if event is InputEventKey and event.pressed:
        if event.physical_scancode == KEY_Q:
            var button: Button = get_node(buttons_tab_np[max(tab_container.current_tab - 1, 0)])
            if button.disabled:
                return;

            tab_container.current_tab -= 1
            buttons_tab[tab_container.current_tab].pressed = true
        
        if event.physical_scancode == KEY_E:
            var button: Button = get_node(buttons_tab_np[min(tab_container.current_tab + 1, buttons_tab_np.size() - 1)])
            if button.disabled:
                return;
            
            tab_container.current_tab += 1
            buttons_tab[tab_container.current_tab].pressed = true

        if event.physical_scancode == KEY_Q or event.physical_scancode == KEY_E:
            buttons_tab[tab_container.current_tab].grab_focus();
