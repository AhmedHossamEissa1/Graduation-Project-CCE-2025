import React from "react";
import { NavLink } from "react-router-dom";
import voiceNav from "../../../assets/images/voice_nav.svg";
import "../styles/nav_styles.css";

export default function DetectionNavBar() {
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
            to="/speech-to-speech"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Speech to speech
          </NavLink>
          <NavLink
            to="/interactive-games"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Interactive Games
          </NavLink>
        </li>
      </ul>
    </div>
  );
}
