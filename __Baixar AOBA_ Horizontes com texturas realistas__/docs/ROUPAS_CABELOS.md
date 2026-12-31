# Roupas e cabelos procedurais

## Implementado em código
- Roupas ligadas a ossos do tronco, braços e pernas por BoneAttachment3D.
- Três conjuntos: casual, jacket e work, com cores por personagem.
- Três cortes: short, long e curly, gerados por malhas geométricas.
- Calçados, detalhe de jaqueta e faixa refletiva de uniforme.
- Configuração de protagonista, Lia e Caio via `configure()`.
- Troca de visual em tempo de execução com `apply_appearance()`.

## Limitações
Não são modelos realistas, não há tecido deformável, física de cabelo, textura PBR artística ou interface de guarda-roupa. `appearance_presets.json` documenta as escolhas, mas ainda não é carregado automaticamente. O código não foi validado na Godot.

## Testes
1. Abrir Godot e conferir parsing de scripts.
2. Inspecionar roupas e cabelo dos três personagens.
3. Verificar anexos acompanhando a caminhada e os gestos.
4. Alternar presets pelo editor ou script e verificar substituição.
