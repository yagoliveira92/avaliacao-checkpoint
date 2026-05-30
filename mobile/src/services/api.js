import axios from 'axios';

// URL base da API.
// Para testar no celular físico, troque localhost pelo IP do computador.
const api = axios.create({
  baseURL: 'http://localhost:3333',
});

export default api;
