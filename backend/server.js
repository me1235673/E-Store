const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.use(express.json());

app.get('/health', (req, res) => res.json({status: 'ok'}));

app.get('/api/products', (req, res) => {
  res.json([{id:1, name:'Sample Product', stock:50, price:199}]);
});

app.listen(port, () => console.log('Backend listening on', port));
