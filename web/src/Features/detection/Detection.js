import React from 'react'
import NavBar from './components/NavBar'
import "./styles/body.css"
import Card from './components/CardDetect';
import "./styles/card.css"
import upload from "../../assets/images/upload.svg"

export default function Detection() {
  return (
    <div className="container">
      <NavBar />
      <div className="detection-body">
        <Card
          icon={upload}
          title="From audio file"
          description={`Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style."`}
              />
              
      </div>
    </div>
  );
}
