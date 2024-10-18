import React from 'react'
import talkingImage from "../../../assets/images/talking.svg";
import "../styles/body.css"
import arrow from "../../../assets/images/arrow.svg";
import lines from "../../../assets/images/test.svg";

export default function Body() {
  return (
    <div className="body">
      {console.log(window.innerWidth)}
      <img className="lines" src={lines} alt="" />
      <div className="text">
        <h3>
          Experience the
          <br /> Future of <span>Audio</span>
          <br />
          <span>Technology</span>
        </h3>

        <p>
          With advanced AI, Audio Deep fake allows you to explore
          <br /> digital audio's potential. Identify AI-generated voices, create
          <br />
          new ones, or play interactive games—endless possibilities
          <br /> await!
        </p>

        <button className="working custom-button">
          How it work <img src={arrow} alt="" />
        </button>
      </div>

      <div className="image"></div>
      <img className="talking" src={talkingImage} alt="talking" />
    </div>
  );
}
