import express from "express";
import bodyParser from "body-parser";
import pg from "pg";


const app = express();
const port = 4000;

const db = new pg.Client({
    user: "postgres",
    host: "localhost",
    database: "AudioDeepFake",
    password: "DBPostgres@Web",
    port: 5432,
});

db.connect();

app.use(bodyParser.urlencoded({extended: true}));

app.get("/", (req, res) => {
    res.send("Hello From BackEnd");
});



app.post("/signin", (req, res) => {
    console.log(req.body);
    res.render("Hello From signin");
});

app.listen(port , () => {
    console.log(`Server is running at http://localhost:${port}/`);
});