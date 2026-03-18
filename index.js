#!/usr/bin/env node

const express = require('express');
const app = express();
const PORT = process.env.PORT || 18789;

// Health check endpoint
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

// Main endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'OpenClaw Gateway for fnOS',
    version: '1.0.0',
    status: 'running'
  });
});

// Handle command line arguments
const args = process.argv.slice(2);

if (args[0] === 'gateway' && args[1] === 'run') {
  // Start server
  app.listen(PORT, () => {
    console.log(`OpenClaw Gateway running on port ${PORT}`);
    console.log(`Token: ${process.env.OPENCLAW_GATEWAY_TOKEN || 'not set'}`);
  });
} else {
  console.log('Usage: openclaw gateway run [--allow-unconfigured]');
  console.log('Starts the OpenClaw Gateway service');
}
