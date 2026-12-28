body {
  font-family: Arial, sans-serif;
  background-color: #f0f4f8;
  margin: 0;
  padding: 15px;
  color: #333;
}

.container {
  max-width: 500px;
  margin: auto;
}

header {
  text-align: center;
  background-color: #007bff;
  color: white;
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 15px;
}

.card {
  background: white;
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 15px;
  box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

input,
select,
button {
  width: 100%;
  padding: 10px;
  margin-top: 8px;
  margin-bottom: 8px;
  border: 1px solid #ccc;
  border-radius: 5px;
  box-sizing: border-box;
}

.file-label {
  font-size: 14px;
  font-weight: bold;
  display: block;
  margin-top: 10px;
}

button {
  background-color: #28a745;
  color: white;
  font-size: 16px;
  font-weight: bold;
  border: none;
  cursor: pointer;
}

button:hover {
  background-color: #218838;
}

.job-item {
  border-left: 4px solid #007bff;
  padding: 10px;
  background: #f9f9f9;
  margin-bottom: 10px;
  border-radius: 5px;
}

.apply-btn {
  background-color: #ff6600;
}

.apply-btn:hover {
  background-color: #e65c00;
}

#statusMsg {
  color: green;
  font-weight: bold;
  text-align: center;
body {
  font-family: Arial, sans-serif;
  background-color: #f0f4f8;
  margin: 0;
  padding: 15px;
  color: #333;
}

.container {
  max-width: 500px;
  margin: auto;
}

header {
  text-align: center;
  background-color: #007bff;
  color: white;
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 15px;
}

.card {
  background: white;
  padding: 15px;
  border-radius: 10px;
  margin-bottom: 15px;
  box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}

input,
select,
button {
  width: 100%;
  padding: 10px;
  margin-top: 8px;
  margin-bottom: 8px;
  border: 1px solid #ccc;
  border-radius: 5px;
  box-sizing: border-box;
}

.file-label {
  font-size: 14px;
  font-weight: bold;
  display: block;
  margin-top: 10px;
}

button {
  background-color: #28a745;
  color: white;
  font-size: 16px;
  font-weight: bold;
  border: none;
  cursor: pointer;
}

button:hover {
  background-color: #218838;
}

.post-btn {
  background-color: #0056b3;
}

.post-btn:hover {
  background-color: #004085;
}

.job-item {
  border-left: 4px solid #007bff;
  padding: 10px;
  background: #f9f9f9;
  margin-bottom: 10px;
  border-radius: 5px;
}

.apply-btn {
  background-color: #ff6600;
}

.apply-btn:hover {
  background-color: #e65c00;
}

#statusMsg,
#postStatus {
  color: green;
  font-weight: bold;
  text-align: center;
}
