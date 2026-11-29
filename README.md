# Hub de Melhoria Pessoal

Planner de melhoria pessoal com avatar gamificado: metas, rotina e hábitos,
diário de evolução e sistema de XP/níveis.

Projeto da disciplina de Desenvolvimento Web Front-End 2, com planos de evoluir
para um produto Web/Desktop com banco de dados.

## Stack

- React + Vite + TypeScript
- React Router, Zustand, Tailwind CSS (planejados)

## Arquitetura

Organização por funcionalidades (feature-based), com a camada de dados isolada
pelo padrão Repository, para trocar o armazenamento local por uma API no futuro.

```
src/
├── app/        # providers, rotas, layout principal
├── features/   # avatar, routine, goals, journal
├── shared/     # ui, lib, types
└── data/       # repositories (interfaces) e local (implementação atual)
```

## Design

Foram avaliadas três direções de layout (painel com sidebar, gamificado e
minimalista). A escolhida foi a **gamificada (tema escuro)**, por dar destaque
ao avatar e ao sistema de XP, que são o diferencial do projeto.

| Item          | Definição                                                     |
| ------------- | ------------------------------------------------------------- |
| Navegação     | Barra superior (Base, Missões, Metas, Diário, Conquistas)     |
| Fundo / cards | `#12131C` / `#1C1E2B`                                         |
| Destaques     | Âmbar `#F5B83D` (XP), roxo `#8B7CFF` (avatar)                 |
| Tipografia    | Space Grotesk (títulos) e Inter (texto)                       |

### Regras de comportamento definidas

- **Missões do dia:** cada missão tem uma caixa de seleção. Ao marcar, a missão
  é concluída, o XP é creditado e ela sai da lista do dia.

## Histórico de implementação

### v0.1 - Estrutura inicial
- Criação do projeto com Vite (react-ts)
- Definição da estrutura de pastas por features

### v0.2 - Layout e index.html
- Comparação de três opções de layout e escolha da versão gamificada (escura)
- `index.html` com metadados em pt-BR, `theme-color`, favicon provisório,
  fontes (Space Grotesk e Inter) e fundo escuro para evitar flash branco
- Definida a regra de conclusão das missões do dia