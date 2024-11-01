import React, { useState } from "react";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import "./styles/interactive_games.css";
import Questions from "./components/Questions";

export default function InteractiveGames() {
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
          <h2>Can You Detect the Audio Deepfake?</h2>
          <p>"Challenge the AI and test your skills!"</p>

          <button className="custom-button" onClick={startChallenge}>
            Start the Challenge!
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
          <h5>Welcome to the Audio Deepfake Challenge!</h5>
          <p>
            In this exciting game, you will put your skills to the test by
            determining whether audio recordings are real or deep fakes. <br />
            Are you ready to challenge the AI? <br /> Click the "Next" button to
            listen, then decide if the audio is authentic or fake. Each round
            counts towards your score.
          </p>
        </div>
      </div>
      <div className="spacer"></div>
    </div>
  );
}
