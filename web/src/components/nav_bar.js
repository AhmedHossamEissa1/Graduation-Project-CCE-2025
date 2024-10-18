import React from 'react'
import './styles/nav_bar.css'
import voiceNav from "../assets/images/voice_nav.svg";
import { NavLink } from "react-router-dom";

export default function NavBar() {
  return (
    <div className="app_bar">
      <div className="deef-fake">
        <h3>Audio Deep Fake</h3>
        <img src={voiceNav} alt="voice" />
      </div>

      <ul>
        <li>
          <NavLink to="/home" activeClassName="active-link">
            Home
          </NavLink>
          <NavLink exact to="/" activeClassName="active-link">
            About
          </NavLink>
          <NavLink to="/contact" activeClassName="active-link">
            Contact Us
          </NavLink>
        </li>
      </ul>

      <div className="buttons">
        <button>Sign In</button>
        <button>Sign Up</button>
      </div>
    </div>
  );
}
