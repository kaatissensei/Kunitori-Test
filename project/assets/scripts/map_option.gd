extends Control

#Will I ever need variables?
var map_name : String
var texture_file_path : String
var rainbow_mat : Material = preload("res://RainbowShaderMat.tres")
 

func load_map_option(new_name : String) -> void:
	map_name = new_name
	$VBox/MapLabel.text = map_name
	texture_file_path = "res://maps/%s/%s_map.png" % [map_name, map_name]
	if FileAccess.file_exists(texture_file_path):
		print("Loading file at %s" % texture_file_path)
		$VBox/MapImage.texture = load(texture_file_path)
		$VBox/MapImage.material = rainbow_mat
		$VBox/MapImage.material.set_shader_parameter("angle", 242.0)
	else:
		print("Unable to load %s" % texture_file_path)
	if (map_name == "Japan"):
		self.pressed.connect(Main.ROOT._start_game)
	else:
		self.pressed.connect(Main.ROOT._switch_maps.bind(map_name))

func _choose_map() -> void:
	pass
