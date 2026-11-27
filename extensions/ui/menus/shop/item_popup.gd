extends "res://ui/menus/shop/item_popup.gd";

func _input(event: InputEvent) -> void :
    if visible:
        var item_description = _panel.get_node_or_null("MarginContainer/VBoxContainer/ItemDescription");

        if item_description == null:
            return;

        item_description.handle_input(event);