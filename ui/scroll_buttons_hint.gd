class_name ScrollButtonsHint
extends Control

export (Texture) var scroll_down_texture;
export (Texture) var scroll_down_alt_texture;
export (Texture) var scroll_up_texture;
export (Texture) var scroll_up_alt_texture;

onready var scroll_down_hint = $"%ScrollDownHint";
onready var scroll_up_hint = $"%ScrollUpHint";

const PADDING = 5;

var is_alt = false;

func _ready():
	_set_textures();


func _set_textures():
	if is_alt:
		scroll_down_hint.texture = scroll_down_alt_texture;
		scroll_up_hint.texture = scroll_up_alt_texture;
	else:
		scroll_down_hint.texture = scroll_down_texture;
		scroll_up_hint.texture = scroll_up_texture;


func move_left(distance: int) -> void:
	var _scroll_up_hint = get_node_or_null("ScrollUpHint");
	var _scroll_down_hint = get_node_or_null("ScrollDownHint");

	if _scroll_up_hint == null or _scroll_down_hint == null:
		return

	var final_distance = distance + PADDING;

	_scroll_up_hint.rect_position.x -= final_distance;
	_scroll_down_hint.rect_position.x -= final_distance;


func move_up(distance: int) -> void:
	var _scroll_up_hint = get_node_or_null("ScrollUpHint");
	var _scroll_down_hint = get_node_or_null("ScrollDownHint");

	if _scroll_up_hint == null or _scroll_down_hint == null:
		return

	var final_distance = distance + PADDING;

	_scroll_up_hint.rect_position.y -= final_distance;
	_scroll_down_hint.rect_position.y -= final_distance;
