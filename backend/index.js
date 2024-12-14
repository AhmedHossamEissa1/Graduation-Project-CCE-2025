import express from "express";
import bodyParser from "body-parser";
import cors from "cors";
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

app.use(cors());
app.use(bodyParser.urlencoded({extended: true}));


app.get("/", (req, res) => {
    res.send("Hello From BackEnd");
});



app.post("/signin", async(req, res) => {
    console.log(req.body);
    // res.status(200).json({message: "Successfully Signin"});
    try {
        const emailFromSignIn = req.body.email
        const result = await db.query("SELECT * FROM users WHERE email = $1;", [emailFromSignIn]);
        console.log(result.rows[0]);
        if (result.rows.length > 0){
            const passwordFromDB = result.rows[0].password;
            const passwordFromSignIn = req.body.password;
            if (passwordFromDB === passwordFromSignIn){
                res.status(200).send("Password Matching Successfully SingIn");
            } else{
                console.error("Password Doesn't match");
                res.status(401).send("Wrong Email or Password ");
            }
        } else {
            console.error("Email Not Exist");

            res.status(404).send("Wrong Email Or Password");
        }

    } catch (err) {
        console.log(err);
    }
});

app.listen(port , () => {
    console.log(`Server is running at http://localhost:${port}/`);
});