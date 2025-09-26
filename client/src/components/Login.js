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
      alert('Error: ' + (error.response?.data?.message || 'Error desconocido'));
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
        <div style={{marginTop: '20px', padding: '15px', background: '#f8f9fa', borderRadius: '5px'}}>
          <small><strong>Credenciales:</strong><br/>Email: admin@inspecciones.com<br/>Password: admin123</small>
        </div>
      </div>
    </div>
  );
};

export default Login;
