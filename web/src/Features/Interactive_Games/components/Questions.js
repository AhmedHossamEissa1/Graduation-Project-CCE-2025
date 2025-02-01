import React, { useState } from "react";
import "../styles/questions.css";
import test from "../../../assets/test_voices/3lwa.ogg";
import { useTranslation } from "react-i18next";


export default function Questions() {
  const [score, setScore] = useState(0);
  const [round, setRound] = useState(0);
  const { t } = useTranslation();

  const reset = ()  =>
  {
        if (round == 5) {
          setScore((prevScore) => 0);
          setRound((prevRound) => 0);
          //end game
          console.log("at the end Score:", score);
          console.log("Round:", round);
        }
  }

  const realChoice = () =>
  {
    //must check if it correct
    setScore((prevScore) => prevScore + 1); // Increments score
    setRound((prevRound) => prevRound + 1); // Increments round
    console.log("Score:", score );
    console.log("Round:", round );
    reset();

  };

  const fakeChoice = () =>
  {
    //must check if it correct

    setRound((prevRound) => prevRound + 1);
    console.log("Score:", score + 1);
    console.log("Round:", round + 1);

    reset();
  };

  return (
    <div className="questions">
      <div className="title">
        <div className="questions-score">
          {t("score")} : {score} / 5
        </div>
        <div className="questions-title">
          <h2>{t("round")}  {round}  {t("of")} 5</h2>
          <p>"{t("identify")}"</p>
        </div>
      </div>

      <div className="choices">
        <button className="real-button" onClick={realChoice}>
          {t("real")}
        </button>
        <button className="fake-button" onClick={fakeChoice}>
          {t("fake")}
        </button>
      </div>
      <div className="audio" style={{ textAlign: "center" }}>
        <audio controls src={test}></audio>
      </div>
    </div>
  );
}
