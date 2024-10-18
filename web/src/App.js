import Home from "./Features/home/Home";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import About from "./Features/about_us/About";
// import NavBar from "./components/nav_bar"

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
      </Routes>
    </Router>
  );
}

export default App;
