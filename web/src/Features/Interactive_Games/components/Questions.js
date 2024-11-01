import React from 'react'
import "../styles/questions.css"
import test from "../../../assets/test_voices/3lwa.ogg";

export default function Questions() {
  return (
    <div className="questions">
      <div className="title">
        <div className="questions-score">Score: 4 / 5</div>
        <div className="questions-title">
          <h2>Round 0 of 5</h2>
          <p>"Can You Identify If This Audio Is Real Or Fake?"</p>
        </div>
      </div>

      <div className="choices">
        <button className="real-button">Real</button>
        <button className="fake-button">Fake</button>
      </div>
      <div className="audio" style={{ textAlign: "center" }}>
        <audio controls src={test}></audio>
      </div>
    </div>
  );
}
