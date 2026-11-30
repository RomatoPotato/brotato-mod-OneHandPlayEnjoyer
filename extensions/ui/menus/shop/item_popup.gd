extends "res://ui/menus/shop/item_popup.gd";

func _input(event: InputEvent) -> void : # TODO: пофикситьь сохранение скролла при перемещении в инвентаре магаза
    if visible:
        _panel._item_description.handle_input(event);