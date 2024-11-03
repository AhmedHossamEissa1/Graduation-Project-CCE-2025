import React, { useState } from "react";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import Mike from "../../assets/images/mike.svg";
import Record from "../../assets/images/record.svg";
import Upload from "../../assets/images/upload.svg";
import FileInput from "./components/FileUnput"; // Ensure you have this component
import Recorder from "./components/RecordModal"; // Import the Recorder component

export default function Speech() {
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
                  title={"From live audio recording"}
                  description={`"Record yourself directly from your browser. The AI voice you select will imitate your speaking style, including cadence, vocal range, speed, and intonation."`}
                  icon={Record}
                  onRecordClick={handleStartRecording} // Trigger the Recorder component
                />
              )}

              {/* Always show "From audio file" card, but control its state (uploading or not) */}
              {!isRecording && (
                <FileInput
                  title={"From audio file"}
                  description={`"Upload an audio file. The AI will mimic your speaking style." (Max file size: 50MB) (wav, mp3, flac & ogg supported).`}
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
