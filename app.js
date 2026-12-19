const express = require("express");
const app = express();

app.get("/search", (req, res) => {
    const query = req.query.name;

    res.send("You searched for: " + query);
});

app.listen(3000);