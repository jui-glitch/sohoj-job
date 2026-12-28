body {
  font-family: Arial, sans-serif;
  background-color: #f0f4ff;
  color: #1e293b;
  margin: 0;
  padding: 20px;
}

.container {
  max-width: 800px;
  margin: auto;
  background: #ffffff;
  padding: 24px;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

h1, h2 {
  color: #1d4ed8;
}

button {
  background-color: #2563eb;
  color: #ffffff;
  border: none;
  padding: 10px 16px;
  border-radius: 8px;
  cursor: pointer;
}

button:hover {
  background-color: #1e40af;
}
