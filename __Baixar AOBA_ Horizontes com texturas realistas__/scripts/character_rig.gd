extends Node3D
# Esqueleto procedural com 11 ossos e malhas rigidas vinculadas por BoneAttachment3D.
const FaceScript = preload("res://scripts/character_expression.gd")
var skeleton: Skeleton3D
var face: Node3D
var motion := "idle"
var speaking := false
var timer := 0.0
var speed := 0.0
var bones: Dictionary = {}
var character_id := "protagonist"
var outfit := "casual"
var hairstyle := "short"
var appearance_nodes: Array[Node] = []
const COTTON = preload("res://assets/textures/cotton_twill.png")
const DENIM = preload("res://assets/textures/denim.png")
const CANVAS = preload("res://assets/textures/work_canvas.png")
const PALETTES := {
 "protagonist": {"shirt":Color(0.13,0.35,0.47),"pants":Color(0.12,0.17,0.24),"hair":Color(0.13,0.09,0.07)},
 "lia": {"shirt":Color(0.64,0.27,0.18),"pants":Color(0.21,0.24,0.31),"hair":Color(0.17,0.10,0.06)},
 "caio": {"shirt":Color(0.22,0.29,0.34),"pants":Color(0.12,0.13,0.16),"hair":Color(0.09,0.09,0.10)}
}

func _ready() -> void:
 skeleton = Skeleton3D.new()
 skeleton.name = "Skeleton3D"
 add_child(skeleton)
 _bone("Hips", "", Vector3(0,0.9,0))
 _bone("Spine", "Hips", Vector3(0,0.32,0))
 _bone("Chest", "Spine", Vector3(0,0.30,0))
 _bone("Neck", "Chest", Vector3(0,0.17,0))
 _bone("Head", "Neck", Vector3(0,0.20,0))
 _bone("UpperArmL", "Chest", Vector3(-0.35,0.06,0))
 _bone("UpperArmR", "Chest", Vector3(0.35,0.06,0))
 _bone("LowerArmL", "UpperArmL", Vector3(-0.10,-0.36,0))
 _bone("LowerArmR", "UpperArmR", Vector3(0.10,-0.36,0))
 _bone("LegL", "Hips", Vector3(-0.16,-0.16,0))
 _bone("LegR", "Hips", Vector3(0.16,-0.16,0))
 _mesh("Hips",Vector3(0,0.05,0),Vector3(0.42,0.3,0.25),Color(0.16,0.21,0.31))
 _mesh("Spine",Vector3(0,0.12,0),Vector3(0.50,0.48,0.29),Color(0.15,0.32,0.42))
 _mesh("Chest",Vector3(0,0,0),Vector3(0.55,0.27,0.30),Color(0.15,0.32,0.42))
 for side in ["L","R"]:
  _mesh("UpperArm"+side,Vector3(0,-0.17,0),Vector3(0.20,0.38,0.20),Color(0.15,0.32,0.42))
  _mesh("LowerArm"+side,Vector3(0,-0.16,0),Vector3(0.16,0.35,0.16),Color(0.67,0.44,0.30))
  _mesh("Leg"+side,Vector3(0,-0.32,0),Vector3(0.22,0.72,0.24),Color(0.13,0.15,0.22))
 var attachment := BoneAttachment3D.new()
 attachment.bone_name = "Head"
 skeleton.add_child(attachment)
 face = FaceScript.new()
 face.name = "Face"
 face.position = Vector3(0,-1.65,0)
 attachment.add_child(face)
 apply_appearance()

func _bone(label: String, parent: String, offset: Vector3) -> void:
 var id := skeleton.get_bone_count()
 skeleton.add_bone(label)
 bones[label] = id
 if parent != "": skeleton.set_bone_parent(id,int(bones[parent]))
 skeleton.set_bone_rest(id,Transform3D(Basis.IDENTITY,offset))

func _mesh(bone_name: String, offset: Vector3, size: Vector3, tint: Color) -> void:
 var attachment := BoneAttachment3D.new()
 attachment.bone_name = bone_name
 skeleton.add_child(attachment)
 var visual := MeshInstance3D.new()
 var mesh := BoxMesh.new()
 mesh.size = size
 visual.mesh = mesh
 visual.position = offset
 var material := StandardMaterial3D.new()
 material.albedo_color = tint
 visual.material_override = material
 attachment.add_child(visual)


func configure(identity: String, clothing: String = "casual", hair: String = "short") -> void:
 character_id = identity if PALETTES.has(identity) else "protagonist"
 outfit = clothing if clothing in ["casual","jacket","work"] else "casual"
 hairstyle = hair if hair in ["short","long","curly"] else "short"
 if is_inside_tree() and skeleton != null: apply_appearance()

func apply_appearance() -> void:
 for node in appearance_nodes:
  if is_instance_valid(node): node.queue_free()
 appearance_nodes.clear()
 var palette: Dictionary = PALETTES.get(character_id,PALETTES["protagonist"])
 var shirt: Color = palette["shirt"]
 var pants: Color = palette["pants"]
 var hair: Color = palette["hair"]
 if outfit == "jacket": shirt = shirt.darkened(0.25)
 if outfit == "work": shirt = Color(0.64,0.56,0.25)
 _garment("Spine",Vector3(0,0.12,-0.02),Vector3(0.56,0.49,0.34),shirt)
 _garment("Chest",Vector3(0,0,-0.01),Vector3(0.60,0.28,0.35),shirt)
 for side in ["L","R"]:
  _garment("UpperArm"+side,Vector3(0,-0.16,0),Vector3(0.23,0.38,0.24),shirt)
  _garment("Leg"+side,Vector3(0,-0.33,0),Vector3(0.25,0.73,0.27),pants)
  _garment("Leg"+side,Vector3(0,-0.70,-0.06),Vector3(0.27,0.15,0.39),Color(0.09,0.09,0.11))
 if outfit == "jacket":
  _garment("Chest",Vector3(0,0,-0.21),Vector3(0.09,0.27,0.03),Color(0.83,0.78,0.67))
 if outfit == "work":
  _garment("Chest",Vector3(0,0,-0.21),Vector3(0.52,0.055,0.035),Color(0.9,0.8,0.25))
 _hair(hair)

func _garment(bone_name: String, offset: Vector3, size: Vector3, tint: Color) -> void:
 var attachment := BoneAttachment3D.new()
 attachment.bone_name = bone_name
 skeleton.add_child(attachment)
 appearance_nodes.append(attachment)
 var mesh_node := MeshInstance3D.new()
 var mesh := BoxMesh.new()
 mesh.size = size
 mesh_node.mesh = mesh
 mesh_node.position = offset
 var mat := StandardMaterial3D.new()
 mat.albedo_color = tint
 mat.roughness = 0.87
 mat.metallic = 0.0
 mat.uv1_scale = Vector3(2.0,2.0,1.0)
 if bone_name.begins_with("Leg"):
  mat.albedo_texture = DENIM
  mat.albedo_color = Color(0.9,0.9,0.9) if offset.y > -0.6 else tint
 elif bone_name in ["Spine","Chest","UpperArmL","UpperArmR"]:
  mat.albedo_texture = CANVAS if outfit == "work" else COTTON
  mat.albedo_color = Color(0.95,0.95,0.95)
 mesh_node.material_override = mat
 attachment.add_child(mesh_node)

func _hair(tint: Color) -> void:
 var attachment := BoneAttachment3D.new()
 attachment.bone_name = "Head"
 skeleton.add_child(attachment)
 appearance_nodes.append(attachment)
 var pieces := 7 if hairstyle == "curly" else 5
 for i in range(pieces):
  var piece := MeshInstance3D.new()
  var mesh := SphereMesh.new()
  mesh.radius = 0.13 if hairstyle == "curly" else 0.18
  mesh.height = 0.22 if hairstyle == "curly" else 0.18
  piece.mesh = mesh
  var angle := TAU * float(i) / float(pieces)
  piece.position = Vector3(cos(angle)*0.17,0.28,sin(angle)*0.14)
  var mat := StandardMaterial3D.new()
  mat.albedo_color = tint
  piece.material_override = mat
  attachment.add_child(piece)
 if hairstyle == "long":
  for side in [-1,1]:
   var lock := MeshInstance3D.new()
   var box := BoxMesh.new()
   box.size = Vector3(0.14,0.56,0.19)
   lock.mesh = box
   lock.position = Vector3(float(side)*0.25,-0.10,0.06)
   var mat := StandardMaterial3D.new()
   mat.albedo_color = tint
   lock.material_override = mat
   attachment.add_child(lock)

func perform(line: String, emotion: String = "") -> void:
 speaking = true
 motion = "talk"
 face.perform(line,emotion)

func stop() -> void:
 speaking = false
 motion = "idle"
 face.stop()

func set_movement(horizontal_speed: float, grounded: bool) -> void:
 if speaking: return
 speed = horizontal_speed
 motion = "jump" if not grounded else ("run" if speed > 7.0 else ("walk" if speed > 0.3 else "idle"))

func _process(delta: float) -> void:
 timer += delta
 var intensity := clampf(speed/10.0,0.0,1.0)
 var cycle := timer*(10.0 if motion == "run" else 6.0)
 var stride := sin(cycle)*0.55*intensity if motion in ["walk","run"] else 0.0
 _rotate("LegL",Vector3.RIGHT,stride,delta)
 _rotate("LegR",Vector3.RIGHT,-stride,delta)
 var arms := 0.0
 if motion == "talk": arms = 0.24 + 0.14*sin(timer*3.4)
 elif motion in ["walk","run"]: arms = -stride*0.6
 _rotate("UpperArmL",Vector3.RIGHT,arms,delta)
 _rotate("UpperArmR",Vector3.RIGHT,-arms,delta)
 _rotate("Spine",Vector3.FORWARD,0.025*sin(timer*1.5),delta)

func _rotate(label: String, axis: Vector3, angle: float, delta: float) -> void:
 var index: int = bones[label]
 var current := skeleton.get_bone_pose_rotation(index)
 var desired := Quaternion(axis,angle)
 skeleton.set_bone_pose_rotation(index,current.slerp(desired,clampf(delta*9.0,0.0,1.0)))
