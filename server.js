const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Rotas
const authRoutes = require('./src/routes/auth');
const clienteRoutes = require('./src/routes/cliente');
const profissionalRoutes = require('./src/routes/profissional');
const billingRoutes = require('./src/routes/billing');

app.use('/api/auth', authRoutes);
app.use('/api/cliente', clienteRoutes);
app.use('/api/profissional', profissionalRoutes);
app.use('/api/billing', billingRoutes);

// Healthcheck
app.get('/api/health', (req,res)=> res.json({ok:true}));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`✅ Backend rodando na porta ${PORT}`));