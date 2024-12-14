import React from 'react'
import './styles/nav_bar.css'
import voiceNav from "../assets/images/voice_nav.svg";
import { NavLink } from "react-router-dom";
import CustomButton from "../core/utils/components/button";
import { useNavigate } from "react-router-dom";
import { useTranslation } from "react-i18next";



export default function NavBar()
{
  const { t } = useTranslation();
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
        <h3>{t('appName') }</h3>
        <img src={voiceNav} alt="voice" />
      </div>
      <ul>
        <li>
          <NavLink
            to="/"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("home")}
          </NavLink>
          <NavLink
            to="/about"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("about")}
          </NavLink>
          <NavLink
            to="/contact"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("contactUS")}
          </NavLink>
        </li>
      </ul>
      <div className="buttons">
        <CustomButton text={t("signIn")} handlRegister={handleSignIn} />
        <CustomButton text={t("signUp")} handlRegister={handleSignUp} />
      </div>
    </div>
  );
}
