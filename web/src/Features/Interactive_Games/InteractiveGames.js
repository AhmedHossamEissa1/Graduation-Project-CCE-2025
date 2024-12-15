import React, { useState } from "react";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import "./styles/interactive_games.css";
import Questions from "./components/Questions";
import { useTranslation } from "react-i18next";

export default function InteractiveGames()
{
  const { t } = useTranslation();
  // State to track if the challenge has started
  const [isChallengeStarted, setIsChallengeStarted] = useState(false);

  // Function to handle button click
  const startChallenge = () => {
    setIsChallengeStarted(true);
  };

  return (
    <div className="games-container">
      <div className="content">
        <DetectionNavBar />

        {/* Conditionally render the challenge section based on isChallengeStarted */}
        <div
          className="challenge"
          style={{ display: isChallengeStarted ? "none" : "block" }}
        >
          <h2>{t("canYou")}</h2>
          <p>"{t('challenge')}"</p>

          <button className="custom-button" onClick={startChallenge}>
            {t("startChallenge")}
          </button>
          <div className="challenge-seperator"></div>
        </div>

        <div
          className="game-voices"
          style={{ display: isChallengeStarted ? "block" : "none" }}
        >
          <Questions />
        </div>

        <div className="info">
          <h5>{ t("welcomeTo")}</h5>
          <p>
            {t("excitingGame")}<br />
            {t("ready")}<br /> {t("clickGame")}
          </p>
        </div>
      </div>
      <div className="spacer"></div>
    </div>
  );
}
