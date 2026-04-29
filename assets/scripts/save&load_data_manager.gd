extends Node

var game_data_path: = "user://saves/game_config.json"
var saves_data_path: = "user://saves/save_data.json"

func _ready() -> void:
	load_game_data()

func load_game_data():#carregar configurações
	if not FileAccess.file_exists(game_data_path):
		printerr("O arquivo de carregamento não existe.")
	var loaded_file = FileAccess.open(game_data_path, FileAccess.READ)
	if loaded_file == null: 
		printerr("Arquivo no caminho: ", game_data_path, " tem erros ou não existe.")
		return
	
	var content = loaded_file.get_as_text()
	loaded_file.close()
	
	var json = JSON.new()
	var error = json.parse(content)
	
	if error != OK:
		printerr("O arquivo de carregamento não está legivel, está corrompido ou foi modificado")
	
	GameConfig.data = json.data
	return json.data
	
func save_game_data(data: Dictionary = GameConfig.data):# salvar configurações
	DirAccess.make_dir_recursive_absolute("user://saves")
	
	var save_file = FileAccess.open(game_data_path, FileAccess.WRITE)
	if save_file == null: 
		printerr("Arquivo no caminho: ",game_data_path, " tem erros ou não existe.")
		return
	
	var json = JSON.stringify(data)
	save_file.store_string(json)
	
	save_file.close()
	
	return true
