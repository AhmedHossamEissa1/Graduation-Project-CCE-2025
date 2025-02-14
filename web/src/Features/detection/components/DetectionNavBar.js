import React from "react";
import { NavLink } from "react-router-dom";
import voiceNav from "../../../assets/images/voice_nav.svg";
import "../styles/nav_styles.css";
import { useTranslation } from "react-i18next";

export default function DetectionNavBar()
{
  const { t } = useTranslation();
  return (
    <div className="app_bar">
      <div className="deef-fake">
        <h3>{t("appName")}</h3>
        <img src={voiceNav} alt="voice" />
      </div>

      <ul>
        <li>
          <NavLink
            to="/detect-audio"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("detectionCardTitle")}
          </NavLink>
          <NavLink
            to="/speech-to-speech"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("speechCardTitle")}
          </NavLink>
          <NavLink
            to="/interactive-games"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("gamesCardTitle")}
          </NavLink>

          <NavLink
            to="/text-to-speech"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("textToSpeechCardTitle")}
          </NavLink>

        </li>
      </ul>
    </div>
  );
}
