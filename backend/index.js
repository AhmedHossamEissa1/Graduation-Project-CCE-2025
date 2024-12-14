import express from "express";
import bodyParser from "body-parser";
import cors from "cors";
import pg from "pg";
import bcrypt from "bcrypt";
import env from "dotenv";


const app = express();
const port = 4000;
const saltRounds = 10;
env.config();

const db = new pg.Client({
    user: process.env.PG_USER,
    host: process.env.PG_HOST,
    database: process.env.PG_DATABASE,
    password: process.env.PG_PASSWORD,
    port: process.env.PG_PORT,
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
            // if (passwordFromDB === passwordFromSignIn){
            //     res.status(200).send("Password Matching Successfully SingIn");
            // } else{
            //     console.error("Password Doesn't match");
            //     res.status(401).send("Wrong Email or Password ");
            // }
            bcrypt.compare(passwordFromSignIn, passwordFromDB, (err, valid) => {
                if(err){
                    console.error("Error in comparing password");
                    return res.status(500).send("Internal Server Error");
                } 
                if (valid){
                        return res.status(200).send("Password Matching Successfully SignIn");
                    }
                console.error("Password Doesn't match");
                return res.status(401).send("Wrong Email or Password");
                    });
        } else {
            console.error("Email Not Exist");
            return res.status(404).send("Wrong Email Or Password");

        }
    }
    catch (err) {
        console.log(err);
        return res.status(500).send("Internal Server Error");
    
}});


app.post("/signup", async(req, res) => {
    console.log(req.body);
    // res.send("Hello From signUp");
    try {
        const firstName = req.body["first-name"];
        const lastName = req.body["last-name"];
        const password = req.body.password;
        const country = req.body.country;

        if (req.body.check !== "accepted"){
            return res.status(400).send("You must check the mark Before Submit your data.");
        }
        const email = req.body.email;
        const result = await db.query("SELECT * FROM users WHERE email = $1;", [email]);
        if (result.rows.length > 0){
            return res.status(409).send("Email Is already Exist. Use Different Email and Try Again");
        } 
                
        bcrypt.hash(password, saltRounds, async (err, hash) => {
            if (err) {
                console.error("Error hashing password:", err);
                return res.status(500).send("Error Occurred While Processing Your Request");
                }
            
            const checkDB = await db.query("INSERT INTO users(first_name, last_name, email, password, country) VALUES($1, $2, $3, $4, $5) RETURNING *;", [firstName, lastName, email, hash, country]);
            console.log(checkDB.rows[0]);
            return res.status(200).send("SignUp Successfully");
                    });
        }
    catch (err) {
        console.error(err);
        return res.status(500).send("Internal Server Error");
    }

});

app.listen(port , () => {
    console.log(`Server is running at http://localhost:${port}/`);
});