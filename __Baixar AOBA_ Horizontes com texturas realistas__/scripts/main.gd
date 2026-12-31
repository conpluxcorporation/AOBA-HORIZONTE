extends Node3D
const PlayerScript = preload("res://scripts/player.gd")
const WorldScript = preload("res://scripts/world.gd")
const SaveScript = preload("res://scripts/save_system.gd")
const MissionScript = preload("res://scripts/mission.gd")
const CinematicScript = preload("res://scripts/cinematic_dialogue.gd")
var player: CharacterBody3D
var saves: Node
var mission: Node
var hud: Label
var clock_label: Label
var objective_label: Label
var dialogue_label: Label
var coins := 0
var discovered: Array[String] = []
var time_of_day := 8.0
var dialogues: Dictionary = {}
var active_dialogue: Array = []
var dialogue_index := 0
var dialogue_target := ""
var cinematic: CanvasLayer

func _ready() -> void:
 Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
 var file := FileAccess.open("res://data/dialogues.json",FileAccess.READ)
 if file != null:
  var parsed: Variant = JSON.parse_string(file.get_as_text())
  if parsed is Dictionary: dialogues = parsed
 saves = SaveScript.new()
 add_child(saves)
 mission = MissionScript.new()
 add_child(mission)
 var world := WorldScript.new()
 add_child(world)
 player = PlayerScript.new()
 add_child(player)
 player.position = Vector3(0,2,0)
 var canvas := CanvasLayer.new()
 add_child(canvas)
 hud = Label.new()
 hud.position = Vector2(18,16)
 canvas.add_child(hud)
 clock_label = Label.new()
 clock_label.position = Vector2(18,45)
 canvas.add_child(clock_label)
 objective_label = Label.new()
 objective_label.position = Vector2(18,74)
 canvas.add_child(objective_label)
 dialogue_label = Label.new()
 dialogue_label.position = Vector2(18,115)
 dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 dialogue_label.custom_minimum_size = Vector2(750,70)
 canvas.add_child(dialogue_label)
 var help := Label.new()
 help.text = "WASD mover | Mouse camera | Shift correr | Espaco pular | E interagir | F5 salvar | F9 carregar | Esc mouse"
 help.position = Vector2(18,205)
 canvas.add_child(help)
 cinematic = CinematicScript.new()
 add_child(cinematic)
 cinematic.finished.connect(_dialogue_finished)
 mission.changed.connect(update_hud)
 dialogue_label.text = "MISSÃO 01: Ecos do Desaparecimento. Procure Lia."
 update_hud()

func _process(delta: float) -> void:
 time_of_day = fmod(time_of_day + delta * 0.015,24.0)
 clock_label.text = "Nova Aurora | %02d:%02d" % [int(time_of_day),int(fmod(time_of_day,1.0)*60.0)]

func _unhandled_input(event: InputEvent) -> void:
 if cinematic != null and cinematic.active:
  if event is InputEventKey and event.pressed and not event.echo and event.keycode in [KEY_E,KEY_ENTER,KEY_SPACE]: cinematic.advance()
  return
 if event.is_action_pressed("ui_cancel"):
  Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
 if event is InputEventKey and event.pressed and not event.echo:
  match event.keycode:
   KEY_E:
    if cinematic != null and cinematic.active: cinematic.advance()
    else: interact()
   KEY_F5:
    var ok: bool = saves.save_game(player.position,coins,discovered,time_of_day,mission.export_state())
    dialogue_label.text = "Partida salva." if ok else "ERRO: salvamento falhou."
   KEY_F9: load_progress()

func interact() -> void:
 var nearest: Node3D = null
 var distance := 3.5
 for node in get_tree().get_nodes_in_group("interactable"):
  var d: float = player.global_position.distance_to(node.global_position)
  if d < distance:
   distance = d
   nearest = node
 if nearest == null:
  dialogue_label.text = "Nenhum ponto de interacao proximo."
  return
 var identifier: String = nearest.name
 if identifier.begins_with("Ponto_"):
  if not discovered.has(identifier):
   discovered.append(identifier)
   coins += 10
   nearest.get_node("Marker").visible = false
   dialogue_label.text = "Local descoberto! +10 creditos."
  else: dialogue_label.text = "Local ja descoberto."
 else:
  begin_dialogue(identifier)
 update_hud()

func begin_dialogue(identifier: String) -> void:
 var key := "%d:%s" % [mission.stage,identifier]
 if not dialogues.has(key):
  dialogue_label.text = "Não há conversa disponível para este objetivo."
  return
 active_dialogue = dialogues[key]
 dialogue_index = 0
 dialogue_target = identifier
 var subject := get_node_or_null("World/" + identifier)
 if subject == null:
  for node in get_tree().get_nodes_in_group("interactable"):
   if node.name == identifier: subject = node
 if subject != null: cinematic.start(active_dialogue,subject,player,identifier)

func _dialogue_finished(identifier: String) -> void:
 active_dialogue.clear()
 var result: Dictionary = mission.interact(identifier)
 coins += int(result["reward"])
 dialogue_label.text = str(result["message"])
 update_hud()

func load_progress() -> void:
 if cinematic != null and cinematic.active: cinematic.stop()
 active_dialogue.clear()
 var data: Dictionary = saves.load_game()
 if data.is_empty():
  dialogue_label.text = "Nenhum salvamento valido encontrado."
  return
 var p: Array = data.get("position",[0,2,0])
 if p.size() == 3:
  player.position = Vector3(float(p[0]),float(p[1]),float(p[2]))
 coins = int(data.get("coins",0))
 discovered.clear()
 for place in data.get("discovered",[]): discovered.append(str(place))
 time_of_day = float(data.get("time",8.0))
 mission.import_state(data.get("mission",{}))
 for node in get_tree().get_nodes_in_group("interactable"):
  if node.name.begins_with("Ponto_"):
   node.get_node("Marker").visible = not discovered.has(node.name)
 dialogue_label.text = "Partida carregada."
 update_hud()

func update_hud() -> void:
 hud.text = "AOBA: HORIZONTES | Creditos: %d | Descobertas: %d/8" % [coins,discovered.size()]
 objective_label.text = "MISSAO 01 (%d/4): %s" % [mission.stage,mission.objective()]
