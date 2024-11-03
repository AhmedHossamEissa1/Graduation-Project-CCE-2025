import React from 'react'
import './styles/nav_bar.css'
import voiceNav from "../assets/images/voice_nav.svg";
import { NavLink } from "react-router-dom";
import CustomButton from "../core/utils/components/button";
import { useNavigate } from "react-router-dom";



export default function NavBar()
{
  
  const navigate = useNavigate();
  const handleSignUp = () => {
    navigate("/sign-up");
  };

    const handleSignIn = () => {
      navigate("/sign-in");
    };

  return (
    <div className="app_bar">
      <div className="deef-fake">
        <h3>Audio Deep Fake</h3>
        <img src={voiceNav} alt="voice" />
      </div>

      <ul>
        <li>
          <NavLink
            to="/"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Home
          </NavLink>
          <NavLink
            to="/about"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            About
          </NavLink>
          <NavLink
            to="/contact"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            Contact Us
          </NavLink>
        </li>
      </ul>

      <div className="buttons">
        <CustomButton text="Sign In" handlRegister={handleSignIn} />
        <CustomButton text="Sign Up" handlRegister={handleSignUp} />
      </div>
    </div>
  );
}
