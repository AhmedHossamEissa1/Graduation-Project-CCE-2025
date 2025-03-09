import React, { useState, useRef, useEffect } from "react";
import { useTranslation } from "react-i18next";

function Recorder({ onComplete, onCancel }) {
  const { t } = useTranslation();
  const [recording, setRecording] = useState(false);
  const [audioURL, setAudioURL] = useState("");
  const [mediaReady, setMediaReady] = useState(false); // Add media ready state
  const mediaRecorderRef = useRef(null);
  const chunksRef = useRef([]);

  useEffect(() => {
    let stream;
    
    const initializeMedia = async () => {
      try {
        stream = await navigator.mediaDevices.getUserMedia({ audio: true });
        mediaRecorderRef.current = new MediaRecorder(stream);

        mediaRecorderRef.current.ondataavailable = (e) => {
          chunksRef.current.push(e.data);
        };

        mediaRecorderRef.current.onstop = () => {
          const blob = new Blob(chunksRef.current, {
            type: "audio/ogg; codecs=opus",
          });
          chunksRef.current = [];
          const audioBlobURL = URL.createObjectURL(blob);
          setAudioURL(audioBlobURL);
          onComplete(audioBlobURL);
        };

        setMediaReady(true); // Mark media as ready
      } catch (err) {
        console.error("Media error:", err);
        alert("Microphone access is required for recording");
      }
    };

    initializeMedia();

    // Cleanup function
    return () => {
      if (stream) {
        stream.getTracks().forEach(track => track.stop());
      }
    };
  }, [onComplete]);

  const startRecording = () => {
    if (mediaRecorderRef.current) {
      setRecording(true);
      chunksRef.current = [];
      mediaRecorderRef.current.start();
    }
  };

  const stopRecording = () => {
    if (mediaRecorderRef.current) {
      setRecording(false);
      mediaRecorderRef.current.stop();
    }
  };

  return (
    <div className="recorder">
      {!mediaReady && <p>Initializing microphone...</p>}
      {mediaReady && !recording && !audioURL && (
        <button
          style={{ marginLeft: "15px" }}
          className="custom-button"
          onClick={startRecording}
          disabled={!mediaReady}
        >
          {t("startRecord")}
        </button>
  
      )}
      {recording && (
        <button
          className="custom-button"
          onClick={stopRecording}
          style={{ marginLeft: "15px" }}
        >
          {t("stopRecord")}
        </button>
      )}
      {audioURL && (
        <div
          style={{
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            gap: "10px",
          }}
        >
          <audio controls src={audioURL} style={{ marginLeft: "20px" }} />
          <button
            className="custom-button"
            onClick={startRecording}
            style={{ marginTop: "15px" }}
          >
            {t("recordAgain")}
          </button>
        </div>
      )}
      <button
        className="custom-button"
        onClick={onCancel}
        style={{ marginLeft: "10px", marginTop: "10px" }}
      >
        {t("cancel")}
      </button>
    </div>
  );
}

export default Recorder;
