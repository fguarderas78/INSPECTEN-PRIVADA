const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const router = express.Router();

const users = [
  {
    id: 1,
    email: 'admin@inspecciones.com',
    password: '$2a$10$8K1p/a0dJxEE6BEL9TfT1uvPbZJGnZ6H7bLjO2BpbQUoTq8L7qtBy',
    name: 'Administrador',
    role: 'admin'
  }
];

router.post('/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    const user = users.find(u => u.email === email);
    if (!user) {
      return res.status(401).json({ success: false, message: 'Credenciales inválidas' });
    }
    const isValid = await bcrypt.compare(password, user.password);
    if (!isValid) {
      return res.status(401).json({ success: false, message: 'Credenciales inválidas' });
    }
    const token = jwt.sign({ userId: user.id }, 'secreto', { expiresIn: '24h' });
    res.json({
      success: true,
      data: { user: { id: user.id, email: user.email, name: user.name }, token }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error del servidor' });
  }
});

module.exports = router;
