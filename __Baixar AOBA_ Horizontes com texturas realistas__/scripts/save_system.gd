extends Node
const PATH := "user://save_01.json"
func save_game(pos: Vector3, coins: int, discovered: Array[String], hour: float, mission: Dictionary = {}) -> bool:
 var data := {"version":2,"position":[pos.x,pos.y,pos.z],"coins":coins,"discovered":discovered,"time":hour,"mission":mission}
 var file := FileAccess.open(PATH + ".tmp",FileAccess.WRITE)
 if file == null:
  push_error("Falha ao abrir arquivo de salvamento")
  return false
 file.store_string(JSON.stringify(data))
 file.close()
 var err := DirAccess.rename_absolute(ProjectSettings.globalize_path(PATH + ".tmp"),ProjectSettings.globalize_path(PATH))
 if err != OK: push_error("Falha ao confirmar salvamento: %d" % err)
 return err == OK
func load_game() -> Dictionary:
 if not FileAccess.file_exists(PATH): return {}
 var file := FileAccess.open(PATH,FileAccess.READ)
 if file == null: return {}
 var parsed: Variant = JSON.parse_string(file.get_as_text())
 if not parsed is Dictionary: return {}
 if int(parsed.get("version",0)) not in [1,2]: return {}
 if not parsed.get("position",null) is Array: return {}
 if parsed["position"].size() != 3: return {}
 return parsed
