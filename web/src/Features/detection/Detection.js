import { useEffect, useRef, useState } from "react";
import { useTranslation } from "react-i18next";
import { useNavigate } from "react-router-dom";
import loadingIndicator from "../../assets/images/loading.svg";
import upload from "../../assets/images/upload.svg";
import { BackendEndPoints } from "../../core/backend_end_points/backend_end_points";
import Card from "./components/CardDetect";
import DetectionNavBar from "./components/DetectionNavBar";
import VoiceResults from "./components/VoiceResults";
import "./styles/body.css";
import "./styles/card.css";

export default function Detection() {
  const { t } = useTranslation();
  const [isLoading, setIsLoading] = useState(false);
  const [results, setResults] = useState([]);
  const [isAuthorized, setIsAuthorized] = useState(null);
  const [selectedFile, setSelectedFile] = useState(null);
  const [detectedAudioFile, setDetectedAudioFile] = useState(null);
  // const [showAudio, setShowAudio] = useState(false);
  const fileInputRef = useRef(null);
  const navigate = useNavigate();

  useEffect(() => {
    const checkAuth = async () => {
      try {
        const response = await fetch("http://localhost:4000/checkAuth", {
          method: "GET",
          credentials: "include",
        });

        if (!response.ok) {
          throw new Error("Unauthorized");
        }

        const data = await response.json();
        console.log(data);
        setIsAuthorized(true);
      } catch (error) {
        setIsAuthorized(false);
        navigate("/sign-in");
      }
    };

    //!write function to get detected voices
    checkAuth();
  }, [navigate]);

  // Fetch stored voices when authorized
  useEffect(() => {
    const fetchStoredVoices = async () => {
      try {
        const response = await fetch(
          BackendEndPoints.base_url + BackendEndPoints.getUser_Data,
          {
            method: "GET",
            credentials: "include",
          }
        );
        if (!response.ok) throw new Error("Failed to fetch stored voices");
        const data = await response.json();
        const normalized = data.map((row, index) => ({
          id: row.id || Date.now() + index, // Ensure each result has a unique ID
          fileName: row.file_name,
          prediction: row.detection_value,
          confidence: row.confidence_score,
          date: new Date(row.date).toLocaleString(),
        }));

        // Sort by date descending
        normalized.sort((a, b) => new Date(b.date) - new Date(a.date));
        setResults(normalized);
      } catch (error) {
        console.error(error);
      }
    };

    if (isAuthorized) {
      fetchStoredVoices();
    }
  }, [isAuthorized]);

  const handleFileSelect = () => {
    fileInputRef.current.click();
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (file) {
      setSelectedFile(file);
      // Clear previous results when new file is selected
      // setResults([]);
    }
  };

  const handleDetectionClick = () => {
    if (!selectedFile) return;

    setIsLoading(true);
    const formData = new FormData();
    formData.append("audio", selectedFile);
    const uploadDateTime = new Date().toLocaleString();
    formData.append("uploadTime", uploadDateTime);

    fetch(BackendEndPoints.base_url + BackendEndPoints.prediction, {
      method: "POST",
      body: formData,
      credentials: "include",
    })
      .then((response) => {
        if (!response.ok) throw new Error("Prediction failed");
        return response.json();
      })
      .then((data) => {
        const newResult = {
          id: Date.now(),
          prediction: data.prediction,
          confidence: data.confidence_score,
          fileName: selectedFile.name,
          date: uploadDateTime,
          // audioUrl: URL.createObjectURL(selectedFile), // Add audio URL for playback
        };
        setResults((prev) => {
          const updated = [...prev, newResult];
          return updated.sort((a, b) => new Date(b.date) - new Date(a.date));
        });
        setDetectedAudioFile(selectedFile); // Set the file for audio playback
      })
      .catch((error) => {
        setResults((prev) => [
          ...prev,
          {
            id: Date.now(),
            error: t("detectionError"),
          },
        ]);
        setDetectedAudioFile(null);
      })
      .finally(() => {
        setIsLoading(false);
        setSelectedFile(null);
      });
  };

  const handleClearResults = (id) => {
    if (id) {
      setResults((prev) => prev.filter((result) => result.id !== id));
    } else {
      setResults([]);
    }
  };

  if (isAuthorized === null) return <div>Loading...</div>;

  return (
    <div className="container">
      <DetectionNavBar />
      <div className="detection-body">
        <Card
          isloading={isLoading}
          icon={isLoading ? loadingIndicator : upload}
          title={selectedFile ? t("detectNowTitle") : t("CardDetectionhTitle")}
          description={
            selectedFile
              ? t("detectNowDescription")
              : t("CardDetectionDescription")
          }
          clickHandler={handleFileSelect}
          detectionClick={
            selectedFile ? handleDetectionClick : handleFileSelect
          }
          display={"block"}
        />

        
        <VoiceResults results={results} onClearResults={handleClearResults} />
        
        <input
        type="file"
          ref={fileInputRef}
          style={{ display: "none" }}
          accept=".wav"
          onChange={handleFileChange}
          />
          </div>
          {/* Show audio player after detection */}
          {detectedAudioFile && (
            <div style={{ textAlign: "center", margin: "1em 0" }}>
              <audio controls src={URL.createObjectURL(detectedAudioFile)} />
            </div>
          )}
    </div>
  );
}
