# Roteiro da apresentação (02/12/2026)

Entrega do zip até 19h no virtual e apresentação na aula do mesmo dia. Entregar sem
apresentar (ou o contrário) zera o trabalho. A apresentação vale 3,0 e é **individual**:
cada um apresenta a sua parte, mas o professor pode perguntar sobre qualquer parte.

## Antes da aula

- [ ] Rodar `python empacotar.py` e enviar `dist/TrabalhoComputabilidade.zip`.
- [ ] Na máquina da apresentação, testar do zero seguindo o README (compilar, instalar
      o Flask, subir o servidor, abrir no navegador). Funciona sem internet.
- [ ] Deixar abertas as abas da seção "Demonstração" abaixo.
- [ ] Todos lerem o relatório inteiro e o `docs/formato.md`.

## Divisão (segue o roteiro do professor: simulador → execução → código → perguntas)

| Ordem | Quem | Slides | O que mostrar |
|---|---|---|---|
| 1 | João | 1 (capa) | Apresenta o grupo e o tema |
| 2 | João | 2 (arquitetura) + demo item 1 | As três partes (página, servidor, núcleo em C); no navegador: Salvar arquivo, Novo, Abrir arquivo |
| 3 | Bernardo | 3 (demonstração) itens 1 e 2 | Tela 1: campos da quíntupla, tabela e lista de transições, erro com destino `q99` |
| 4 | Lorenzo | 3 (demonstração) itens 3 a 6 | Tela 2 com o `binario_101_ou_00`: `1100` passo a passo (ε e árvore) até ACEITA, `10` REJEITADA e `1a` fora do alfabeto |
| 5 | Bernardo | 4 (servidor Flask) | `app.py` chamando o C com `subprocess` e as rotas |
| 6 | Pedro | 5 e 6 (código C) | `delta[e][s]` como conjunto e coluna `EPSILON`; `construir_arvore` e a árvore rodando no navegador |
| 7 | Todos | 7 (perguntas); 8 e 9 (reserva) | Respostas curtas nas notas do slide 7; os slides 8 (não determinismo) e 9 (fecho-ε) só se perguntarem |

## Demonstração sugerida

1. `?exemplo=numeros_reais` → tela de especificação; mostrar tabela, lista e o .afn gerado;
   salvar o arquivo, clicar em **Novo** e abrir de novo.
2. Introduzir um erro (destino `q99`) e mostrar a mensagem do C.
3. `?exemplo=binario_101_ou_00&sentenca=1100`: no passo 0 o fecho-ε já dá {s, a0, b0}
   (o ε escolhe a condição); com **Próximo**, a árvore se divide a cada passo.
4. Até o fim de `1100`: um caminho chega em `b2`, que é final: ACEITA.
5. `10` no mesmo autômato: nenhum caminho termina em estado final: REJEITADA.
6. `1a`: símbolo fora do alfabeto, recusado antes de executar.

## Perguntas prováveis (todos devem saber responder)

- **Como o não determinismo é tratado?** Por conjuntos de estados (todos os caminhos ao
  mesmo tempo) para o resultado e os passos; e por uma árvore de configurações
  (estado, posição) para mostrar cada escolha. Ver `src/simulador.c`.
- **Por que não backtracking ou conversão para AFD?** Backtracking pode ser exponencial
  e mostra um caminho por vez; o AFD esconde as escolhas que precisamos mostrar.
- **O que é fecho-ε e como evitar laço infinito num ciclo de ε?** Estados alcançáveis só
  com ε; um estado só entra na pilha se ainda não está no conjunto.
- **E se a árvore ficar enorme?** Limite de 3000 nós, aviso na tela; o resultado vem dos
  conjuntos e continua correto.
- **Onde está a lógica?** Só no C. O servidor só grava o texto num arquivo temporário e
  chama o executável; a página só mostra o JSON.
- **Quando a sentença é aceita?** Depois de lida inteira, se algum estado ativo é final.
- **Formato do arquivo?** Texto: `alfabeto`, `estados`, `inicial`, `finais`, `transicoes`
  com linhas `origem símbolos -> destinos`; `&` é ε.
