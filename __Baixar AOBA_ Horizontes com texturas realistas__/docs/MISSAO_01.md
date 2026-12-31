# Missão 01: Ecos do Desaparecimento

**Status:** implementação inicial em código; ainda sem teste de execução na Godot.

## Enredo
Lia pede ajuda para investigar o desaparecimento de Rafael. Um transmissor revela a localização de um registro sobre entregas industriais clandestinas. O jogador escolhe entre entregar a prova à comunidade ou às autoridades.

## Fluxo e coordenadas
1. Lia (-5,0,-45): aceitar investigação.
2. Sinal (5,0,-32): identificar esconderijo.
3. Evidência (-5,0,-19): recolher registro.
4. Lia (-5,0,-45) ou Investigador (5,0,-6): escolha irreversível, recompensa de 150 créditos.

## Persistência
Estado de missão (etapa, desfecho e histórico) no salvamento JSON versão 2. Saves versão 1 são aceitos e iniciam a missão no estágio zero.

## Critérios de teste manual
- Interações fora da ordem não avançam a missão.
- Interações válidas avançam uma etapa por vez.
- A recompensa de 150 créditos só é entregue uma vez.
- Ambas as escolhas resultam em desfechos diferentes.
- F5 salva e F9 restaura etapa, escolha, créditos e posição.
- Interação após conclusão não duplica a recompensa.

## Limitações
Ainda não há diálogos ramificados em interface própria, animações, dublagem, diário navegável ou repercussões em NPCs. A consequência é registrada para uso nas próximas missões.
