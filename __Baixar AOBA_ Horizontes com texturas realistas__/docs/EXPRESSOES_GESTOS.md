# Expressões faciais e gestos

Implementação procedural inicial em `scripts/character_expression.gd`.

- Rosto geométrico com olhos, sobrancelhas e boca animáveis.
- Estados: neutral, worried, serious, relieved.
- Inferência determinística por palavras-chave do diálogo, sem IA online.
- Boca abre e fecha durante a fala (não é sincronização fonética).
- Braços realizam gestos simples de ênfase durante a fala.
- Expressões são disparadas pelo sistema cinematográfico e encerradas ao trocar interlocutor.

**Limitações:** modelos geométricos provisórios; não há rig humanoide, blend shapes, sincronização labial real, captura facial ou animações de corpo completo. Não validado em Godot.

**Teste manual:** conversar com Lia e Caio, observar troca de falante, sobrancelhas, boca e braços, conferir retorno ao estado neutro após a cena.
