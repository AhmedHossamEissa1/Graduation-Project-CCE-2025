import React, { useState, useRef, useEffect } from "react";
import { useTranslation } from "react-i18next";

function Recorder({ onComplete, onCancel }) {
  const { t } = useTranslation();
  const [recording, setRecording] = useState(false);
  const [audioURL, setAudioURL] = useState("");
  const mediaRecorderRef = useRef(null);
  const chunksRef = useRef([]);

  useEffect(() => {
    navigator.mediaDevices
      .getUserMedia({ audio: true })
      .then((stream) => {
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
          onComplete(audioBlobURL); // Notify parent
        };
      })
      .catch((err) => {
        console.error("Media error:", err);
      });
  }, [onComplete]);

  const startRecording = () => {
    setRecording(true);
    mediaRecorderRef.current.start();
  };

  const stopRecording = () => {
    setRecording(false);
    mediaRecorderRef.current.stop();
  };

  return (
    <div>
      {!recording && !audioURL && (
        <button className="custom-button" onClick={startRecording}>
          {t("startRecord")}
        </button>
      )}
      {recording && (
        <button className="custom-button" onClick={stopRecording}>
          {t("stopRecord")}
        </button>
      )}
      {audioURL && (
        <div>
          <audio controls src={audioURL} />
          <button className="custom-button" onClick={startRecording}>
            {t("recordAgain")}
          </button>
        </div>
      )}
      <button className="custom-button" onClick={onCancel} style={{ marginLeft: "10px", marginTop: "10px" }}>
        {t("cancel")}
      </button>
    </div>
  );
}

export default Recorder;
