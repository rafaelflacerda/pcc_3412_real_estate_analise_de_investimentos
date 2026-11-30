# Cores do painel em Lua: tema Dracula Classic

| Nome | Uso | Cor (0xRRGGBB) | R, G, B |
|---|---|---|---|
| `fundo` | fundo da tela, miolo das caixas, texto sobre faixa colorida | 0x282A36 | 40, 42, 54 |
| `foco` | miolo do campo com foco | 0x353747 | 53, 55, 71 |
| `selecao` | barra de título, faixa neutra | 0x44475A | 68, 71, 90 |
| `texto` | valores | 0xF8F8F2 | 248, 248, 242 |
| `rotulo` | rótulos | 0xBD93F9 | 189, 147, 249 |
| `destaque` | cursor, contorno do campo com foco, indicador da tela atual | 0x8BE9FD | 139, 233, 253 |
| `ok` | faixa OK | 0x50FA7B | 80, 250, 123 |
| `aviso` | faixa e valores de aviso | 0xFFB86C | 255, 184, 108 |
| `falha` | faixa e valores de falha | 0xFF5555 | 255, 85, 85 |
| `anterior` | linha "Anterior" | 0xF1FA8C | 241, 250, 140 |
| `ajuda` | linha de ajuda, indicadores inativos | 0x6272A4 | 98, 114, 164 |
| `titulo` | título das caixas | 0xFF79C6 | 255, 121, 198 |
| `contorno` | contorno de caixas e campos | 0x44475A | 68, 71, 90 |
| `barraTexto` | nome da tela na barra de título | 0x8BE9FD | 139, 233, 253 |

## Regras de uso

- A cor é aplicada com três argumentos: `gc:setColorRGB(r, g, b)`.
- `ajuda` só vai em texto que não precisa ser lido na prova, porque tem baixo contraste sobre o `fundo`.
- Se o contorno não aparecer no aparelho, troque `contorno` para 0x6272A4.