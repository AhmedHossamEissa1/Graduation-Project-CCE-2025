import React, { useState, useEffect } from 'react';
import DetectionNavBar from '../detection/components/DetectionNavBar';
import CustomButton from '../../core/utils/components/button';
import { useTranslation } from "react-i18next";
import "./styles/text_to_speech.css";
import CharactersList from '../../components/CharactersList';

export default function TextToSpeech() {
  const { t } = useTranslation();
  const [text, setText] = useState("");
  const [audioSrc, setAudioSrc] = useState("");
  const [selectedCharacter, setSelectedCharacter] = useState(2); // Default: Amr Adeeb

  const handleConvert = async () => {
    console.log("🆔 on the handle Function", selectedCharacter);
    if (!text.trim()) {
      alert("Please enter text.");
      // return;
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
        body: JSON.stringify({ text, character_id: selectedCharacter }),
      });

      if (!response.ok) {
        throw new Error(`Server error: ${response.statusText}`);
      }

      console.log("✅ Audio received!");

      const audioBlob = await response.blob();
      const audioUrl = URL.createObjectURL(audioBlob);
      setAudioSrc(audioUrl);
    } catch (error) {
      console.error("❌ Error:", error);
      alert("Failed to generate audio. Check console for details.");
    }
  };

  // ✅ Automatically play audio when available
  useEffect(() => {
    if (audioSrc) {
      const audio = new Audio(audioSrc);
      audio.play();
    }
  }, [audioSrc]);

  return (
    <div>
      <DetectionNavBar />
      <div className="text-to-speech-container">
        <CharactersList
          onSelectCharacter={(id) => {
            console.log("🔄 Character Selected:", id); // Log character change
            setSelectedCharacter(id);
          }}
        />
        <textarea
          placeholder={t("enterYourText")}
          value={text}
          onChange={(e) => setText(e.target.value)}
        />
        <CustomButton text={t("convert")} handlRegister={handleConvert} />
        {audioSrc && <audio controls src={audioSrc} />}
      </div>
    </div>
  );
}
