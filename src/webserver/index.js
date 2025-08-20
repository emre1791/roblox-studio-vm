const bodyParser = require('body-parser');
const express = require('express');
const {execSync} = require('child_process');

const app = express();

const state = {
  completed: false,
  results: {},
};

function assertLocalAccess(req) {
  const isLocal = req.socket.localAddress === req.socket.remoteAddress;

  if (!isLocal) {
    throw new Error('Only local access is allowed');
  }
}

function assertApiKey(req) {
  const apiKey = req.query.apiKey;

  if (!process.env.WEBSERVER_ACCESS_KEY) {
    throw new Error('WEBSERVER_ACCESS_KEY environment variable is not set');
  }

  if (apiKey !== process.env.WEBSERVER_ACCESS_KEY) {
    throw new Error('Invalid API key');
  }
}

app.use(bodyParser.json());

app.get('/state', (req, res) => {
  assertApiKey(req);

  res.json(state);
});

app.get('/completed-running', (req, res) => {
  assertLocalAccess(req);

  state.completed = true;

  res.json({ success: true });
  console.log('Webserver received completed running!');
  execSync('taskkill /f /im "RobloxStudioBeta.exe"');
  process.exit(0);
});

app.post('/results', (req, res) => {
  assertLocalAccess(req);

  state.results = req.body;
  
  res.json({ success: true });
});

app.listen(8082, () => {
  console.log('Listening on port 8082 on all interfaces');
});
