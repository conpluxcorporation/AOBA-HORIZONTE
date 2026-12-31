extends Node3D
const RigScript = preload("res://scripts/character_rig.gd")
# Geometria procedural inicial. Nao representa o mundo final.
func _ready() -> void:
 _box("Solo", Vector3(0,-0.5,0), Vector3(130,1,130), Color(0.22,0.38,0.24), true)
 _box("Avenida", Vector3(0,0.015,0), Vector3(12,0.05,125), Color(0.13,0.14,0.16), false)
 _box("Rua", Vector3(0,0.02,0), Vector3(125,0.05,10), Color(0.13,0.14,0.16), false)
 for i in range(24):
  var x: float = float((i % 6) * 17 - 44)
  var z: float = float((i / 6) * 24 - 39)
  if absf(x) < 9 or absf(z) < 7: continue
  var height: float = 4.0 + float(i % 4) * 2.0
  _box("Predio_%d" % i, Vector3(x,height/2,z), Vector3(9,height,11), Color(0.36 + 0.05 * (i % 3),0.39,0.43), true)
 # Personagens e pistas interativas da missao inicial.
 _mission_marker("Lia",Vector3(-5,0,-45),Color(0.2,0.85,0.95))
 _mission_marker("Sinal",Vector3(5,0,-32),Color(1,0.45,0.1))
 _mission_marker("Evidencia",Vector3(-5,0,-19),Color(0.9,0.2,0.9))
 _mission_marker("Investigador",Vector3(5,0,-6),Color(0.3,0.5,1))
 for i in range(8):
  var marker := Node3D.new()
  marker.name = "Ponto_%02d" % i
  marker.position = Vector3(-5 if i % 2 == 0 else 5, 0, -45 + i * 13)
  marker.add_to_group("interactable")
  add_child(marker)
  var visual := MeshInstance3D.new()
  visual.name = "Marker"
  var mesh := SphereMesh.new()
  mesh.radius = 0.6
  mesh.height = 1.2
  visual.mesh = mesh
  visual.position.y = 1.2
  var mat := StandardMaterial3D.new()
  mat.albedo_color = Color(1,0.75,0.12)
  mat.emission_enabled = true
  mat.emission = Color(0.6,0.35,0.02)
  visual.material_override = mat
  marker.add_child(visual)
 var sun := DirectionalLight3D.new()
 sun.rotation_degrees = Vector3(-50,-25,0)
 add_child(sun)
 var environment := WorldEnvironment.new()
 var env := Environment.new()
 env.background_mode = Environment.BG_COLOR
 env.background_color = Color(0.49,0.68,0.83)
 env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
 env.ambient_light_color = Color(0.75,0.78,0.85)
 environment.environment = env
 add_child(environment)

func _box(label: String, center: Vector3, size: Vector3, color: Color, solid: bool) -> void:
 var mesh_node := MeshInstance3D.new()
 mesh_node.name = label
 var box := BoxMesh.new()
 box.size = size
 mesh_node.mesh = box
 mesh_node.position = center
 var mat := StandardMaterial3D.new()
 mat.albedo_color = color
 mesh_node.material_override = mat
 add_child(mesh_node)
 if solid:
  var static_body := StaticBody3D.new()
  static_body.position = center
  var collision := CollisionShape3D.new()
  var shape := BoxShape3D.new()
  shape.size = size
  collision.shape = shape
  static_body.add_child(collision)
  add_child(static_body)

func _mission_marker(identifier: String, location: Vector3, tint: Color) -> void:
 var node := Node3D.new()
 node.name = identifier
 node.position = location
 node.add_to_group("interactable")
 add_child(node)
 var visual := MeshInstance3D.new()
 visual.name = "Marker"
 var mesh := CapsuleMesh.new()
 mesh.radius = 0.45
 mesh.height = 1.8
 visual.mesh = mesh
 visual.position.y = 0.95
 var mat := StandardMaterial3D.new()
 mat.albedo_color = tint
 visual.material_override = mat
 node.add_child(visual)
 if identifier in ["Lia","Investigador"]:
  visual.visible = false
  var face := RigScript.new()
  if identifier == "Lia":
   face.configure("lia","casual","long")
  else:
   face.configure("caio","work","short")
  face.name = "Expression"
  node.add_child(face)
