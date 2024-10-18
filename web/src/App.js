import Home from "./Features/home/Home";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import About from "./Features/about_us/About";
import Detection from "./Features/detection/Detection";
// import NavBar from "./components/nav_bar"

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
        <Route path="/detect-audio" element={<Detection />} />
        {/* <Route path="/speech-to-speech" element={<SpeechToSpeech />} /> */}
        {/* <Route path="/interactive-games" element={<InteractiveGames />} /> */}
      </Routes>
    </Router>
  );
}

export default App;
