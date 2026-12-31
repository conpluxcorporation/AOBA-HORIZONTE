extends CanvasLayer
signal finished(target: String)
var lines: Array = []
var index := 0
var target := ""
var panel: PanelContainer
var speaker: Label
var subtitle: Label
var progress: Label
var camera: Camera3D
var previous_camera: Camera3D
var focus: Node3D
var player: Node3D
var active := false
var tween: Tween

func _ready() -> void:
 layer = 20
 panel = PanelContainer.new()
 panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
 panel.offset_left = 30
 panel.offset_right = -30
 panel.offset_top = -215
 panel.offset_bottom = -25
 var style := StyleBoxFlat.new()
 style.bg_color = Color(0.025,0.04,0.075,0.94)
 style.border_color = Color(0.65,0.8,0.92)
 style.set_border_width_all(2)
 style.set_corner_radius_all(14)
 panel.add_theme_stylebox_override("panel",style)
 add_child(panel)
 var box := VBoxContainer.new()
 box.add_theme_constant_override("separation",10)
 panel.add_child(box)
 speaker = Label.new()
 speaker.add_theme_font_size_override("font_size",24)
 speaker.add_theme_color_override("font_color",Color(0.98,0.78,0.38))
 box.add_child(speaker)
 subtitle = Label.new()
 subtitle.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 subtitle.add_theme_font_size_override("font_size",19)
 box.add_child(subtitle)
 progress = Label.new()
 progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
 box.add_child(progress)
 camera = Camera3D.new()
 camera.fov = 55
 get_tree().root.add_child(camera)
 panel.hide()

func start(dialogue: Array, subject: Node3D, actor: Node3D, identifier: String) -> void:
 if dialogue.is_empty() or active: return
 lines = dialogue
 index = 0
 target = identifier
 focus = subject
 player = actor
 active = true
 previous_camera = get_viewport().get_camera_3d()
 camera.global_position = previous_camera.global_position if previous_camera != null else actor.global_position + Vector3(0,3,5)
 camera.current = true
 panel.show()
 Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
 _show_line()

func advance() -> void:
 if not active: return
 index += 1
 if index >= lines.size():
  stop()
 else:
  _show_line()

func _show_line() -> void:
 var entry: Array = lines[index]
 speaker.text = str(entry[0]).to_upper()
 subtitle.text = str(entry[1])
 progress.text = "%d / %d     [E] Continuar" % [index + 1,lines.size()]
 if tween != null and tween.is_running(): tween.kill()
 var looking_at_player: bool = str(entry[0]) == "Protagonista"
 var actor_face := player.get_node_or_null("Expression")
 var subject_face := focus.get_node_or_null("Expression")
 if actor_face != null: actor_face.stop()
 if subject_face != null: subject_face.stop()
 if looking_at_player and actor_face != null: actor_face.perform(str(entry[1]))
 elif subject_face != null: subject_face.perform(str(entry[1]))
 var subject_position: Vector3 = player.global_position if looking_at_player else focus.global_position
 var other_position: Vector3 = focus.global_position if looking_at_player else player.global_position
 var horizontal := (other_position - subject_position).normalized()
 if horizontal.length() < 0.1: horizontal = Vector3.FORWARD
 var desired := subject_position + Vector3(0,1.9,0) + horizontal * 2.5 + Vector3(horizontal.z,0,-horizontal.x) * 1.1
 tween = create_tween()
 tween.set_parallel(true)
 tween.tween_property(camera,"global_position",desired,0.65).set_trans(Tween.TRANS_SINE)
 var direction := subject_position + Vector3(0,1.2,0) - desired
 if direction.length() > 0.01:
  tween.tween_property(camera,"global_rotation",Basis.looking_at(direction.normalized(),Vector3.UP).get_euler(),0.65)

func stop() -> void:
 if not active: return
 active = false
 panel.hide()
 if player != null and is_instance_valid(player):
  var face := player.get_node_or_null("Expression")
  if face != null: face.stop()
 if focus != null and is_instance_valid(focus):
  var face := focus.get_node_or_null("Expression")
  if face != null: face.stop()
 if tween != null and tween.is_running(): tween.kill()
 if previous_camera != null and is_instance_valid(previous_camera): previous_camera.current = true
 Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
 finished.emit(target)
