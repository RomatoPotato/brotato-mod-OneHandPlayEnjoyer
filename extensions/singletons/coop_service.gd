extends "res://singletons/coop_service.gd";

func is_player_using_keyboard(player_index: int) -> bool:
	if force_gamepad:
		return false;

	if player_index < 0 or player_index >= len(connected_players):
		return false;

	return get_player_input_type(player_index) == PlayerType.KEYBOARD_AND_MOUSE;