import React from "react";
import "../styles/nav_styles.css";
import voiceNav from "../../../assets/images/voice_nav.svg";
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
          <NavLink
            to="/detect-audio"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Detection
          </NavLink>
          <NavLink
            to="/Speech-to-speech"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Speech to speech
          </NavLink>
          <NavLink
            to="/contact"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Interactive Games
          </NavLink>
        </li>
      </ul>
    </div>
  );
}
