
import React, { useState, useEffect } from "react";
import "../styles/questions.css";
import { useTranslation } from "react-i18next";
import { useNavigate } from "react-router-dom";
import { BackendEndPoints } from "../../../core/backend_end_points/backend_end_points";
import "../styles/questions.css";
import Reset from "./Reset";

export default function Questions() {
  const [score, setScore] = useState(0);
  const [round, setRound] = useState(0);
  const [audioSrc, setAudioSrc] = useState(null);
  const [isAuthorized, setIsAuthorized] = useState(null);
  const [correctType, setCorrectType] = useState("");
  const [gameOver, setGameOver] = useState(false);
  const [showFeedback, setShowFeedback] = useState(false);
  const [isCorrectAnswer, setIsCorrectAnswer] = useState(false);
  const { t } = useTranslation();
  const navigate = useNavigate();

  useEffect(() => {
    const checkAuth = async () => {
      try {
        const response = await fetch(BackendEndPoints.base_url+BackendEndPoints.checkAuth, {
          method: "GET",
          credentials: "include",
        });

        if (!response.ok) {
          throw new Error("Unauthorized");
        }

        // const data = await response.json();
        setIsAuthorized(true);
      } catch (error) {
        setIsAuthorized(false);
        navigate("/sign-in");
      }
    };
    checkAuth();
  }, [navigate]);

  useEffect(() => {
    if (round === 5) {
      setGameOver(true);
    }
  }, [round]);

  useEffect(() => {
    fetchAudio();
  }, [round]);

  const fetchAudio = async () => {
    try {
      const response = await fetch(
        BackendEndPoints.base_url + BackendEndPoints.game,
        {
          credentials: "include",
        }
      );
      const audioBlob = await response.blob();
      const audioUrl = URL.createObjectURL(audioBlob);
      setAudioSrc(audioUrl);
      setCorrectType(response.headers.get("X-Audio-Type"));
    } catch (error) {
      console.error("Error fetching audio:", error);
    }
  };

  // const handleReset = () => {
  //   setGameOver(false);
  //   setScore(0);
  //   setRound(0);
  //   fetchAudio();
  // };
  const handleChoice = (userChoice) => {
    const isCorrect = userChoice === correctType;
    setIsCorrectAnswer(isCorrect);
    setShowFeedback(true);

    if (isCorrect) {
      setScore((prevScore) => prevScore + 1);
    }

    // Hide feedback after 1.5 seconds and move to next round
    setTimeout(() => {
      setShowFeedback(false);
      setRound((prevRound) => prevRound + 1);
    }, 1500);
  };

  if (isAuthorized === null) {
    return <div>Loading......</div>;
  }

  return (
    <div>
      {!gameOver ? (
        <div className="questions">
          <div className="title">
            <div className="questions-score">
              {t("score")} : {score} / 5
            </div>
            <div className="questions-title">
              <h2>
                {t("round")} {round} {t("of")} 5
              </h2>
              <p>"{t("identify")}"</p>
            </div>
          </div>{" "}
          <div className="choices">
            <button
              className="real-button"
              onClick={() => handleChoice("Real")}
              disabled={showFeedback}
            >
              {t("real")}
            </button>
            <button
              className="fake-button"
              onClick={() => handleChoice("Fake")}
              disabled={showFeedback}
            >
              {t("fake")}
            </button>
          </div>
          {showFeedback && (
            <div
              className={`feedback ${
                isCorrectAnswer ? "correct" : "incorrect"
              }`}
            >
              <span className="feedback-icon">
                {isCorrectAnswer ? "✓" : "✗"}
              </span>
            </div>
          )}
          <div className="audio" style={{ textAlign: "center" }}>
            {audioSrc ? (
              <audio controls src={audioSrc}></audio>
            ) : (
              <p>Loading audio...</p>
            )}
          </div>
          <div className="reset">
            <Reset onReset={() => window.location.reload()} />
          </div>
        </div>
      ) : (
        <div className="reset" style={{ display: "flex" }}>
          <Reset onReset={() => window.location.reload()} score={score} />
        </div>
      )}
    </div>
  );
}
