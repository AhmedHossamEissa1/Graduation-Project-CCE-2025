import Home from "./Features/home/Home";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
// import NavBar from "./components/nav_bar"

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Home />} />
      </Routes>
    </Router>
  );
}

export default App;
