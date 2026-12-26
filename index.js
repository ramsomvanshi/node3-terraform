
const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) => {
    res.send(`
    <!DOCTYPE html>
    <html>
    <head>
        <title>Node3 - AWS Deployment</title>
        <style>
            body {
                margin: 0;
                font-family: Arial, sans-serif;
                background: #0f172a;
                color: white;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
                text-align: center;
            }
            .container {
                background: #1e293b;
                padding: 45px;
                border-radius: 15px;
                box-shadow: 0 0 20px #0005;
            }
            h1 {
                color: #38bdf8;
            }
            .success {
                color: #22c55e;
                font-size: 20px;
                font-weight: bold;
            }
            p {
                color: #cbd5e1;
                line-height: 1.8;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Node3 Deployment Dashboard</h1>
            <p class="success">Deployment Successful!</p>
            <p>Application is running on AWS EC2.</p>
            <p>Infrastructure: Terraform</p>
            <p>CI/CD: GitHub Actions</p>
            <p>Runtime: Node.js</p>
            <p>Cloud Provider: Amazon Web Services</p>
            <p>Project Status: Running</p>
        </div>
    </body>
    </html>
    `);
});

app.get("/health", (req, res) => {
    res.json({
        status: "OK",
        message: "Node3 application is healthy"
    });
});

app.listen(PORT, "0.0.0.0", () => {
    console.log(`Node3 application running on port ${PORT}`);
});
