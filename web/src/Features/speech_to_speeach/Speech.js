import React, { useState } from "react";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import Mike from "../../assets/images/mike.svg";
import Record from "../../assets/images/record.svg";
import Upload from "../../assets/images/upload.svg";
import FileInput from "./components/FileUnput";
import Recorder from "./components/RecordModal";
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";
import CharactersList from "../../components/characters_speech_to_speech";
import { useLocation } from "react-router-dom";

export default function Speech()
{
  // BackendEndPoints.base_url //? use that for the base url
  const { t } = useTranslation();
  const [isRecording, setIsRecording] = useState(false);
  const [audioURL, setAudioURL] = useState("");
  const [selectedCharacterId, setSelectedCharacterId] = useState(null);


  const handleStartRecording = () =>
  {
    setIsRecording(true);
    setAudioURL("");

    const { state } = useLocation();
    const mode = state?.mode || "speech-to-speech";

    const handleConvert = async (e) =>
    {
      e.preventDefault(); // ✅ Stop the page refresh

      if (mode !== "speech-to-speech")
      {
        alert("Conversion only available in speech-to-speech mode.");
        return;
      }

      if (!audioURL)
      {
        alert("Audio is missing. Please upload a file.");
        return;
      }

      if (!selectedCharacterId)
      {
        alert("Please select a character.");
        return;
      }

      try
      {
        setIsLoading(true); // 👈 Show spinner

        const response = await fetch(audioURL);
        const blob = await response.blob();

        const formData = new FormData();
        formData.append("source", blob, "source.wav");
        formData.append("character_id", selectedCharacterId);

        // const API_URL = "https://f206-35-199-190-41.ngrok-free.app/convert";
        const API_URL = "http://localhost:4000/speechToSpeech";

        const convertResponse = await fetch(API_URL, {
          method: "POST",
          body: formData,
          credentials: "include",
        });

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
        console.error("Conversion error:", error);
        alert("An error occurred during conversion.");
      } finally
      {
        setIsLoading(false); // ✅ Hide spinner no matter what
      }
d0348d2e7da3c3116ea1d278f525c748218956bc
    };

    const handleRecordingComplete = (url) =>
    {
      setIsRecording(false); // Do not reset the UI yet
      setAudioURL(url); // Store the recording URL for playback
    };
    const { state } = useLocation();
    const mode = state?.mode || "speech-to-speech"; //! mode if music or not to handle API 
    //! modes speech-to-speech or speech-to-music

    return (
      <div className="container">
        <DetectionNavBar />
        <div className="speech-body">
          <div className="background">
            <form className="form-speech-submited">
              <div className="speech-from">
                <img src={Mike} alt="mike" />
                <CharactersList
                  onSelectCharacter={(id) => setSelectedCharacterId(id)} // Update this line
                />
              </div>

              {!isRecording && !audioURL && (
                <div className="cards">
                  <FileInput
                    title={t("CardRecordTitle")}
                    description={t("CardRecordDescription")}
                    icon={Record}
                    onRecordClick={handleStartRecording}
                  />
                  <FileInput
                    title={t("CardDetectionhTitle")}
                    description={t("CardDetectionDescription")}
                    icon={Upload}
                    onUploadStart={() => console.log("File upload started")}
                  />
                </div>
              )}

              {isRecording && (
                <Recorder
                  onComplete={handleRecordingComplete}
                  onCancel={() => setIsRecording(false)} // Allow canceling the recording
                />
              )}

              {audioURL && (
                <div className="audio-playback">
                  <h4 style={{ textAlign: "center", color: "white" }}>
                    {t("recordering.wav")}
                  </h4>
                  <audio controls src={audioURL} />
                  <button
                    className="custom-button"
                    onClick={() => setAudioURL("")}
                  >
                    {t("recordAgain")}
                  </button>
                </div>
              )}
              {/* //! handel converts here */}
              <div className="custom-buttons">

               
                <CustomButton text={t("convert")} handlRegister={() =>
                {
                  //! handle the convert here, call the function that uses api
                  //? handle according to the mode 

                }} />

              


              </div>
            </form>
          </div>
        </div>
      </div>
    );
  }
}
