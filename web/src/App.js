import Home from "./Features/home/Home";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import About from "./Features/about_us/About";
import Detection from "./Features/detection/Detection";
import Speech from "./Features/speech_to_speeach/Speech";
import InteractiveGames from "./Features/Interactive_Games/InteractiveGames";
import SignUp from "./Features/Rigster/SignUp";
import SignIn from "./Features/Rigster/SignIn";
// import NavBar from "./components/nav_bar"


function App() {
  return (
    <Router>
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
