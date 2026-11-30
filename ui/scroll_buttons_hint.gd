class_name ScrollButtonsHint
extends Control

const PADDING = 5;

func move_left(distance: int) -> void:
	var scroll_up_hint = get_node_or_null("ScrollUpHint");
	var scroll_down_hint = get_node_or_null("ScrollDownHint");

	if scroll_down_hint == null or scroll_down_hint == null:
		return

	var final_distance = distance + PADDING;

	scroll_up_hint.rect_position.x -= final_distance;
	scroll_down_hint.rect_position.x -= final_distance;


func move_up(distance: int) -> void:
	var scroll_up_hint = get_node_or_null("ScrollUpHint");
	var scroll_down_hint = get_node_or_null("ScrollDownHint");

	if scroll_down_hint == null or scroll_down_hint == null:
		return

	var final_distance = distance + PADDING;

	scroll_up_hint.rect_position.y -= final_distance;
	scroll_down_hint.rect_position.y -= final_distance;
