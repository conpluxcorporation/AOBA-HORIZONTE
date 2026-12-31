# Personagens 3D com esqueleto

## Implementação inicial
- `Skeleton3D` com 11 ossos hierárquicos: quadril, coluna, peito, pescoço, cabeça, braços e pernas.
- `BoneAttachment3D` associa geometrias rígidas a cada osso.
- Animação procedural de caminhada, corrida, salto (estado), repouso e fala.
- Rosto procedural anterior vinculado ao osso da cabeça.
- Controle de movimento do jogador atualiza estado de animação.
- Cenas cinematográficas acionam gestos e expressões.

## Limitações
Não há skinning deformável, IK, interpolação por AnimationTree, mocap, modelos realistas, animação de dedos, pés ou rotação de cabeça para o alvo. O estado de salto não tem pose específica ainda. A geometria é provisória. Não testado na engine.

## Testes de aceitação
1. Abrir Godot 4.2.2 e verificar erros de parsing.
2. Caminhar e correr, observar alternância de braços/pernas.
3. Iniciar diálogo com Lia e verificar rosto e gestos.
4. Encerrar diálogo, confirmar retorno a idle.
5. Verificar colisões e posicionamento de câmera.
