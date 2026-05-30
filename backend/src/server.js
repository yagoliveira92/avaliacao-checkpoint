const express = require('express');
const cors = require('cors');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const db = require('./database');
const { authMiddleware, JWT_SECRET } = require('./authMiddleware');

const app = express();

// Permite que o aplicativo mobile acesse a API.
app.use(cors());
app.use(express.json());

// Rota simples para verificar se a API está funcionando.
app.get('/', (req, res) => {
  return res.json({ message: 'API de Lembretes funcionando!' });
});

// Cadastro de usuário.
app.post('/auth/register', async (req, res) => {
  const { name, email, password } = req.body;

  if (!name || !email || !password) {
    return res.status(400).json({ error: 'Preencha nome, email e senha.' });
  }

  const hashedPassword = await bcrypt.hash(password, 8);

  db.run(
    'INSERT INTO users (name, email, password) VALUES (?, ?, ?)',
    [name, email, hashedPassword],
    function (error) {
      if (error) {
        return res.status(400).json({ error: 'Email já cadastrado.' });
      }

      return res.status(201).json({ id: this.lastID, name, email });
    }
  );
});

// Login de usuário.
app.post('/auth/login', (req, res) => {
  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({ error: 'Preencha email e senha.' });
  }

  db.get('SELECT * FROM users WHERE email = ?', [email], async (error, user) => {
    if (error || !user) {
      return res.status(401).json({ error: 'Email ou senha inválidos.' });
    }

    const passwordMatches = await bcrypt.compare(password, user.password);

    if (!passwordMatches) {
      return res.status(401).json({ error: 'Email ou senha inválidos.' });
    }

    const token = jwt.sign({ id: user.id }, JWT_SECRET, { expiresIn: '1d' });

    return res.json({
      user: { id: user.id, name: user.name, email: user.email },
      token,
    });
  });
});

// Lista todos os lembretes do usuário autenticado.
app.get('/reminders', authMiddleware, (req, res) => {
  db.all(
    'SELECT * FROM reminders WHERE user_id = ? ORDER BY created_at DESC',
    [req.userId],
    (error, reminders) => {
      if (error) {
        return res.status(500).json({ error: 'Erro ao listar lembretes.' });
      }

      return res.json(reminders);
    }
  );
});

// Cria um novo lembrete.
app.post('/reminders', authMiddleware, (req, res) => {
  const { title, description, remind_at } = req.body;

  if (!title) {
    return res.status(400).json({ error: 'O título é obrigatório.' });
  }

  db.run(
    'INSERT INTO reminders (user_id, title, description, remind_at) VALUES (?, ?, ?, ?)',
    [req.userId, title, description || '', remind_at || ''],
    function (error) {
      if (error) {
        return res.status(500).json({ error: 'Erro ao criar lembrete.' });
      }

      return res.status(201).json({
        id: this.lastID,
        user_id: req.userId,
        title,
        description: description || '',
        remind_at: remind_at || '',
        completed: 0,
      });
    }
  );
});

// Atualiza um lembrete existente do usuário autenticado.
app.put('/reminders/:id', authMiddleware, (req, res) => {
  const { id } = req.params;
  const { title, description, remind_at, completed } = req.body;

  if (!title) {
    return res.status(400).json({ error: 'O título é obrigatório.' });
  }

  db.run(
    `UPDATE reminders
     SET title = ?, description = ?, remind_at = ?, completed = ?
     WHERE id = ? AND user_id = ?`,
    [title, description || '', remind_at || '', completed ? 1 : 0, id, req.userId],
    function (error) {
      if (error) {
        return res.status(500).json({ error: 'Erro ao atualizar lembrete.' });
      }

      if (this.changes === 0) {
        return res.status(404).json({ error: 'Lembrete não encontrado.' });
      }

      return res.json({ message: 'Lembrete atualizado com sucesso.' });
    }
  );
});

// Exclui um lembrete do usuário autenticado.
app.delete('/reminders/:id', authMiddleware, (req, res) => {
  const { id } = req.params;

  db.run(
    'DELETE FROM reminders WHERE id = ? AND user_id = ?',
    [id, req.userId],
    function (error) {
      if (error) {
        return res.status(500).json({ error: 'Erro ao excluir lembrete.' });
      }

      if (this.changes === 0) {
        return res.status(404).json({ error: 'Lembrete não encontrado.' });
      }

      return res.json({ message: 'Lembrete excluído com sucesso.' });
    }
  );
});

const PORT = 3333;

app.listen(PORT, () => {
  console.log(`Servidor rodando em http://localhost:${PORT}`);
});
