import React, { useState, useEffect } from "react";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import CustomButton from "../../core/utils/components/button";
import { useTranslation } from "react-i18next";
import "./styles/text_to_speech.css";
import CharactersList from "../../components/CharactersList_tts";

export default function TextToSpeech() {
  const { t } = useTranslation();
  const [text, setText] = useState("");
  const [audioSrc, setAudioSrc] = useState("");
  const [selectedCharacter, setSelectedCharacter] = useState(2);
  const [isLoading, setIsLoading] = useState(false);

  const handleConvert = async () => {
    if (!text.trim()) {
      alert(t("pleaseEnterText"));
      return;
    }

    setIsLoading(true);
    try {
      const response = await fetch("http://127.0.0.1:5000/generate_audio", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ text, character_id: selectedCharacter }),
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

  useEffect(() => {
    if (audioSrc) {
      const audio = new Audio(audioSrc);
      audio.play().catch((error) => {
        console.error("Audio playback failed:", error);
      });
    }
  }, [audioSrc]);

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
            text={isLoading ? t("converting") : t("convert")}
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
