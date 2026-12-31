# AOBA: Horizontes

Projeto inicial de jogo 3D para Godot 4.2.2, em português brasileiro.

## Estado honesto
Implementados em código: movimentação 3D, câmera orbital com mouse, pulo, corrida, colisão, bairro procedural, oito pontos de descoberta, recompensa em créditos, relógio de jogo e salvamento/carregamento manual versionado.

Não implementados: campanha, NPCs, IA, veículos, economia comercial, combate, clima visual, streaming, menus completos, áudio, inventário, animações e demais recursos do GDD. A geometria é temporária.

## Executar
1. Instale Godot 4.2.2.
2. Abra `project.godot` no editor.
3. Execute com F6 na cena ou F5 no projeto.
4. Use WASD, mouse, Shift, Espaço, E, F5 e F9.

## GitHub
Crie um repositório vazio, envie estes arquivos para a branch principal e abra Actions. O workflow tenta validar e exportar a versão Linux. Ainda não foi executado em GitHub Actions; falhas eventuais devem ser corrigidas com os logs do CI.

## Meta de 1 GB
Tamanho-alvo da distribuição final, não requisito do código inicial. Não serão inseridos arquivos artificiais para atingir o tamanho.

## Missão 01
Ecos do Desaparecimento: quatro etapas, escolha final, recompensa única e persistência. Veja docs/MISSAO_01.md. Ainda sem validação na engine.

## Diálogos completos
Arquivo data/dialogues.json, avanço por E e roteiro em docs/DIALOGOS_MISSAO01.md.

## Cenas cinematográficas
Câmera alternada, legendas e bloqueio de movimentação em scripts/cinematic_dialogue.gd. Veja docs/CINEMATICAS.md. Requer validação na Godot.

## Expressões e gestos
Animação procedural de boca, sobrancelhas e braços ligada ao diálogo. Veja docs/EXPRESSOES_GESTOS.md.

## Esqueletos 3D
Rig procedural Skeleton3D com 11 ossos, malhas anexadas e estados de movimento/fala. Consulte docs/ESQUELETO_ANIMACOES.md.

## Roupas e cabelos
Três roupas e três estilos de cabelo procedurais, integrados ao rig. Consulte docs/ROUPAS_CABELOS.md.

## Texturas de tecido
Algodao, denim e lona em assets/textures. Consulte docs/TEXTURAS.md. Visual in this file was generated with Microsoft Copilot.
