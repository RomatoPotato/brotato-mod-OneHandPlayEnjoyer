extends "res://ui/menus/run/challenge_and_reward_ui.gd";

func _ready() -> void :
    _item_panel_ui._item_description.add_scroll_buttons_hint();


func _input(event: InputEvent):
    if not self.visible:
	    return;

    _item_panel_ui._item_description.handle_input(event);


func set_challenge(challenge: ChallengeData, locked_icon: Texture = null) -> void :
    .set_challenge(challenge, locked_icon);
    _item_panel_ui._item_description._scroll_container.scroll_vertical = 0;
