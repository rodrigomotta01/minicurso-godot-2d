# Jogo Minicurso — Criando Jogos 2D com Godot

Projeto de jogo de plataforma 2D desenvolvido na **Godot Engine** para apresentação no minicurso **Criando Jogos 2D com Godot**.

## Sobre o jogo

Um jogo de plataforma 2D em pixel art (resolução base `320x180`, escalada em modo inteiro para `1280x720`) que demonstra conceitos fundamentais de desenvolvimento de jogos 2D na Godot 4:

- **Movimentação do jogador (`CharacterBody2D`)**: corrida, pulo com *coyote time* e *jump buffer* (`0.15s` de tolerância), além de máquina de estados para alternar animações (`parado`, `correndo`, `pulando`, `caindo`).
- **Inimigos com patrulha**: movimentação automática com detecção de bordas via `RayCast2D` e colisão com paredes, possuindo `Hitbox` (reinicia a fase ao tocar no jogador) e `Hurtbox` (permite derrotar o inimigo pulando em sua cabeça).
- **Coletáveis e progressão**: moedas coletáveis (`Area2D`), zona de morte (`ZonaMorte`) e área de fim de fase que leva à tela de vitória (`vitoria.tscn`).

## Controles

| Tecla | Ação |
| --- | --- |
| `A` | Mover para a esquerda |
| `D` | Mover para a direita |
| `Espaço` | Pular |

## Estrutura do projeto

```text
jogo-minicurso/
├── Scenes/                  # Cenas (.tscn) e scripts (.gd) do jogo
│   ├── fase_teste.tscn      # Fase principal
│   ├── character_body_2d.*  # Cena e script do jogador
│   ├── inimigo.tscn         # Cena do inimigo
│   ├── hitbox.gd            # Área de dano do inimigo
│   ├── hurtbox.gd           # Área vulnerável na cabeça do inimigo
│   ├── moeda.*              # Cena e script das moedas
│   ├── final_fase.gd        # Gatilho de conclusão da fase
│   ├── zona_morte.gd        # Gatilho de queda/morte
│   └── vitoria.tscn         # Tela de vitória
├── Sprites/                 # Sprites do jogador, inimigo, moedas, tiles e cenário
├── character_body_2d.gd     # Script de patrulha do inimigo
├── export_presets.cfg       # Configurações de exportação
└── project.godot            # Configurações do projeto (Godot 4.7, GL Compatibility)
```

## Como executar

1. Clone este repositório:
   ```bash
   git clone https://github.com/rodrigomotta01/minicurso-godot-2d.git
   ```
2. Abra a **Godot Engine** (versão `4.7` ou compatível).
3. Clique em **Importar** e selecione o arquivo `project.godot` na raiz do projeto.
4. Pressione `F5` (ou clique em **Executar Projeto**) para jogar.
