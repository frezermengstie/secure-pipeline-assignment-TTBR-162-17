const express = require("express");
const app = express();

app.get("/search", (req, res) => {
    const query = String(req.query.name || "");

    res.send("You searched for: " + query);
});

app.get("/calculate", (req, res) => {
    const a = Number(req.query.a);
    const b = Number(req.query.b);

    if (!Number.isFinite(a) || !Number.isFinite(b)) {
        return res.status(400).send("Invalid numbers");
    }

    res.send(String(a + b));
});

app.listen(3000);