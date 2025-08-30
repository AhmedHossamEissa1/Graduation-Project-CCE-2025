import express from "express";
import bodyParser from "body-parser";
import cors from "cors";
import pg from "pg";
import bcrypt from "bcrypt";
import env from "dotenv";
import passport from "passport";
import { Strategy } from "passport-local";
import GoogleStrategy from  "passport-google-oauth2";
import session from "express-session";
import axios from "axios";
import fs from "fs";
import multer from "multer";
import FormData from "form-data";



const app = express();
const port = 4000;
const saltRounds = 10;

// Middleware for file uploads
const upload = multer({ dest: 'uploads/' });

env.config();

const db = new pg.Client({
    user: process.env.PG_USER,
    host: process.env.PG_HOST,
    database: process.env.PG_DATABASE,
    password: process.env.PG_PASSWORD,
    port: process.env.PG_PORT,
});

db.connect();

app.use(session({
    secret : process.env.SESSION_SECRET,
    resave : false,
    saveUninitialized : false,
    cookie:{
        maxAge: 1000* 60* 60* 24 * 20,
        // secure: false,
        
    }
}));

app.use(cors({
    origin: "http://localhost:3000", // Allow your frontend domain
    methods: ["POST", "GET"],
    credentials: true,
    exposedHeaders: ["X-Audio-Type"], 
}));


app.use(passport.initialize());
app.use(passport.session());
app.use(express.json());
app.use((req, res, next) => {
    console.log("Session User:", req.user); // Debugging
    res.locals.currentUser = req.user;
    next();
});
app.use(bodyParser.urlencoded({extended: true}));



app.get("/", (req, res) => {
    res.send("Hello From BackEnd");
});


// Google Strategy
app.get("/google", passport.authenticate("google", { scope: ["profile", "email"] }));

app.get("/auth/google", passport.authenticate("google", {
    failureRedirect: "http://localhost:3000/sign-in",
    successRedirect: "http://localhost:3000/",
}))



app.get("/checkAuth", (req, res)=> {
    if (req.isAuthenticated()){
        return res.status(200).json({message: "Authorized", user: req.user});
    }
        return res.status(401).json({message: "Unauthorized"});
});


app.post("/logout", (req, res)=> {
    req.logout((err) => {
        if(err){ return next(err) }
        res.redirect("/")
    })
});

// Predict Connected With Database For Web
app.post("/predict", upload.single('audio') ,async(req, res) => {
    try {
        console.log(req.file);
        if (!req.file) {
            return res.status(400).json({ message: "No audio file uploaded" });
        }
        

        console.log("From Predict......",req.user);
        const filePath = req.file.path;

        const file = req.file.originalname.split(".");

        const fileName = file[0]
        const audioType = file[1]
        const uploadTime = req.body.uploadTime;
        console.log(uploadTime);
        const id = req.user.id;
    
        // Placeholder: Process the audio file as needed
        console.log("Audio file uploaded:", filePath);

        const audioData = fs.readFileSync(filePath);

        // Read the uploaded file
        const fileStream = fs.createReadStream(filePath);

        // Create a FormData object to send to the Python API
        const formData = new FormData();
        formData.append("audio", fileStream, req.file.originalname);


        const response = await axios.post("http://localhost:5000/predict", formData, {
            headers: formData.getHeaders(), // Include headers from FormData
        });

        // Clean up the uploaded file if not needed after processing
        fs.unlinkSync(filePath);

        const result = await db.query("SELECT * FROM detected_audios WHERE file_name = $1 AND user_id = $2;",[fileName, id] );
        if (result.rows.length == 0){

            const database = await db.query("INSERT INTO detected_audios(file_name, audio_data, audio_type, detection_value, date, confidence_score,user_id) VALUES($1, $2, $3, $4, $5, $6, $7)", [fileName, audioData, audioType, response.data.prediction, uploadTime, response.data.confidence_score,id] );
        }


        console.log(response.data);
        // Send a success message back to the frontend
        res.status(200).json(response.data);
        } catch (error) {
            console.error("Error handling audio file:", error);
            res.status(500).json({ message: "Internal Server Error" });
        }
});


app.get("/userData", async(req,res) => {
    try {
        const result = await db.query("SELECT file_name, detection_value, date, confidence_score FROM detected_audios WHERE user_id = $1 ORDER BY date DESC LIMIT(5);", [req.user.id]);
        console.log(result.rows);
        return res.json(result.rows);

    } catch (error) {
        console.log("error");
        res.status(500).json({message: "Server Error"});
    }
});

app.get("/userDataWithAudio", async(req,res) => {
    try {
        const result = await db.query("SELECT * FROM detected_audios WHERE user_id = $1 ORDER BY date DESC LIMIT(5);", [req.user.id]);
        console.log(result.rows);
        return res.json(result.rows);

    } catch (error) {
        console.log("error");
        res.status(500).json({message: "Server Error"});
    }
});



// To be Deleted When Flutter Already ADD Sign In and Sign Up
// app.post("/predict", upload.single('audio') ,async(req, res) => {
//     try {
//         console.log(req.file);
//         if (!req.file) {
//             return res.status(400).json({ message: "No audio file uploaded" });
//         }
        

//         // console.log("From Predict......",req.user);
//         const filePath = req.file.path;

//         // const file = req.file.originalname.split(".");

//         // const fileName = file[0]
//         // const audioType = file[1]
//         // const uploadTime = req.body.uploadTime;
//         // const id = req.user.id;
    
//         // Placeholder: Process the audio file as needed
//         console.log("Audio file uploaded:", filePath);

//         const audioData = fs.readFileSync(filePath);

//         // Read the uploaded file
//         const fileStream = fs.createReadStream(filePath);

//         // Create a FormData object to send to the Python API
//         const formData = new FormData();
//         formData.append("audio", fileStream, req.file.originalname);


//         const response = await axios.post("http://localhost:5000/predict", formData, {
//             headers: formData.getHeaders(), // Include headers from FormData
//         });

//         // Clean up the uploaded file if not needed after processing
//         fs.unlinkSync(filePath);

//         // const result = await db.query("SELECT * FROM detected_audios WHERE file_name = $1 AND user_id = $2;",[fileName, id] );
//         // if (result.rows.length == 0){

//         //     const database = await db.query("INSERT INTO detected_audios(file_name, audio_data, audio_type, detection_value, date, user_id) VALUES($1, $2, $3, $4, $5, $6)", [fileName, audioData, audioType, response.data.prediction, uploadTime, id] );
//         // }



//         console.log(response.data);
//         // Send a success message back to the frontend
//         res.status(200).json(response.data);
//         } catch (error) {
//             console.error("Error handling audio file:", error);
//             res.status(500).json({ message: "Internal Server Error" });
//         }
// });


// Final Backend for Web
app.get("/game", async(req, res) => {
    try {

        const userID = req.user.id;
        console.log(userID);
    //    const result = await db.query("SELECT * FROM game_audios WHERE id NOT IN (SELECT game_audio_id FROM interactive_game WHERE user_id = $1) ORDER BY RANDOM() LIMIT 1;", [userID]);
        const result = await db.query("SELECT * FROM game_audios ORDER BY RANDOM() LIMIT 1;")
    // if (result.rows.length == 0){
    //         return res.status(404).send("No New Audio to Show to the User");
    //     }
        console.log(result.rows[0]);
        const audioBuffer = result.rows[0].audio_data;

        const type = result.rows[0].typeofaudio;

        const gameAudioID = result.rows[0].id

       // Log to verify it's not null
        console.log("Type from DB:", type);

        res.setHeader("Content-Type", "audio/ogg");
        res.setHeader("X-Audio-Type", type);
        res.send(audioBuffer);

       const insertDB = await db.query("INSERT INTO interactive_game (user_id, game_audio_id) VALUES ($1, $2) ON CONFLICT DO NOTHING RETURNING *;", [userID, gameAudioID]);
        if (insertDB.rows.length == 0){
            console.log("Duplicated Insertions!!!")
        }
        else{
            console.log(insertDB.rows[0]);

        }

    } catch (err) {
        console.error("Error fetching audio:", err);
        res.status(500).send("Server error");
    }
});


 //To be Deleted After Flutter ADD Sign in and Sign Up
// app.get("/game", async (req, res) => {
//     try {
//          const result = await db.query("SELECT * FROM game_audios ORDER BY RANDOM() LIMIT 1;");
//         if (result.rows.length === 0) {
//             return res.status(404).send("No audio found");
//         }
//        // This must match the actual column name in your DB
//         const audioBuffer = result.rows[0].audio_data;
//         const type = result.rows[0].typeofaudio; // e.g. "Real" or "Fake"

//        // Log to verify it's not null
//         console.log("Type from DB:", type);

//        // Send the audio and the custom header
//         res.setHeader("Content-Type", "audio/ogg");
//         res.setHeader("X-Audio-Type", type);
//         res.send(audioBuffer);
//     } catch (err) {
//         console.error("Error fetching audio:", err);
//         res.status(500).send("Server error");
//     }
// });


// TTS Model API
// http://127.0.0.1:5000/generate_audio
app.post("/tts", async (req, res) => {

    try {
        console.log(req.body)
        const response = await axios.post("http://127.0.0.1:5000/generate_audio", req.body, {
            headers: {
                'Content-Type': 'application/json'
            },
            responseType: "arraybuffer",
        });

        const audioBuffer = Buffer.from(response.data)
        console.log(req.user)
        const result = await db.query ("INSERT INTO text_to_speech(input_text, audio_of_text, character_id, user_id) VALUES ($1, $2, $3, $4) RETURNING *;", [req.body["text"], audioBuffer, req.body["character_id"], req.user.id]);
        console.log(result.rows[0]);
        // const audioData = result.rows[0].audio_of_text;
        res.setHeader("Content-Type", "audio/ogg");
        res.send(audioBuffer);        

        // console.log(response)
        
    } catch (error) {
        console.error("Error in /tts endpoint:", error.message);
        res.status(500).json({ error: error.message });
    }



});

// configure multer to accept exactly one file under "source" OR "music"
const uploadEither = upload.fields([
    { name: "source", maxCount: 1 },
    { name: "music",  maxCount: 1 },
  ]);

app.post("/speechToSpeech",uploadEither, async (req, res, next) => {
    try {
        console.log(req.body);
        const fileData =
        req.files.source?.[0]  // when mode==="speech-to-speech"
        ?? req.files.music?.[0]; // when mode==="speech-to-music"
    
      if (!fileData) {
        return res.status(400).json({ message: "No audio file uploaded" });
      }
        

        // console.log("From Speech to Speech ......",req.user);
        const filePath = fileData.path;

        const id = req.user.id;
    
        const character_id = req.body.character_id;

        const mode = req.body.mode;
        // Placeholder: Process the audio file as needed
        console.log("Audio file uploaded:", filePath);

        // const audioData = fs.readFileSync(filePath);

        // Read the uploaded file
        const fileStream = fs.createReadStream(filePath);

        if (mode == "speech-to-speech"){ // Without Music
            // Create a FormData object to send to the Python API
            const formData = new FormData();
            formData.append("source", fileStream, fileData.originalname);
            formData.append("character_id", character_id);
    
            // NEVER FORGET TO CHANGE THE URL OF THE API EVERY RUN !!!!!!
            const apiRes = await axios.post(
              "https://f67e07b3b6b6.ngrok-free.app/convert",
              formData,
              {
                headers: formData.getHeaders(), // Include headers from FormData
                responseType: "arraybuffer",
              }
            );
            
                res.setHeader('Content-Type', 'audio/wav');
                res.send(Buffer.from(apiRes.data));  // send the buffered audio
            }
            else{
                // Create a FormData object to send to the Python API
                const formData = new FormData();
                formData.append("music", fileStream, fileData.originalname);
                formData.append("character_id", character_id);
                
                // NEVER FORGET TO CHANGE THE URL OF THE API EVERY RUN !!!!!!
                const apiRes = await axios.post(
                  "https://03dc-34-82-144-1.ngrok-free.app/convert_music",
                  formData,
                  {
                    headers: formData.getHeaders(), // Include headers from FormData
                    responseType: "arraybuffer",
                  }
                );
                res.setHeader('Content-Type', 'audio/wav');
                res.send(Buffer.from(apiRes.data));  // send the buffered audio
            }
            
            
            // Clean up the uploaded file if not needed after processing
            fs.unlinkSync(filePath);
            
        const result =  await db.query("INSERT INTO converted_audios(user_id, character_id) VALUES($1, $2) RETURNING *;", [id, character_id]);

        console.log(result.rows[0]);

        } catch (error) {
            console.error("Error handling audio file:", error);
            res.status(500).json({ message: "Internal Server Error" });
        }
});



app.post("/signin", (req, res, next) => {
    passport.authenticate("local", (err, user, info) => {
        if (err) {
            console.error(err);
            return res.status(500).send("Internal Server Error");
        }
        if (!user) {
            return res.status(401).send(info.message || "Wrong Email or Password");
        }
        req.logIn(user, (loginErr) => {
            if (loginErr) {
                console.error(loginErr);
                return res.status(500).send("Login Failed");
            }
            return res.status(200).send("Successfully Signed In");
        });
    })(req, res, next);
});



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
            const user = checkDB.rows[0];
            req.login(user, (err) => {
                console.log("Successfully SignUp");
                return res.status(200).send("SignUp Successfully");
            })
            // return res.status(200).send("SignUp Successfully");

                    });
        }
    catch (err) {
        console.error(err);
        return res.status(500).send("Internal Server Error");
    }

});


passport.use("local", new Strategy({usernameField: "email"},async function verify(email, password, cb) {
    console.log(email);
        // res.status(200).json({message: "Successfully Signin"});
        try {
            // const emailFromSignIn = req.body.email
            const result = await db.query("SELECT * FROM users WHERE email = $1;", [email]);
            console.log(result.rows[0]);
            if (result.rows.length > 0){
                const user = result.rows[0];
                const passwordFromDB = result.rows[0].password;
                bcrypt.compare(password, passwordFromDB, (err, valid) => {
                    if(err){
                        console.error("Error in comparing password");
                        // return res.status(500).send("Internal Server Error");
                        return cb (err);
                    } 
                    if (valid){
                            // return res.status(200).send("Password Matching Successfully SignIn");
                            return cb(null, user);
                        }
                    console.error("Password Doesn't match");
                    // return res.status(401).send("Wrong Email or Password");
                    return cb(null, false, {message: "Wrong Email or Password"});
                        });
            } else {
                console.error("Email Not Exist");
                // return res.status(404).send("Wrong Email Or Password");
                return cb(null, false, {message: "User Not Found"});
    
            }
        }
        catch (err) {
            console.log(err);
            // return res.status(500).send("Internal Server Error");
        
    }
}));


passport.use("google", new GoogleStrategy({
    clientID: process.env.GOOGLE_CLIENT_ID,
    clientSecret: process.env.GOOGLE_CLIENT_SECRET,
    callbackURL: "http://localhost:4000/auth/google"
} , async(accessToken, refreshToken, profile, cb) => {
    try {
        console.log(profile);
        const result = await db.query("SELECT * FROM users WHERE email = $1;", [profile.email]);
        if (result.rows.length === 0){
            const newUser = await db.query ("INSERT INTO users (first_name, last_name, email, password) VALUES ($1, $2, $3, $4);", [profile.given_name, profile.family_name ,profile.email, "google"]);
            return cb(null, newUser.rows[0]);
        }else {
            // Already Exist
            return cb(null, result.rows[0]);
        }
    } catch (err) {
        return cb(err);
    }
}
));

//! google flutter 
app.post("/google-signin", async (req, res) => {
  try {
    const { email, displayName, photoURL, uid } = req.body;

    console.log("=== Google Sign-in Debug ===");
    console.log("Request body:", { email, displayName, uid });

    const nameParts = displayName ? displayName.split(" ") : ["", ""];
    const firstName = nameParts[0] || "";
    const lastName = nameParts.length > 1 ? nameParts.slice(1).join(" ") : "";

    const result = await db.query("SELECT * FROM users WHERE email = $1", [
      email,
    ]);

    let user;
    if (result.rows.length === 0) {
      const insertResult = await db.query(
        `INSERT INTO users (first_name, last_name, email, password, country) 
         VALUES ($1, $2, $3, $4, $5) RETURNING *`,
        [firstName, lastName, email, uid, "Egypt"]
      );
      user = insertResult.rows[0];
      console.log("New Google user created:", user);
    } else {
      user = result.rows[0];
      console.log("Existing Google user found:", user);
    }

    // Login the user and create session
    req.login(user, (err) => {
      if (err) {
        console.error("❌ Error during req.login:", err);
        return res.status(500).json({ message: "Failed to create session" });
      }

      console.log("✅ req.login successful");
      console.log("Session after login:", {
        sessionID: req.sessionID,
        passport: req.session.passport,
        isAuthenticated: req.isAuthenticated(),
        user: req.user,
      });

      // Explicitly save the session
      req.session.save((saveErr) => {
        if (saveErr) {
          console.error("❌ Error saving session:", saveErr);
          return res.status(500).json({ message: "Failed to save session" });
        }

        console.log("✅ Session saved successfully");
        console.log("Final session state:", {
          sessionID: req.sessionID,
          passport: req.session.passport,
        });

        return res.status(200).json({
          message: "Google sign-in successful",
          user: {
            id: user.id,
            email: user.email,
            firstName: user.first_name,
            lastName: user.last_name,
            country: user.country,
          },
        });
      });
    });
  } catch (err) {
    console.error("Error in /google-signin:", err);
    res.status(500).json({ message: "Internal server error" });
  }
});
//! end of google flutter

passport.serializeUser((user, cb) => {
    cb(null, user);
});

passport.deserializeUser((user, cb) => {
    cb(null, user);
});


app.listen(port , () => {
    console.log(`Server is running at http://localhost:${port}/`);
});
