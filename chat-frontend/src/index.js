import React from 'react';
import { createRoot } from 'react-dom/client';
import App from './App';
import './index.css';

// Find the container
const container = document.getElementById('root');
if (!container) {
  throw new Error('Root container missing in public/index.html');
}

// Create and render the root
const root = createRoot(container);
root.render(<App />);
