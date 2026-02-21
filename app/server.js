const express = require('express');
const app = express();

const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
    res.json({
        message: "Production DevOps App Running",
        timestamp: new Date(),
        hostname: require('os').hostname()
    });
});

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});


roka