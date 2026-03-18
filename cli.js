#!/usr/bin/env node

const command = process.argv[2];

switch (command) {
  case 'onboard':
    console.log('=== OpenClaw Onboarding Wizard ===');
    console.log('This would normally run the onboarding process');
    console.log('For fnOS compatibility, we\'re skipping detailed setup');
    console.log('====================================');
    break;
  
  case 'token':
    if (process.argv[3] === 'generate') {
      const token = 'mock-token-' + Math.random().toString(36).substr(2, 9);
      console.log(token);
    }
    break;
  
  case 'dashboard':
    console.log('Dashboard URL: http://127.0.0.1:18789/');
    console.log('Use the token from .env file to authenticate');
    break;
  
  case 'devices':
    if (process.argv[3] === 'list') {
      console.log('No devices found');
    } else if (process.argv[3] === 'approve') {
      console.log(`Approved device: ${process.argv[4]}`);
    }
    break;
  
  default:
    console.log('OpenClaw CLI');
    console.log('Available commands:');
    console.log('  onboard          - Run onboarding wizard');
    console.log('  token generate   - Generate gateway token');
    console.log('  dashboard        - Open dashboard');
    console.log('  devices list     - List devices');
    console.log('  devices approve  - Approve device');
    break;
}
