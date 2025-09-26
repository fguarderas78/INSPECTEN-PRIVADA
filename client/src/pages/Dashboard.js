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
      console.error('Error:', error);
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
            🚪 Salir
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

      <div style={{background: 'white', padding: '20px', borderRadius: '8px'}}>
        <h2>🎉 ¡Plataforma Funcionando!</h2>
        <p>✅ Login JWT | ✅ APIs REST | ✅ Dashboard React</p>
      </div>
    </div>
  );
};

export default Dashboard;
