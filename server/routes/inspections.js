const express = require('express');
const router = express.Router();

let inspections = [
  {
    id: 1, propertyId: 1, inspector: 'Carlos López',
    date: new Date().toISOString(), status: 'Completada',
    score: 85, notes: 'Propiedad en buenas condiciones'
  }
];

router.get('/', (req, res) => {
  res.json({ success: true, data: inspections });
});

router.post('/', (req, res) => {
  const { propertyId, inspector, notes } = req.body;
  const newInspection = {
    id: inspections.length + 1,
    propertyId, inspector, notes,
    date: new Date().toISOString(),
    status: 'En Progreso', score: null
  };
  inspections.push(newInspection);
  res.json({ success: true, data: newInspection });
});

module.exports = router;
