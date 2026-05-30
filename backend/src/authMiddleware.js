const jwt = require('jsonwebtoken');

const JWT_SECRET = 'checkpoint_lembretes_secret';

// Middleware responsável por proteger as rotas privadas.
// Ele verifica se o token JWT foi enviado no cabeçalho Authorization.
function authMiddleware(req, res, next) {
  const authHeader = req.headers.authorization;

  if (!authHeader) {
    return res.status(401).json({ error: 'Token não informado.' });
  }

  const [, token] = authHeader.split(' ');

  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.userId = decoded.id;
    return next();
  } catch (error) {
    return res.status(401).json({ error: 'Token inválido.' });
  }
}

module.exports = { authMiddleware, JWT_SECRET };
