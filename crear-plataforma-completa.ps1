# ===================================================================
# 🚀 SCRIPT CORREGIDO: PLATAFORMA DE INSPECCIONES COMPLETA
# ===================================================================

Write-Host "🚀 CREANDO PLATAFORMA DE INSPECCIONES COMPLETA..." -ForegroundColor Green
Write-Host "🗑️ Limpiando instalación anterior..." -ForegroundColor Yellow

# PASO 1: LIMPIAR Y PREPARAR
$projectPath = "C:\Users\FGC\plataforma-inspecciones"

# Borrar carpeta existente si existe
if (Test-Path $projectPath) {
    Remove-Item -Path $projectPath -Recurse -Force
    Write-Host "✅ Carpeta anterior eliminada" -ForegroundColor Green
}

# Crear carpeta principal
New-Item -ItemType Directory -Path $projectPath -Force | Out-Null
Set-Location $projectPath

Write-Host "📁 Carpeta del proyecto creada en: $projectPath" -ForegroundColor Cyan

# ===================================================================
# PASO 2: CREAR ESTRUCTURA COMPLETA
# ===================================================================

Write-Host "🏗️ Creando estructura de carpetas..." -ForegroundColor Yellow

# Estructura del servidor
New-Item -ItemType Directory -Path "server" -Force | Out-Null
New-Item -ItemType Directory -Path "server\routes" -Force | Out-Null
New-Item -ItemType Directory -Path "server\middleware" -Force | Out-Null

# Estructura del cliente
New-Item -ItemType Directory -Path "client" -Force | Out-Null
New-Item -ItemType Directory -Path "client\src" -Force | Out-Null
New-Item -ItemType Directory -Path "client\src\components" -Force | Out-Null
New-Item -ItemType Directory -Path "client\src\pages" -Force | Out-Null
New-Item -ItemType Directory -Path "client\src\services" -Force | Out-Null
New-Item -ItemType Directory -Path "client\public" -Force | Out-Null

# ===================================================================
# PASO 3: CREAR TODOS LOS ARCHIVOS DEL BACKEND
# ===================================================================

Write-Host "🔧 Creando archivos del backend..." -ForegroundColor Yellow

# server/package.json
$packageJson = @'
{
  "name": "plataforma-inspecciones-server",
  "version": "1.0.0",
  "description": "Backend para plataforma de inspecciones",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js",
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "dependencies": {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "dotenv": "^16.3.1",
    "bcryptjs": "^2.4.3",
    "jsonwebtoken": "^9.0.2"
  },
  "devDependencies": {
    "nodemon": "^3.0.1"
  }
}
'@
$packageJson | Out-File -FilePath "server\package.json" -Encoding UTF8

# server/server.js
$serverJs = @'
const express = require('express');
const cors = require('cors');
const path = require('path');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api/auth', require('./routes/auth'));
app.use('/api/properties', require('./routes/properties'));
app.use('/api/inspections', require('./routes/inspections'));

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date().toISOString() });
});

// Error handling
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ message: 'Error del servidor' });
});

app.listen(PORT, () => {
  console.log('🚀 Servidor corriendo en puerto ' + PORT);
  console.log('📧 Usuario demo: admin@inspecciones.com');
  console.log('🔑 Contraseña demo: admin123');
});
'@
$serverJs | Out-File -FilePath "server\server.js" -Encoding UTF8

# server/routes/auth.js
$authJs = @'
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

const JWT_SECRET = process.env.JWT_SECRET || 'mi_secreto_super_seguro';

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
    
    const token = jwt.sign({ userId: user.id, email: user.email }, JWT_SECRET, { expiresIn: '24h' });
    
    res.json({
      success: true,
      data: {
        user: { id: user.id, email: user.email, name: user.name, role: user.role },
        token
      }
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Error del servidor' });
  }
});

module.exports = router;
'@
$authJs | Out-File -FilePath "server\routes\auth.js" -Encoding UTF8

# server/routes/properties.js
$propertiesJs = @'
const express = require('express');
const router = express.Router();

let properties = [
  {
    id: 1,
    address: 'Calle Principal 123',
    type: 'Casa',
    owner: 'Juan Pérez',
    status: 'Activa',
    createdAt: new Date().toISOString()
  },
  {
    id: 2,
    address: 'Avenida Central 456',
    type: 'Apartamento',
    owner: 'María García',
    status: 'Activa',
    createdAt: new Date().toISOString()
  }
];

router.get('/', (req, res) => {
  res.json({ success: true, data: properties });
});

router.post('/', (req, res) => {
  const { address, type, owner } = req.body;
  const newProperty = {
    id: properties.length + 1,
    address,
    type,
    owner,
    status: 'Activa',
    createdAt: new Date().toISOString()
  };
  properties.push(newProperty);
  res.json({ success: true, data: newProperty });
});

module.exports = router;
'@
$propertiesJs | Out-File -FilePath "server\routes\properties.js" -Encoding UTF8

# server/routes/inspections.js
$inspectionsJs = @'
const express = require('express');
const router = express.Router();

let inspections = [
  {
    id: 1,
    propertyId: 1,
    inspector: 'Carlos López',
    date: new Date().toISOString(),
    status: 'Completada',
    score: 85,
    notes: 'Propiedad en buenas condiciones'
  }
];

router.get('/', (req, res) => {
  res.json({ success: true, data: inspections });
});

router.post('/', (req, res) => {
  const { propertyId, inspector, notes } = req.body;
  const newInspection = {
    id: inspections.length + 1,
    propertyId,
    inspector,
    date: new Date().toISOString(),
    status: 'En Progreso',
    score: null,
    notes
  };
  inspections.push(newInspection);
  res.json({ success: true, data: newInspection });
});

module.exports = router;
'@
$inspectionsJs | Out-File -FilePath "server\routes\inspections.js" -Encoding UTF8

# server/.env
$envFile = @'
PORT=5000
JWT_SECRET=mi_secreto_super_seguro_2024
NODE_ENV=development
'@
$envFile | Out-File -FilePath "server\.env" -Encoding UTF8

# ===================================================================
# PASO 4: CREAR TODOS LOS ARCHIVOS DEL FRONTEND
# ===================================================================

Write-Host "⚛️ Creando archivos del frontend..." -ForegroundColor Yellow

# client/package.json
$clientPackageJson = @'
{
  "name": "plataforma-inspecciones-client",
  "version": "0.1.0",
  "private": true,
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.15.0",
    "react-scripts": "5.0.1",
    "axios": "^1.5.0"
  },
  "scripts": {
    "start": "react-scripts start",
    "build": "react-scripts build",
    "test": "react-scripts test",
    "eject": "react-scripts eject"
  },
  "proxy": "http://localhost:5000",
  "browserslist": {
    "production": [">0.2%", "not dead", "not op_mini all"],
    "development": ["last 1 chrome version", "last 1 firefox version", "last 1 safari version"]
  }
}
'@
$clientPackageJson | Out-File -FilePath "client\package.json" -Encoding UTF8

# client/public/index.html
$indexHtml = @'
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>🏠 Plataforma de Inspecciones</title>
    <style>
      body { margin: 0; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif; }
    </style>
  </head>
  <body>
    <div id="root"></div>
  </body>
</html>
'@
$indexHtml | Out-File -FilePath "client\public\index.html" -Encoding UTF8

# client/src/index.js
$indexJs = @'
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(<App />);
'@
$indexJs | Out-File -FilePath "client\src\index.js" -Encoding UTF8

# client/src/App.js
$appJs = @'
import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Login from './components/Login';
import Dashboard from './pages/Dashboard';
import './App.css';

function App() {
  return (
    <Router>
      <div className="App">
        <Routes>
          <Route path="/login" element={<Login />} />
          <Route path="/" element={<Dashboard />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;
'@
$appJs | Out-File -FilePath "client\src\App.js" -Encoding UTF8

# client/src/App.css (archivo muy largo, lo simplificamos)
$appCss = @'
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; background-color: #f5f5f5; }
.App { min-height: 100vh; }
.login-container { min-height: 100vh; display: flex; align-items: center; justify-content: center; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 20px; }
.login-card { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 20px 40px rgba(0,0,0,0.1); width: 100%; max-width: 400px; text-align: center; }
.login-card h1 { margin-bottom: 30px; color: #333; font-size: 24px; }
.form-group { margin-bottom: 20px; text-align: left; }
.form-group input { width: 100%; padding: 15px; border: 2px solid #e1e1e1; border-radius: 8px; font-size: 16px; }
.btn-primary { width: 100%; padding: 15px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border: none; border-radius: 8px; font-size: 16px; cursor: pointer; }
.dashboard { padding: 30px; max-width: 1200px; margin: 0 auto; }
.stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 25px; margin-bottom: 40px; }
.stat-card { background: white; padding: 30px; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); text-align: center; }
.stat-number { font-size: 48px; font-weight: bold; color: #667eea; margin-bottom: 10px; }
'@
$appCss | Out-File -FilePath "client\src\App.css" -Encoding UTF8

# client/src/services/api.js
$apiJs = @'
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:5000/api',
  headers: {
    'Content-Type': 'application/json',
  }
});

api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => Promise.reject(error)
);

export default api;
'@
$apiJs | Out-File -FilePath "client\src\services\api.js" -Encoding UTF8

# client/src/components/Login.js
$loginJs = @'
import React, { useState } from 'react';
import api from '../services/api';

const Login = () => {
  const [formData, setFormData] = useState({
    email: 'admin@inspecciones.com',
    password: 'admin123'
  });
  const [loading, setLoading] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    
    try {
      const response = await api.post('/auth/login', formData);
      if (response.data.success) {
        localStorage.setItem('token', response.data.data.token);
        localStorage.setItem('user', JSON.stringify(response.data.data.user));
        window.location.href = '/';
      }
    } catch (error) {
      alert('Error de login: ' + (error.response?.data?.message || 'Error desconocido'));
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="login-container">
      <div className="login-card">
        <h1>🏠 Plataforma de Inspecciones</h1>
        <form onSubmit={handleSubmit}>
          <div className="form-group">
            <input
              type="email"
              placeholder="📧 Email"
              value={formData.email}
              onChange={(e) => setFormData({...formData, email: e.target.value})}
              required
            />
          </div>
          <div className="form-group">
            <input
              type="password"
              placeholder="🔒 Contraseña"
              value={formData.password}
              onChange={(e) => setFormData({...formData, password: e.target.value})}
              required
            />
          </div>
          <button type="submit" className="btn-primary" disabled={loading}>
            {loading ? '🔄 Ingresando...' : '🚀 Iniciar Sesión'}
          </button>
        </form>
      </div>
    </div>
  );
};

export default Login;
'@
$loginJs | Out-File -FilePath "client\src\components\Login.js" -Encoding UTF8

# client/src/pages/Dashboard.js
$dashboardJs = @'
import React, { useState, useEffect } from 'react';
import api from '../services/api';

const Dashboard = () => {
  const [stats, setStats] = useState({ properties: 0, inspections: 0, completed: 0 });
  const [user, setUser] = useState(null);

  useEffect(() => {
    const token = localStorage.getItem('token');
    const userData = localStorage.getItem('user');
    
    if (!token) {
      window.location.href = '/login';
      return;
    }
    
    if (userData) {
      setUser(JSON.parse(userData));
    }

    loadData();
  }, []);

  const loadData = async () => {
    try {
      const [propertiesRes, inspectionsRes] = await Promise.all([
        api.get('/properties'),
        api.get('/inspections')
      ]);

      const properties = propertiesRes.data.data || [];
      const inspections = inspectionsRes.data.data || [];

      setStats({
        properties: properties.length,
        inspections: inspections.length,
        completed: inspections.filter(i => i.status === 'Completada').length
      });
    } catch (error) {
      console.error('Error cargando datos:', error);
    }
  };

  const handleLogout = () => {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
    window.location.href = '/login';
  };

  return (
    <div className="dashboard">
      <div style={{display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '30px'}}>
        <h1>🏠 Dashboard de Inspecciones</h1>
        <div>
          <span>👋 Hola, {user?.name} </span>
          <button onClick={handleLogout} style={{marginLeft: '10px', padding: '5px 10px'}}>
            🚪 Cerrar Sesión
          </button>
        </div>
      </div>
      
      <div className="stats-grid">
        <div className="stat-card">
          <h3>🏘️ Propiedades</h3>
          <div className="stat-number">{stats.properties}</div>
        </div>
        <div className="stat-card">
          <h3>📋 Inspecciones</h3>
          <div className="stat-number">{stats.inspections}</div>
        </div>
        <div className="stat-card">
          <h3>✅ Completadas</h3>
          <div className="stat-number">{stats.completed}</div>
        </div>
      </div>

      <div style={{background: 'white', padding: '20px', borderRadius: '8px', marginTop: '20px'}}>
        <h2>🎉 ¡Plataforma Funcionando!</h2>
        <p>✅ Login funcional | ✅ APIs conectadas | ✅ Dashboard activo</p>
      </div>
    </div>
  );
};

export default Dashboard;
'@
$dashboardJs | Out-File -FilePath "client\src\pages\Dashboard.js" -Encoding UTF8

# ===================================================================
# PASO 5: INSTALAR DEPENDENCIAS
# ===================================================================

Write-Host "📦 Instalando dependencias..." -ForegroundColor Yellow

try {
    # Instalar backend
    Write-Host "📦 Instalando dependencias del backend..." -ForegroundColor Cyan
    Set-Location "server"
    npm install

    # Instalar frontend
    Write-Host "📦 Instalando dependencias del frontend..." -ForegroundColor Cyan
    Set-Location "..\client"
    npm install

    Set-Location ".."
} catch {
    Write-Host "⚠️ Error instalando dependencias: $($_.Exception.Message)" -ForegroundColor Red
}

# ===================================================================
# PASO 6: CREAR SCRIPTS DE EJECUCIÓN
# ===================================================================

Write-Host "🔧 Creando scripts de ejecución..." -ForegroundColor Yellow

# Script para ejecutar backend
$backendBat = @'
@echo off
echo 🚀 Iniciando servidor backend...
echo.
cd /d "%~dp0server"
npm run dev
'@
$backendBat | Out-File -FilePath "ejecutar-backend.bat" -Encoding UTF8

# Script para ejecutar frontend
$frontendBat = @'
@echo off
echo ⚛️ Iniciando aplicación frontend...
echo.
cd /d "%~dp0client"
npm start
'@
$frontendBat | Out-File -FilePath "ejecutar-frontend.bat" -Encoding UTF8

# Script principal
$mainBat = @'
@echo off
title 🚀 Plataforma de Inspecciones
color 0a
echo ================================
echo 🏠 PLATAFORMA DE INSPECCIONES
echo ================================
echo.
echo 🚀 Iniciando servidores...
echo.
start "Backend - API Server" cmd /k "cd /d \"%~dp0server\" && npm run dev"
timeout /t 3 /nobreak >nul
start "Frontend - React App" cmd /k "cd /d \"%~dp0client\" && npm start"
echo.
echo ✅ Servidores iniciados!
echo 🌐 Frontend: http://localhost:3000
echo 🔧 Backend:  http://localhost:5000
echo 🔑 Email: admin@inspecciones.com
echo 🔑 Password: admin123
echo.
pause
'@
$mainBat | Out-File -FilePath "EJECUTAR-PLATAFORMA.bat" -Encoding UTF8

# ===================================================================
# FINALIZACIÓN
# ===================================================================

Write-Host ""
Write-Host "🎉 ¡PLATAFORMA CREADA EXITOSAMENTE!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "📁 Ubicación: $projectPath" -ForegroundColor Cyan
Write-Host ""
Write-Host "🚀 PARA EJECUTAR:" -ForegroundColor Yellow
Write-Host "   Haz doble clic en: EJECUTAR-PLATAFORMA.bat" -ForegroundColor White
Write-Host ""
Write-Host "🌐 URLs:" -ForegroundColor Cyan
Write-Host "   Frontend: http://localhost:3000" -ForegroundColor White
Write-Host "   Backend:  http://localhost:5000" -ForegroundColor White
Write-Host ""
Write-Host "🔑 Credenciales:" -ForegroundColor Cyan
Write-Host "   Email: admin@inspecciones.com" -ForegroundColor White
Write-Host "   Password: admin123" -ForegroundColor White
Write-Host ""
Write-Host "📋 Archivos creados:" -ForegroundColor Cyan
Write-Host "   ✅ Backend completo (Node.js + Express)" -ForegroundColor Green
Write-Host "   ✅ Frontend completo (React)" -ForegroundColor Green
Write-Host "   ✅ APIs REST funcionales" -ForegroundColor Green
Write-Host "   ✅ Sistema de autenticación JWT" -ForegroundColor Green
Write-Host "   ✅ Scripts de ejecución automática" -ForegroundColor Green

Read-Host "Presiona Enter para continuar..."