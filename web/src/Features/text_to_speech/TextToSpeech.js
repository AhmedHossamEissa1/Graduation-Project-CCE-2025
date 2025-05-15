import React, { useState, useEffect } from "react";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import CustomButton from "../../core/utils/components/button";
import { useTranslation } from "react-i18next";
import "./styles/text_to_speech.css";
import CharactersList from "../../components/CharactersList_tts";
import { useNavigate } from "react-router-dom";
import { BackendEndPoints } from "../../core/backend_end_points/backend_end_points";

export default function TextToSpeech() {
  const { t } = useTranslation();
  const [text, setText] = useState("");
  const [audioSrc, setAudioSrc] = useState("");
  const [selectedCharacter, setSelectedCharacter] = useState(2);
  const [isLoading, setIsLoading] = useState(false);
  const [isAuthorized, setIsAuthorized] = useState(null); // Authorization state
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
      if (audioSrc) {
        const audio = new Audio(audioSrc);
        audio.play().catch((error) => {
          console.error("Audio playback failed:", error);
        });
      }
    }, [audioSrc]);

  if (isAuthorized === null){
    return <div>Loading......</div>
  }

  if (isAuthorized === false) {
    return null;
  }


  const handleConvert = async () => {
    if (!text.trim()) {
      alert(t("pleaseEnterText"));
      return;
    }

    setIsLoading(true);
    try {
      const response = await fetch(BackendEndPoints.base_url+BackendEndPoints.tts, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ text, character_id: selectedCharacter }),
        credentials: "include",
      });

      if (!response.ok) {
        const errorText = await response.text();
        throw new Error(
          `${t("serverError")} (${response.status}): ${errorText}`
        );
      }

      const audioBlob = await response.blob();
      const audioUrl = URL.createObjectURL(audioBlob);
      setAudioSrc(audioUrl);
    } catch (error) {
      console.error("❌", error);
      alert(`Error: ${error.message}`);
    } finally {
      setIsLoading(false);
    }
  };


  return (
    <div>
      <DetectionNavBar />
      <div className="text-to-speech-container">
        <CharactersList onSelectCharacter={(id) => setSelectedCharacter(id)} />
        <textarea
          
          maxLength={160}
          placeholder={t("enterYourText")}
          value={text}
          onChange={(e) => setText(e.target.value)}
          disabled={isLoading}
        />
        <div className="button-container">
          <CustomButton
            text={isLoading ? t("converting") : t("convert_tts")}
            handlRegister={handleConvert}
            disabled={isLoading}
          />
        </div>
        {audioSrc && <audio controls src={audioSrc} />}
        {isLoading && (
          <div className="loading-overlay">
            <div className="loading-content">
              <div className="loading-spinner"></div>
              <span>{t("converting")}</span>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
