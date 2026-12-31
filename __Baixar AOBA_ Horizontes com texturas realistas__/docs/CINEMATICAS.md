# Sistema cinematográfico de diálogos

## Implementado em código
- Caixa de diálogo em tela com nome do interlocutor, legenda e contador.
- Alternância de enquadramento entre protagonista e interlocutor com interpolação de câmera.
- Bloqueio da movimentação durante conversas.
- Avanço manual por E, Enter ou Espaço.
- Retorno à câmera de jogo e conclusão da etapa somente após a última fala.
- Integração com diálogos JSON e a missão 01.

## Limitações
Não há animação labial, vozes, gestos, retratos ou opções de resposta em tela. A escolha narrativa permanece por interação com Lia ou Investigador. Câmeras são calculadas proceduralmente, sem checagem de oclusão. Não testado na engine.

## Testes manuais necessários
1. Iniciar diálogo com Lia, verificar câmera e bloqueio de movimento.
2. Avançar até a última fala e verificar progressão da missão.
3. Testar conversa com o transmissor e evidência.
4. Testar os dois desfechos e a recompensa única.
5. Salvar e carregar após a conclusão.
6. Verificar enquadramentos em diferentes resoluções.
