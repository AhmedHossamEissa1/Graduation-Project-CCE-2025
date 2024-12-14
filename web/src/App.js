import React from "react";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import { useTranslation } from "react-i18next";

// Import i18n and components
import "./i18n"; // Add this line to import the i18n configuration
import Home from "./Features/home/Home";
import About from "./Features/about_us/About";
import Detection from "./Features/detection/Detection";
import Speech from "./Features/speech_to_speeach/Speech";
import InteractiveGames from "./Features/Interactive_Games/InteractiveGames";
import SignUp from "./Features/Rigster/SignUp";
import SignIn from "./Features/Rigster/SignIn";

function App() {
  const { t, i18n } = useTranslation();

  // Language switcher
  const changeLanguage = (lang) => {
    i18n.changeLanguage(lang); // Change language dynamically
  };

  return (
    <Router>
      <div>
        {/* Language Switcher */}
        <button onClick={() => changeLanguage("en")}>English</button>
        <button onClick={() => changeLanguage("ar")}>Arabic</button>
      </div>

      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
        <Route path="/detect-audio" element={<Detection />} />
        <Route path="/speech-to-speech" element={<Speech />} />
        <Route path="/interactive-games" element={<InteractiveGames />} />
        <Route path="/sign-up" element={<SignUp />} />
        <Route path="/sign-in" element={<SignIn />} />
      </Routes>
    </Router>
  );
}

export default App;
