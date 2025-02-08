import React, { useRef, useState, useEffect } from "react";
import loadingIndicator from "../../assets/images/loading.svg";
import upload from "../../assets/images/upload.svg";
import Card from "./components/CardDetect";
import DetectionNavBar from "./components/DetectionNavBar";
import VoiceResults from "./components/VoiceResults";
import "./styles/body.css";
import "./styles/card.css";
import { useTranslation } from "react-i18next";
import { useNavigate } from "react-router-dom";

export default function Detection()
{
  const { t } = useTranslation();
  const [isLoading, setIsLoading] = useState(false);
  const [result, setResult] = useState(null); // To store the result from the model
  const [isAuthorized, setIsAuthorized] = useState(null); // Authorization state
  const fileInputRef = useRef(null);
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


if (isAuthorized === null){
  return <div>Loading......</div>
}


  const handleIconClick = () => {
    fileInputRef.current.click();
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (file) {
      console.log("Selected file:", file);

      // Set initial loading state
      setIsLoading(true);

      // // Clear previous result before uploading new file
      // setResult(null);

      const formData = new FormData();
      formData.append("audio", file);

      const uploadDateTime = new Date().toLocaleString(); 
      formData.append("uploadTime", uploadDateTime);

       // Send the file to backend for prediction
    fetch("http://localhost:4000/predict", {
      method: "POST",
      body: formData,
      credentials: "include",
    })
      .then((response) => {
        if (!response.ok) {
          throw new Error("Prediction request failed");
        }
        return response.json();
      })
      .then((data) => {
        console.log("Response from backend:", data);

        // Display success message
        setResult({
          prediction: data.prediction, // Fake or Real
          confidence: data.confidence_score, // Confidence score
          fileName: file.name,
          date: uploadDateTime,
        });
      })
      .catch((error) => {
        console.error("Error uploading audio:", error);
        setResult({ error: "Failed to upload audio" });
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
          title={t("CardDetectionhTitle")}
          description={t("CardDetectionDescription")}
          clickHandler={handleIconClick}
          display={"block"}
        />

        <VoiceResults result={result} />

        <input
          type="file"
          ref={fileInputRef}
          style={{ display: "none" }}
          accept=".wav"
          onChange={handleFileChange}
        />
      </div>
    </div>
  );
}
