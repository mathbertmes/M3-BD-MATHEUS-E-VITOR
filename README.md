# Aluguel de Carros — CRUD com Interface Web

Trabalho de Banco de Dados (M3) - UNIVALI.
API **Node.js + Express** com **MySQL** (driver `mysql2`, sem ORM) e uma
**interface web** servida pela própria API. CRUD completo das 4 entidades
principais: **Cliente, Veiculo, Funcionario e Locacao**.

## Pré-requisitos

- Node.js 18+
- MySQL rodando (ex.: via XAMPP)
- Banco criado a partir do `Aluguel_carros.sql`

## Como rodar

1. **Criar o banco**: execute o `Aluguel_carros.sql` no MySQL Workbench
   (ou phpMyAdmin). Cria o schema `aluguel_carros`, tabelas e dados de exemplo.

2. **Instalar dependências**:

   ```bash
   npm install
   ```

3. **Ajustar a senha** (se necessário) em `index.js`, no `createPool`:
   - XAMPP: `root` sem senha → `password: ""` (já está assim)
   - MySQL com senha → coloque sua senha

4. **Iniciar**:

   ```bash
   npm start
   ```

5. Abra **http://localhost:3000** no navegador.

## Como usar

- Menu lateral troca entre as entidades (Clientes, Veículos, Funcionários, Locações).
- **+ Novo** abre o formulário de cadastro.
- **Editar** / **Excluir** em cada linha da tabela.

A interface conversa com a API via `fetch`; a API executa o SQL no MySQL.

## Estrutura

```
.
├── index.js              # API Express + serve a interface (SQL explícito)
├── public/index.html     # interface web (HTML + CSS + JS, sem build)
├── Aluguel_carros.sql    # script de criação + dados
├── package.json
└── README.md
```

## Observações de implementação

- SQL escrito de forma explícita (sem ORM).
- Valores sempre via placeholder `?` (proteção contra SQL injection).
- Listagem de locações usa JOIN (nome do cliente, placa, funcionário).

## Autores

- Matheus Souza Bertemes
- Vitor Hugo Reis de Jesus
