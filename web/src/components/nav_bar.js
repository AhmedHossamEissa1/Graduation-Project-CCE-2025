import React from 'react'
import './styles/nav_bar.css'
import voiceNav from "../assets/images/voice_nav.svg";

export default function NavBar() {
  return (
    <div className="app_bar">
      <div className="deef-fake">
        <h3>Audio Deep Fake</h3>
        <img src={voiceNav} alt="voice" />
      </div>

      <ul>
        <li>
          <a href="/home">Home</a>
          <a href="/">About</a>
          <a href="/">Contact Us</a>
        </li>
      </ul>

      <div className="buttons">
        <button>Sign In</button>
        <button>Sign Up</button>
      </div>
    </div>
  );
}
