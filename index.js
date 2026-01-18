const express = require("express");
const app = express();
const port=3000

app.get("/", (req, res) => {
res.send("Hello from Git + Docker Integration");
});

app.listen(port, () => {
console.log('Server is Running at http://localhost:${port}');
});

