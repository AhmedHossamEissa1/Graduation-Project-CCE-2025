import React, { useEffect, useState } from "react";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import { useTranslation } from "react-i18next";

// Import i18n and components
import "./i18n";
import Home from "./Features/home/Home";
import About from "./Features/about_us/About";
import Detection from "./Features/detection/Detection";
import Speech from "./Features/speech_to_speeach/Speech";
import SpeechChoices from "./Features/speech_to_speeach/SpeechChoices";
import InteractiveGames from "./Features/Interactive_Games/InteractiveGames";
import SignUp from "./Features/Rigster/SignUp";
import SignIn from "./Features/Rigster/SignIn";
import Setting from "./Features/settings/Setting";
import TextToSpeech from "./Features/text_to_speech/TextToSpeech";

function App() {
  const { i18n } = useTranslation();
  const [direction, setDirection] = useState("ltr");

useEffect(() => {
  const dir = i18n.language === "ar" ? "rtl" : "ltr";
  setDirection(dir);
  document.body.setAttribute("dir", dir);
}, [i18n.language]);

  return (
    <Router>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
        <Route path="/detect-audio" element={<Detection />} />
        <Route path="/speech" element={<Speech />} />
        <Route path="/speech-to-speech" element={<SpeechChoices />} />
        <Route path="/interactive-games" element={<InteractiveGames />} />
        <Route path="/sign-up" element={<SignUp />} />
        <Route path="/sign-in" element={<SignIn />} />
        <Route path="/settings" element={<Setting />} />{" "}
        <Route path="/text-to-speech" element={<TextToSpeech />} />
        {/* Add the Setting route */}
      </Routes>
    </Router>
  );
}

export default App;
