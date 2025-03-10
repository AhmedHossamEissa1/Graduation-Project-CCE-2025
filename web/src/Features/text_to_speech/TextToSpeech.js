<<<<<<< Updated upstream
import React, { useState, useEffect } from "react";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import CustomButton from "../../core/utils/components/button";
import { useTranslation } from "react-i18next";
import "./styles/text_to_speech.css";
import CharactersList from "../../components/CharactersList_tts";
=======
import React, { useState, useEffect } from 'react';
import DetectionNavBar from '../detection/components/DetectionNavBar';
import CustomButton from '../../core/utils/components/button';
import { useTranslation } from "react-i18next";
import "./styles/text_to_speech.css";
import CharactersList from '../../components/CharactersList';
>>>>>>> Stashed changes

export default function TextToSpeech() {
  const { t } = useTranslation();
  const [text, setText] = useState("");
  const [audioSrc, setAudioSrc] = useState("");
<<<<<<< Updated upstream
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
=======
  const [selectedCharacter, setSelectedCharacter] = useState(2); // Default: Amr Adeeb

  const handleConvert = async () => {
    if (!text.trim()) {
      alert("Please enter text.");
      return;
    }

    console.log("✅ Sending request to backend...");
    console.log("🆔 Selected Character ID:", selectedCharacter); // Debugging ID

    try {
      const response = await fetch("http://127.0.0.1:5000/generate_audio", {
        method: "POST",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
>>>>>>> Stashed changes
        body: JSON.stringify({ text, character_id: selectedCharacter }),
      });

      if (!response.ok) {
<<<<<<< Updated upstream
        const errorText = await response.text();
        throw new Error(
          `${t("serverError")} (${response.status}): ${errorText}`
        );
      }

=======
        throw new Error(`Server error: ${response.statusText}`);
      }

      console.log("✅ Audio received!");

>>>>>>> Stashed changes
      const audioBlob = await response.blob();
      const audioUrl = URL.createObjectURL(audioBlob);
      setAudioSrc(audioUrl);
    } catch (error) {
<<<<<<< Updated upstream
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
=======
      console.error("❌ Error:", error);
      alert("Failed to generate audio. Check console for details.");
    }
  };

  // ✅ Automatically play audio when available
  useEffect(() => {
    if (audioSrc) {
      const audio = new Audio(audioSrc);
      audio.play();
>>>>>>> Stashed changes
    }
  }, [audioSrc]);

  return (
    <div>
      <DetectionNavBar />
      <div className="text-to-speech-container">
<<<<<<< Updated upstream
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
=======
        <CharactersList onSelectCharacter={(id) => {
          console.log("🔄 Character Selected:", id); // Log character change
          setSelectedCharacter(id);
        }} />
        <textarea
          placeholder={t("enterYourText")}
          value={text}
          onChange={(e) => setText(e.target.value)}
        />
        <CustomButton text={t("convert")} handleRegister={handleConvert} />
        {audioSrc && <audio controls src={audioSrc} />}
>>>>>>> Stashed changes
      </div>
    </div>
  );
}
