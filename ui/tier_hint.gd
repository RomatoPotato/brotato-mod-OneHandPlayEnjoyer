extends HBoxContainer;

export (Texture) var tier_0_hint_texture;
export (Texture) var tier_1_hint_texture;
export (Texture) var tier_2_hint_texture;
export (Texture) var tier_3_hint_texture;
export (int) var tier = 0;


func _ready():
	_set_texture();


func _set_texture():
	var texture_rect = get_node_or_null("TextureRect");
	if texture_rect == null:
		return;

	texture_rect.rect_position.x -= 10;

	match tier:
		1:
			texture_rect.texture = tier_1_hint_texture;
		2:
			texture_rect.texture = tier_2_hint_texture;
		3:
			texture_rect.texture = tier_3_hint_texture;
		_:
			texture_rect.texture = tier_0_hint_texture;
