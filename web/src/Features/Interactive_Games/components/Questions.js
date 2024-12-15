import React from 'react'
import "../styles/questions.css"
import test from "../../../assets/test_voices/3lwa.ogg";
import { useTranslation } from "react-i18next";

export default function Questions()
{
  const { t } = useTranslation();
  return (
    <div className="questions">
      <div className="title">
        <div className="questions-score">Score: 4 / 5</div>
        <div className="questions-title">
          <h2>Round 0 of 5</h2>
          <p>"{t("identify")}"</p>
        </div>
      </div>

      <div className="choices">
        <button className="real-button">{t("real")}</button>
        <button className="fake-button">{t("fake")}</button>
      </div>
      <div className="audio" style={{ textAlign: "center" }}>
        <audio controls src={test}></audio>
      </div>
    </div>
  );
}
