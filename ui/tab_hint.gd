extends HBoxContainer;

export (Texture) var tab_left_key_texture;
export (Texture) var tab_right_key_texture;

onready var tab_hint_texture = $"%TabHintTexture";

var is_left = true;


func _ready():
	_set_texture();


func _set_texture():
	if is_left:
		tab_hint_texture.texture = tab_left_key_texture;
	else:
		tab_hint_texture.texture = tab_right_key_texture;
