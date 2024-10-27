import React from 'react'
import DetectionNavBar from '../detection/components/DetectionNavBar'
import "./styles/interactive_games.css"

export default function InteractiveGames() {
  return (
    <div className="games-container">
      <div className="content">
        <DetectionNavBar />

        <div className="challenge">
          <h2>Can You Detect the Audio Deep fake?</h2>
          <p>"challenge the AI and test your skills!"</p>

          <button className="custom-button">Start the Challenge!</button>
          <div className="challenge-seperator"></div>
        </div>

        <div className="info">
          <h5>Welcome to the Audio Deepfake Challenge!</h5>
          <p>
            In this exciting game, you will put your skills to the test by
            determining whether audio recordings are real or deep fakes. <br />{" "}
            Are you ready to challenge the AI? <br /> Click the "Next" button to
            listen, then decide if the audio is authentic or fake. Each round
            counts towards your score.
          </p>
        </div>
      </div>
      <div class="spacer"></div>
    </div>
  );
}
