import React from 'react'
import "../styles/voice_results.css"
import trash from "../../../assets/images/trash.svg"
import play from "../../../assets/images/play_detection.svg"

export default function VoiceResults() {
  return (
    <div className="results-total">
      <div className="outer">
        <h4>Results</h4>
        <h4>Clear All</h4>
      </div>
      <div className="inner">
        <div className="first">
          <img src={play} alt="play" />

          <div className="voice-data">
            <p>name</p>
            <p>date</p>
          </div>
        </div>

        <div className="last">
          <div className="result-fake">Fake</div>
          <div className="result-real">Real</div>
          <img src={trash} alt="trash" />
        </div>
      </div>
    </div>
  );
}
