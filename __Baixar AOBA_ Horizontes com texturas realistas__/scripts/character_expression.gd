extends Node3D
# Rosto e gestos procedurais temporarios, sem modelos externos.
var left_brow: Node3D
var right_brow: Node3D
var mouth: Node3D
var left_arm: Node3D
var right_arm: Node3D
var elapsed := 0.0
var speaking := false
var mood := "neutral"
var gesture := "idle"
var expression_strength := 0.0

func _ready() -> void:
 var skin := Color(0.73,0.49,0.35)
 _part("Head",Vector3(0,1.65,0),Vector3(0.52,0.62,0.45),skin)
 _part("Nose",Vector3(0,1.62,-0.25),Vector3(0.09,0.14,0.11),skin)
 for side in [-1,1]:
  _part("Eye",Vector3(side*0.14,1.73,-0.235),Vector3(0.075,0.065,0.035),Color(0.05,0.08,0.11))
 left_brow = _part("BrowL",Vector3(-0.14,1.85,-0.25),Vector3(0.17,0.027,0.03),Color(0.12,0.08,0.07))
 right_brow = _part("BrowR",Vector3(0.14,1.85,-0.25),Vector3(0.17,0.027,0.03),Color(0.12,0.08,0.07))
 mouth = _part("Mouth",Vector3(0,1.47,-0.24),Vector3(0.18,0.025,0.035),Color(0.27,0.09,0.11))
 left_arm = _part("ArmL",Vector3(-0.43,0.96,0),Vector3(0.19,0.65,0.21),skin)
 right_arm = _part("ArmR",Vector3(0.43,0.96,0),Vector3(0.19,0.65,0.21),skin)

func _part(label: String, position_value: Vector3, size: Vector3, color: Color) -> MeshInstance3D:
 var node := MeshInstance3D.new()
 node.name = label
 var box := BoxMesh.new()
 box.size = size
 node.mesh = box
 node.position = position_value
 var mat := StandardMaterial3D.new()
 mat.albedo_color = color
 node.material_override = mat
 add_child(node)
 return node

func perform(line: String, emotion: String = "") -> void:
 speaking = true
 mood = emotion if emotion != "" else infer_emotion(line)
 gesture = "explain" if line.length() > 80 else "emphasis"
 expression_strength = 1.0

func stop() -> void:
 speaking = false
 mood = "neutral"
 gesture = "idle"

func infer_emotion(line: String) -> String:
 var text := line.to_lower()
 if "desapare" in text or "perigo" in text or "não voltou" in text: return "worried"
 if "obrigad" in text or "encontrei" in text: return "relieved"
 if "suspeit" in text or "clandestin" in text or "investiga" in text: return "serious"
 return "neutral"

func _process(delta: float) -> void:
 elapsed += delta
 expression_strength = move_toward(expression_strength,1.0 if speaking else 0.0,delta*3.0)
 var brow_angle := 0.0
 if mood == "worried": brow_angle = 0.24
 if mood == "serious": brow_angle = -0.16
 if mood == "relieved": brow_angle = 0.08
 left_brow.rotation.z = lerpf(left_brow.rotation.z,brow_angle*expression_strength,delta*8)
 right_brow.rotation.z = lerpf(right_brow.rotation.z,-brow_angle*expression_strength,delta*8)
 var opening := 0.025 + (0.045 + 0.045*absf(sin(elapsed*11.0))) * expression_strength if speaking else 0.025
 mouth.scale.y = lerpf(mouth.scale.y,opening/0.025,delta*12)
 var arm_motion := sin(elapsed*3.5)*0.22*expression_strength
 left_arm.rotation.z = lerpf(left_arm.rotation.z,(-0.35+arm_motion)*expression_strength,delta*5)
 right_arm.rotation.z = lerpf(right_arm.rotation.z,(0.35-arm_motion)*expression_strength,delta*5)
