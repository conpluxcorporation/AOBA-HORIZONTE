extends Node
signal changed
const REWARD := 150
var stage := 0
var outcome := ""
var journal: Array[String] = []
const OBJECTIVES := ["Fale com Lia no marcador amarelo ao sul.","Investigue o ultimo sinal de Rafael.","Recupere o registro escondido.","Decida: entregue a Lia ou ao investigador.","Missao concluida."]

func objective() -> String:
 return OBJECTIVES[clampi(stage, 0, 4)]

func interact(identifier: String) -> Dictionary:
 var message := "Este local nao faz parte do objetivo atual."
 var reward := 0
 if stage == 0 and identifier == "Lia":
  stage = 1
  message = "LIA: Rafael desapareceu depois de investigar o deposito. Encontre o ultimo sinal dele."
 elif stage == 1 and identifier == "Sinal":
  stage = 2
  message = "REGISTRO: O transmissor aponta para um esconderijo proximo."
 elif stage == 2 and identifier == "Evidencia":
  stage = 3
  message = "EVIDENCIA: Um registro indica entregas noturnas nao declaradas. A quem confiar?"
 elif stage == 3 and identifier in ["Lia", "Investigador"]:
  stage = 4
  outcome = "comunidade" if identifier == "Lia" else "autoridades"
  reward = REWARD
  message = "MISSAO CONCLUIDA: Registro entregue a %s. +%d creditos. Consequencia: %s." % [identifier, REWARD, outcome]
 elif stage == 4:
  message = "A investigacao inicial terminou. Sua escolha foi registrada."
 journal.append(message)
 changed.emit()
 return {"message":message,"reward":reward}

func export_state() -> Dictionary:
 return {"stage":stage,"outcome":outcome,"journal":journal}

func import_state(data: Dictionary) -> void:
 stage = clampi(int(data.get("stage",0)),0,4)
 outcome = str(data.get("outcome",""))
 journal.clear()
 for entry in data.get("journal",[]): journal.append(str(entry))
 changed.emit()
