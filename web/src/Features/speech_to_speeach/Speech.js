import React, { useState } from "react";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import Mike from "../../assets/images/mike.svg";
import Record from "../../assets/images/record.svg";
import Upload from "../../assets/images/upload.svg";
import FileInput from "./components/FileUnput"; // Ensure you have this component
import Recorder from "./components/RecordModal"; // Import the Recorder component
import { useTranslation } from "react-i18next";

export default function Speech()
{
  const { t } = useTranslation();
  const [isRecording, setIsRecording] = useState(false); // For controlling recording state
  const [isUploading, setIsUploading] = useState(false); // For handling audio file upload

  // Handle the start of recording
  const handleStartRecording = () => {
    setIsRecording(true); // Start recording when the "From live audio recording" icon is clicked
  };

  const handleFileUploadStart = () => {
    setIsUploading(true); // Set uploading state to true when audio file upload starts
  };

//   const handleFileUploadComplete = () => {
//     setIsUploading(false); // Reset the uploading state when upload completes
//   };

  return (
    <div className="container">
      <DetectionNavBar />
      <div className="speech-body">
        <div className="background">
          <form action="" className="form-speech-submited">
            <div className="speech-from">
              <img src={Mike} alt="mike" />
              <select name="" id="">
                <option value="will smith">Will Smith</option>
                <option value="Anwar El Sadat">Anwar El Sadat</option>
                <option value="Medhat Shalaby">Medhat Shalaby</option>
                <option value="Umm Kulthum">Umm Kulthum</option>
              </select>
            </div>

            <div className="cards">
              {/* Only show "From live audio recording" card if not recording or uploading */}
              {!isRecording && !isUploading && (
                <FileInput
                  title={t("CradRecordTitle")}
                  description={t("CardRecordDescription")}
                  icon={Record}
                  onRecordClick={handleStartRecording} // Trigger the Recorder component
                />
              )}

              {/* Always show "From audio file" card, but control its state (uploading or not) */}
              {!isRecording && (
                <FileInput
                  title={t("CardDetectionhTitle")}
                  description={t("CardDetectionDescription")}
                  icon={Upload}
                  onUploadStart={handleFileUploadStart} // Correctly pass the function to handle upload start
                  //   isUploading={isUploading} // Pass upload state
                />
              )}
            </div>

            {/* Show Recorder component when recording is active */}
            {isRecording && <Recorder />}
          </form>
        </div>
      </div>
    </div>
  );
}
