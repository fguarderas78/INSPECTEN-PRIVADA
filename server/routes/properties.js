const express = require('express');
const router = express.Router();

let properties = [
  { id: 1, address: 'Calle Principal 123', type: 'Casa', owner: 'Juan Pérez', status: 'Activa' },
  { id: 2, address: 'Avenida Central 456', type: 'Apartamento', owner: 'María García', status: 'Activa' }
];

router.get('/', (req, res) => {
  res.json({ success: true, data: properties });
});

router.post('/', (req, res) => {
  const { address, type, owner } = req.body;
  const newProperty = {
    id: properties.length + 1,
    address, type, owner,
    status: 'Activa',
    createdAt: new Date().toISOString()
  };
  properties.push(newProperty);
  res.json({ success: true, data: newProperty });
});

module.exports = router;
