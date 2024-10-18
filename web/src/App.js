import Home from "./Features/home/Home";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import NavBar from "./components/nav_bar"

function App() {
  return (
    <Router>
      <div>
        <NavBar />
        <Routes>
          <Route path="/home" component={Home} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;
