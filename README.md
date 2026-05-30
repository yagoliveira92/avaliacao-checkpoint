# Checkpoint - App de Lembretes

Aplicativo mobile de lembretes desenvolvido para o Checkpoint, contendo:

- Aplicativo mobile em React Native com Expo
- Back-end em Node.js + Express
- Banco de dados SQLite
- Sistema de autenticação com cadastro e login
- CRUD completo de lembretes
- Estrutura organizada e código comentado

## Estrutura do projeto

```text
checkpoint/
├── backend/       # API, autenticação, CRUD e banco SQLite
└── mobile/        # Aplicativo React Native/Expo
```

## Como executar o back-end

```bash
cd backend
npm install
npm run dev
```

A API será executada em:

```text
http://localhost:3333
```

## Como executar o app mobile

Em outro terminal:

```bash
cd mobile
npm install
npm start
```

Depois, abra pelo Expo Go ou emulador.

> Observação: no arquivo `mobile/src/services/api.js`, ajuste o IP da API se for testar no celular físico. Em celular físico, normalmente não funciona usar `localhost`; use o IP do computador na mesma rede Wi-Fi.

## Funcionalidades

### Usuário

- Cadastro de usuário
- Login de usuário
- Autenticação via token JWT

### Lembretes

- Criar lembrete
- Listar lembretes
- Atualizar lembrete
- Excluir lembrete
- Marcar lembrete como concluído

## Rotas principais da API

### Autenticação

```http
POST /auth/register
POST /auth/login
```

### Lembretes

```http
GET /reminders
POST /reminders
PUT /reminders/:id
DELETE /reminders/:id
```

As rotas de lembretes exigem autenticação com token.

## Exemplos de commits recomendados

```bash
git add .
git commit -m "feat: cria estrutura inicial do projeto"

git add .
git commit -m "feat: implementa autenticação de usuários"

git add .
git commit -m "feat: adiciona CRUD de lembretes"

git add .
git commit -m "feat: cria telas do aplicativo mobile"

git add .
git commit -m "docs: adiciona instruções de execução no README"
```

## Sugestão para o corpo do Pull Request

```text
Matrícula - Nome Completo

16034905 - Guilherme Teixeira de Moura Santos
16034711 - João Marcos Sandes de Argôlo 
16031241 - José Valter De Melo Neto

Projeto: App de Lembretes

Descrição:
Aplicativo mobile com back-end, autenticação, banco de dados SQLite e CRUD completo de lembretes.
```
