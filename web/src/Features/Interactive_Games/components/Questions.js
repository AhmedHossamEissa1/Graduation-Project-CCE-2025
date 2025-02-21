import React, { useState, useEffect } from "react";
import "../styles/questions.css";
import { useTranslation } from "react-i18next";
import { useNavigate } from "react-router-dom";


export default function Questions() {
  const [score, setScore] = useState(0);
  const [round, setRound] = useState(0);
  const [audioSrc, setAudioSrc] = useState(null); 
  const [isAuthorized, setIsAuthorized] = useState(null);
  const [correctType, setCorrectType] = useState("")
  const { t } = useTranslation();
  const navigate = useNavigate();

  useEffect(()=> {
    const checkAuth = async ()=>{
      try {
        const response = await fetch("http://localhost:4000/checkAuth", {
          method: "GET",
          credentials: "include"
        });


        if (!response.ok){
          throw new Error("Unauthorized");
        }

        const data = await response.json();
        console.log("Authorized User:", data.user);
        setIsAuthorized(true);
      } catch (error) {
        console.error("Authorization error:", error);
        setIsAuthorized(false);
        navigate("/sign-in");
      }
    };
      checkAuth();

  }, [navigate]);


  useEffect(() => {
    fetchAudio();
  }, [round]);

  const fetchAudio = async () => {
    try {
      const response = await fetch("http://localhost:4000/game", {
        credentials: "include"
      });
      if (!response.ok) {
        throw new Error("Failed to fetch audio");
      }
      // console.log(response);
      const audioBlob = await response.blob();
      const audioUrl = URL.createObjectURL(audioBlob);
      setAudioSrc(audioUrl);

      const detectedType = response.headers.get("X-Audio-Type");
      // console.log(detectedType) 
      setCorrectType(detectedType);
    } catch (error) {
      console.error("Error fetching audio:", error);
    }
  };

  if (isAuthorized === null){
    return <div>Loading......</div>
  }

  const handleChoice = (userChoice) => {

    setRound((prevRound) => prevRound + 1);

    if (userChoice === correctType) {
      setScore((prevScore) => prevScore + 1); 
    }

    if (round + 1 === 5) {
      setTimeout(() => {
        setScore(0);
        setRound(0);
      }, 10000); 
    }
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
        <button className="real-button" onClick={() => handleChoice("Real")}>
          {t("real")}
        </button>
        <button className="fake-button" onClick={() => handleChoice("Fake")}>
          {t("fake")}
        </button>
      </div>
      <div className="audio" style={{ textAlign: "center" }}>
        {audioSrc ? <audio controls src={audioSrc}></audio> : <p>Loading audio...</p>}
      </div>
    </div>
  );
}
