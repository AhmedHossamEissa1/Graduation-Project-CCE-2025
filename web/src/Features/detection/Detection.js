import React, { useRef, useState } from "react";
import loadingIndicator from "../../assets/images/loading.svg";
import upload from "../../assets/images/upload.svg";
import Card from "./components/CardDetect";
import DetectionNavBar from "./components/DetectionNavBar";
import VoiceResults from "./components/VoiceResults";
import "./styles/body.css";
import "./styles/card.css";

export default function Detection() {
  const [isLoading, setIsLoading] = useState(false);
  const [result, setResult] = useState(null); // To store the result from the model
  const fileInputRef = useRef(null);

  const handleIconClick = () => {
    fileInputRef.current.click();
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (file) {
      console.log("Selected file:", file);

      // Set initial loading state
      setIsLoading(true);

      // Clear previous result before uploading new file
      setResult(null);

      const formData = new FormData();
      formData.append("audio", file);

      // Send the file to backend for prediction
      fetch("http://localhost:5000/predict", {
        method: "POST",
        body: formData,
      })
        .then((response) => {
          if (!response.ok) {
            throw new Error("Prediction request failed");
          }
          return response.json();
        })
        .then((data) => {
          // Set the prediction result
          setResult({
            prediction: data.prediction, // Fake or Real
            confidence: data.confidence_score, // Confidence score
          });
        })
        .catch((error) => {
          console.error("Error fetching prediction:", error);
          setResult({ error: "Failed to fetch prediction" });
        })
        .finally(() => {
          setIsLoading(false);
        });
    }
  };

  return (
    <div className="container">
      <DetectionNavBar />
      <div className="detection-body">
        <Card
          isloading={isLoading}
          icon={isLoading ? loadingIndicator : upload}
          title="From audio file"
          description="Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style."
          clickHandler={handleIconClick}
          display={"block"}
        />

        <VoiceResults result={result} />

        <input
          type="file"
          ref={fileInputRef}
          style={{ display: "none" }}
          accept=".mp3,.wav,.flac,.ogg"
          onChange={handleFileChange}
        />
      </div>
    </div>
  );
}
