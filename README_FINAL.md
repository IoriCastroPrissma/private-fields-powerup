# Private Fields - Trello Power-Up

## O que é o Private Fields?

**Private Fields** é um Power-Up para Trello que permite criar campos personalizados ilimitados dentro de cartões Trello, sem depender do sistema nativo de Custom Fields da plataforma. Este Power-Up foi desenvolvido como uma extensão real do Trello, funcionando completamente dentro da aplicação, sem necessidade de sistemas externos ou SaaS separado.

### Características Principais

| Funcionalidade | Descrição |
|---|---|
| **Campos Ilimitados** | Crie quantos campos personalizados precisar por cartão |
| **Grupos de Campos** | Organize campos relacionados em grupos lógicos |
| **7 Tipos de Campo** | Texto curto, texto longo, número, data, checkbox, dropdown, múltipla escolha |
| **Persistência Nativa** | Todos os dados são armazenados diretamente no Trello usando `pluginData` |
| **Interface Intuitiva** | Abas para cada grupo, visualização clara de campos |
| **Validação de Campos** | Suporte a campos obrigatórios com indicadores visuais |
| **Sem Banco de Dados Externo** | Tudo funciona dentro do Trello - dados perseveram com seus cartões |

### Funcionalidades em Desenvolvimento

- **Templates**: Conjuntos pré-configurados de campos para setup rápido
- **Campos Dependentes**: Mostrar/ocultar campos baseado em valores de outros campos
- **Exportação Excel**: Exportar todos os dados de campos para planilhas
- **Drag & Drop**: Reordenar campos e grupos visualmente

---

## Arquitetura Técnica

### Stack Tecnológico

O Power-Up foi desenvolvido utilizando:

- **Frontend**: React 19 com TypeScript
- **Styling**: Tailwind CSS 4 + shadcn/ui
- **Build Tool**: Vite
- **API**: Trello Power-Up API
- **Persistência**: Trello's pluginData (sem banco de dados externo)

### Estrutura de Arquivos

```
private-fields-powerup/
├── client/
│   ├── public/
│   │   ├── manifest.json           # Configuração do Power-Up
│   │   └── __manus__/              # Arquivos internos
│   ├── src/
│   │   ├── contexts/
│   │   │   ├── ThemeContext.tsx    # Gerenciamento de tema
│   │   │   └── TrelloContext.tsx   # Estado global do Power-Up
│   │   ├── lib/
│   │   │   └── trello.ts           # Wrapper da Trello API
│   │   ├── pages/
│   │   │   ├── CardView.tsx        # Interface de edição de cartões
│   │   │   ├── BoardSettings.tsx   # Interface de configuração
│   │   │   └── NotFound.tsx        # Página 404
│   │   ├── components/
│   │   │   └── ui/                 # Componentes shadcn/ui
│   │   ├── App.tsx                 # Roteamento principal
│   │   ├── main.tsx                # Entry point React
│   │   └── index.css               # Estilos globais
│   ├── index.html                  # HTML principal (carrega Trello API)
│   └── vite.config.ts              # Configuração do Vite
├── dist/public/                    # Arquivos construídos (prontos para deploy)
├── server/                         # Placeholder para compatibilidade
├── shared/                         # Tipos compartilhados
├── DEPLOYMENT_GUIDE.md             # Guia passo a passo de implantação
├── INSTALLATION_GUIDE.md           # Guia detalhado de instalação
├── QUICK_START.md                  # Guia rápido (5 minutos)
├── SETUP.sh                        # Script de setup automatizado
└── package.json                    # Dependências do projeto
```

### Fluxo de Dados

```
┌─────────────────────────────────────────────────────────────┐
│                    Trello Power-Up                           │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  ┌──────────────────┐         ┌──────────────────┐          │
│  │   Board View     │         │   Card View      │          │
│  │                  │         │                  │          │
│  │ - Field Groups   │         │ - Edit Fields    │          │
│  │ - Add Fields     │         │ - Save Values    │          │
│  │ - Configure      │         │ - Validation     │          │
│  └────────┬─────────┘         └────────┬─────────┘          │
│           │                            │                     │
│           └────────────┬───────────────┘                     │
│                        │                                     │
│                   TrelloContext                              │
│                   (State Management)                         │
│                        │                                     │
│           ┌────────────┴────────────┐                        │
│           │                         │                        │
│      ┌────▼────┐             ┌─────▼──────┐                │
│      │ t.set() │             │  t.get()   │                │
│      │ (Save)  │             │  (Load)    │                │
│      └────┬────┘             └─────┬──────┘                │
│           │                         │                        │
│           └────────────┬────────────┘                        │
│                        │                                     │
│              Trello pluginData Storage                       │
│              (Board & Card Scope)                            │
│                                                               │
└─────────────────────────────────────────────────────────────┘
```

### Armazenamento de Dados

Todos os dados são armazenados diretamente no Trello usando o sistema nativo de `pluginData`:

**Configuração do Quadro** (Escopo: `board`):
```javascript
{
  groups: [
    { id: "...", name: "Project Info", order: 0 },
    { id: "...", name: "Team Details", order: 1 }
  ],
  fields: [
    { id: "...", name: "Priority", type: "dropdown", groupId: "...", order: 0 },
    { id: "...", name: "Budget", type: "number", groupId: "...", order: 1 }
  ],
  templates: [],
  settings: { ... }
}
```

**Valores de Cartão** (Escopo: `card`):
```javascript
{
  cardId: "...",
  values: [
    { fieldId: "...", value: "High", updatedAt: 1717336800000 },
    { fieldId: "...", value: 5000, updatedAt: 1717336800000 }
  ],
  createdAt: 1717336800000
}
```

**Limite de Armazenamento**: Trello permite até 4KB por chave de armazenamento. O Power-Up utiliza estruturas compactas para otimizar o espaço.

---

## Instalação e Implantação

### Pré-requisitos

- Conta Trello com acesso de administrador a um Time
- Conta GitHub (para hospedagem via GitHub Pages)
- Node.js 18+ (para desenvolvimento local)

### Processo de Implantação Rápido (5 Minutos)

#### 1. Construir o Projeto

O projeto já foi construído e está pronto em `dist/public/`.

```bash
# Se precisar reconstruir:
cd /home/ubuntu/private-fields-powerup
pnpm build
```

#### 2. Hospedar Online

**Opção A: GitHub Pages (Recomendado)**

```bash
# Criar repositório no GitHub: https://github.com/new
# Nome: private-fields-powerup

# Clonar e fazer upload
git clone https://github.com/SEU_USUARIO/private-fields-powerup.git
cd private-fields-powerup
cp -r /home/ubuntu/private-fields-powerup/dist/public/* .
touch .nojekyll
git add .
git commit -m "Initial Power-Up deployment"
git push origin main

# Ativar GitHub Pages:
# Settings → Pages → Deploy from a branch → main / (root)
```

Sua URL será: `https://SEU_USUARIO.github.io/private-fields-powerup/index.html`

#### 3. Registrar no Trello

1. Ir para https://trello.com/power-ups/admin
2. Clicar em "Create a New Power-Up"
3. Preencher:
   - **Name**: Private Fields
   - **Connector URL**: Sua URL do passo 2
4. Clicar em "Create"

#### 4. Instalar no Time

1. Abrir um quadro Trello
2. Clicar em "Power-Ups" → "Custom"
3. Procurar por "Private Fields"
4. Clicar em "Enable"

#### 5. Começar a Usar

1. Clicar no botão "Private Fields" no quadro
2. Ir para "Board Settings"
3. Criar um grupo de campos
4. Adicionar campos personalizados
5. Clicar em "Save Configuration"

**Pronto!** ✅

Para instruções detalhadas, veja `DEPLOYMENT_GUIDE.md`.

---

## Como Usar o Power-Up

### Configurar Campos (Admin)

1. **Abrir Board Settings**
   - Clicar no botão "Private Fields" no quadro
   - Ir para a aba "Board Settings"

2. **Criar Grupos de Campos**
   - Preencher "Group Name"
   - Opcional: adicionar descrição
   - Clicar em "Add Group"

3. **Adicionar Campos**
   - Selecionar um grupo
   - Preencher nome do campo
   - Escolher tipo (texto, número, data, etc.)
   - Clicar em "Add Field"

4. **Salvar Configuração**
   - Clicar em "Save Configuration"

### Editar Dados de Cartão (Usuário)

1. **Abrir um Cartão**
   - Clicar em um cartão no quadro

2. **Acessar Private Fields**
   - Clicar no botão "Private Fields"
   - Ir para a aba "Card View"

3. **Preencher Campos**
   - Cada grupo aparece em uma aba
   - Preencher os campos conforme necessário

4. **Salvar Alterações**
   - Clicar em "Save Changes"

### Tipos de Campo Disponíveis

| Tipo | Descrição | Exemplo |
|------|-----------|---------|
| **Texto Curto** | Entrada de texto simples | "João Silva" |
| **Texto Longo** | Área de texto multi-linha | Descrições, notas |
| **Número** | Valores numéricos | 100, 5000, 3.14 |
| **Data** | Seletor de data | 2024-06-02 |
| **Checkbox** | Valor booleano | Sim/Não |
| **Dropdown** | Seleção única | Prioridade: Alta/Média/Baixa |
| **Múltipla Escolha** | Múltiplas seleções | Tags, categorias |

---

## Desenvolvimento Local

### Setup de Desenvolvimento

```bash
cd /home/ubuntu/private-fields-powerup

# Instalar dependências
pnpm install

# Iniciar servidor de desenvolvimento
pnpm dev

# Acessar em http://localhost:3000
```

### Estrutura de Componentes

**Contextos** (`src/contexts/`):
- `TrelloContext.tsx`: Gerencia estado global, carregamento de configuração e valores de cartão
- `ThemeContext.tsx`: Gerencia tema claro/escuro

**Páginas** (`src/pages/`):
- `BoardSettings.tsx`: Interface para configurar grupos e campos
- `CardView.tsx`: Interface para editar valores de cartão
- `NotFound.tsx`: Página 404

**Biblioteca** (`src/lib/`):
- `trello.ts`: Wrapper da Trello API, funções de persistência

**Componentes** (`src/components/`):
- Componentes reutilizáveis do shadcn/ui

### Adicionando Novos Tipos de Campo

Para adicionar um novo tipo de campo:

1. Adicionar tipo em `lib/trello.ts`:
```typescript
export type FieldType = '...' | 'novo-tipo';
```

2. Adicionar ao array `FIELD_TYPES` em `pages/BoardSettings.tsx`

3. Adicionar renderização em `pages/CardView.tsx`:
```tsx
{field.type === 'novo-tipo' && (
  // Componente de entrada
)}
```

### Build para Produção

```bash
pnpm build
```

Os arquivos construídos estarão em `dist/public/`.

---

## Troubleshooting

### O Power-Up não aparece no Trello

**Causa**: Connector URL incorreta ou inacessível

**Solução**:
1. Verificar se a URL está correta no registro do Power-Up
2. Testar a URL no navegador - deve carregar sem erros
3. Aguardar 5-10 minutos após registrar
4. Fazer refresh da página (Ctrl+R)

### Campos não salvam

**Causa**: Não clicou em "Save Changes"

**Solução**:
1. Clicar explicitamente em "Save Changes" após editar
2. Verificar console do navegador (F12 → Console) para erros
3. Verificar se tem permissão para editar o cartão

### Erro ao acessar Board Settings

**Causa**: Permissões insuficientes ou erro de carregamento

**Solução**:
1. Verificar se é admin do quadro
2. Fazer refresh da página
3. Desabilitar e reabilitar o Power-Up
4. Verificar console (F12 → Console) para erros

### Dados desaparecem após desabilitar Power-Up

**Nota**: Se desabilitar o Power-Up, os dados permanecem armazenados no Trello. Ao reabilitar, os dados retornarão.

---

## Roadmap

### Versão 1.0 (Atual)
- ✅ Campos ilimitados
- ✅ Grupos de campos
- ✅ 7 tipos de campo
- ✅ Persistência nativa no Trello
- ✅ Interface intuitiva

### Versão 1.1 (Planejado)
- 🔄 Templates de campos
- 🔄 Campos dependentes
- 🔄 Validação avançada
- 🔄 Histórico de alterações

### Versão 1.2 (Planejado)
- 🔄 Exportação Excel
- 🔄 Drag & drop reordenação
- 🔄 Importação em massa
- 🔄 Backup/Restore

---

## Suporte e Documentação

- **Guia Rápido (5 min)**: `QUICK_START.md`
- **Guia de Implantação**: `DEPLOYMENT_GUIDE.md`
- **Guia de Instalação Detalhado**: `INSTALLATION_GUIDE.md`
- **Documentação Trello**: https://developer.atlassian.com/cloud/trello/power-ups/
- **Problemas**: Verificar seção Troubleshooting acima

---

## Licença

MIT License - Veja LICENSE para detalhes

---

## Contribuindo

Para reportar bugs ou sugerir funcionalidades, abra uma issue no repositório GitHub.

---

## Créditos

Desenvolvido como um Power-Up completo para Trello, seguindo as melhores práticas de arquitetura de Power-Ups e utilizando a Trello Power-Up API.

**Versão**: 1.0.0
**Data de Lançamento**: Junho de 2024
**Status**: Produção

---

**Pronto para começar?** Veja `QUICK_START.md` para instruções de 5 minutos!
