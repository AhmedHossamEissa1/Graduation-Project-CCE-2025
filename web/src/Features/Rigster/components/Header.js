import React from 'react';
import voiceNavWhite from "../../../assets/images/voice_nav_white.svg";
import "../styles/header.css";

export default function Header() {
  return (
    <div>
      <div className="header">
        <h3>Audio Deep Fake</h3>
        <img src={voiceNavWhite} alt="voice" />
      </div>
    </div>
  );
}
