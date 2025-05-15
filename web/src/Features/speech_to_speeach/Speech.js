import React, { useState } from "react";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import Mike from "../../assets/images/mike.svg";
import Upload from "../../assets/images/upload.svg";
import FileInput from "./components/FileUnput";
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";
import CharactersList from "../../components/characters_speech_to_speech";
import { useLocation } from "react-router-dom";
import loadingSpinner from "../../assets/images/loading.svg"; // 🌀 Add a spinner image

export default function Speech() {
  const { t } = useTranslation();
  const [audioURL, setAudioURL] = useState("");
  const [convertedAudioURL, setConvertedAudioURL] = useState(null);
  const [selectedCharacterId, setSelectedCharacterId] = useState(null);
  const [isLoading, setIsLoading] = useState(false); // 👈 loading state

  const { state } = useLocation();
  const mode = state?.mode || "speech-to-speech";

  const handleConvert = async (e) => {
    e.preventDefault(); // ✅ Stop the page refresh

    
    if (!audioURL) {
      alert("Audio is missing. Please upload a file.");
      return;
    }
    
    if (!selectedCharacterId) {
      alert(t("selectCharacter"));
      return;
    }
    
    if (mode !== "speech-to-speech") {
      try {
        setIsLoading(true); // 👈 Show spinner
  
        const response = await fetch(audioURL);
        const blob = await response.blob();
  
        const formData = new FormData();
        formData.append("music", blob, "input_music.wav");
        formData.append("character_id", selectedCharacterId);
        formData.append("mode", mode);
  
        // const API_URL = "https://f206-35-199-190-41.ngrok-free.app/convert";
        const API_URL = "http://localhost:4000/speechToSpeech";
  
        const convertResponse = await fetch(API_URL, {
          method: "POST",
          body: formData,
          credentials: "include",
        });
  
        if (!convertResponse.ok) {
          const errorText = await convertResponse.text();
          console.error("API error:", errorText);
          throw new Error("Failed to convert audio: " + errorText);
        }
  
        const convertedBlob = await convertResponse.blob();
        const convertedUrl = URL.createObjectURL(convertedBlob);
  
        setConvertedAudioURL(convertedUrl); // 🎧 Set audio URL for playback
      } catch (error) {
        console.error("Conversion error:", error);
        alert("An error occurred during conversion.");
      } finally {
        setIsLoading(false); // ✅ Hide spinner no matter what
      }
    }

    else{
      try {
        setIsLoading(true); // 👈 Show spinner
  
        const response = await fetch(audioURL);
        const blob = await response.blob();
  
        const formData = new FormData();
        formData.append("source", blob, "source.wav");
        formData.append("character_id", selectedCharacterId);
        formData.append("mode", mode);
  
        // const API_URL = "https://f206-35-199-190-41.ngrok-free.app/convert";
        const API_URL = "http://localhost:4000/speechToSpeech";
  
        const convertResponse = await fetch(API_URL, {
          method: "POST",
          body: formData,
          credentials: "include",
        });
        
        if (convertResponse.status === 500) {
          alert(t("errorModel"));
          return;
        }

        if (!convertResponse.ok)
        {

            const errorText = await convertResponse.text();
            console.error("API error:", errorText);
            throw new Error("Failed to convert audio: " + errorText);
          
        }
  
        const convertedBlob = await convertResponse.blob();
        const convertedUrl = URL.createObjectURL(convertedBlob);
  
        setConvertedAudioURL(convertedUrl); // 🎧 Set audio URL for playback
      } catch (error)
      {
        if (error.message.includes("404") || error.message.includes("500")) {
          alert(t("errorModel"));
          console.log("Model error:");
        }
        else
        {
          console.error("Conversion error:", error);
          alert("An error occurred during conversion.");
          
        }
      } finally {
        setIsLoading(false); // ✅ Hide spinner no matter what
      }
    }
  };

  return (
    <div className="container">
      <DetectionNavBar />
      <div className="speech-body">
        <div className="background">
          <form className="form-speech-submited" onSubmit={handleConvert}>
            <div className="speech-from">
              <img src={Mike} alt="mike" />
              <CharactersList
                onSelectCharacter={(id) => setSelectedCharacterId(id)}
              />
            </div>

            {!audioURL && (
              <div className="cards">
                <FileInput
                  title={t("CardDetectionhTitle")}
                  description={t("CardDetectionDescription")}
                  icon={Upload}
                  onUploadStart={() => console.log("File upload started")}
                  onAudioLoaded={(url) => {
                    setAudioURL(url);
                    setConvertedAudioURL(null);
                  }}
                />
              </div>
            )}

            {audioURL && (
              <div className="audio-playback">
                <h4 style={{ textAlign: "center", color: "white" }}>
                  {/* {t("recordering.wav")} */}
                </h4>
                <audio controls src={audioURL} />
                <button 
                  className="custom-button"
                  onClick={() => {
                    setAudioURL("");
                    setConvertedAudioURL(null);
                  }}
                  type="button"
                >
                  {t("uploadAnother")}
                </button>
              </div>
            )}

            {convertedAudioURL ? (
              <div
                className="converted-audio"
                style={{ marginTop: "1rem", textAlign: "center" }}
              >
                <h4 style={{ color: "white" }}>
                  {t("convertedAudio") || "Converted Audio"}
                </h4>
                <audio controls src={convertedAudioURL} />
              </div>
            ) : (
              audioURL && (
                <div className="custom-buttons">
                  {isLoading ? (
                    <img
                      src={loadingSpinner}
                      alt="loading"
                      style={{ width: 50, height: 50 }}
                    />
                  ) : (
                    <CustomButton
                      text={t("convertAudio")}
                      handlRegister={handleConvert}
                    />
                  )}
                </div>
              )
            )}
          </form>
        </div>
      </div>
    </div>
  );
}
