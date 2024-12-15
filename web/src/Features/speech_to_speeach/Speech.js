import React, { useState } from "react";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import Mike from "../../assets/images/mike.svg";
import Record from "../../assets/images/record.svg";
import Upload from "../../assets/images/upload.svg";
import FileInput from "./components/FileUnput";
import Recorder from "./components/RecordModal";
import { useTranslation } from "react-i18next";

export default function Speech() {
  const { t } = useTranslation();
  const [isRecording, setIsRecording] = useState(false);
  const [audioURL, setAudioURL] = useState("");

  const handleStartRecording = () => {
    setIsRecording(true);
    setAudioURL("");
  };

  const handleRecordingComplete = (url) => {
    setIsRecording(false); // Do not reset the UI yet
    setAudioURL(url); // Store the recording URL for playback
  };

  return (
    <div className="container">
      <DetectionNavBar />
      <div className="speech-body">
        <div className="background">
          <form className="form-speech-submited">
            <div className="speech-from">
              <img src={Mike} alt="mike" />
              <select name="speaker" id="speaker">
                <option value="will smith">Will Smith</option>
                <option value="Anwar El Sadat">Anwar El Sadat</option>
                <option value="Medhat Shalaby">Medhat Shalaby</option>
                <option value="Umm Kulthum">Umm Kulthum</option>
              </select>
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
                <h2>{t("playbackTitle")}</h2>
                <audio controls src={audioURL} />
                <button
                  className="custom-button"
                  onClick={() => setAudioURL("")}
                >
                  {t("recordAgain")}
                </button>
              </div>
            )}
          </form>
        </div>
      </div>
    </div>
  );
}
