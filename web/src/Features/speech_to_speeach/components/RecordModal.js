import React, { useState, useRef, useEffect } from "react";
import { useTranslation } from "react-i18next";

function Recorder()
{
  const { t } = useTranslation();
  const [stateIndex, setStateIndex] = useState(0);
  const [audioURL, setAudioURL] = useState("");
  const mediaRecorderRef = useRef(null);
  const chunksRef = useRef([]);

  const State = ["Initial", "Record", "Download"];

  useEffect(() => {
    if (navigator.mediaDevices && navigator.mediaDevices.getUserMedia) {
      navigator.mediaDevices
        .getUserMedia({
          audio: true,
        })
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
            setAudioURL(window.URL.createObjectURL(blob));
          };
        })
        .catch((error) => {
          console.log("Following error has occured : ", error);
          setStateIndex(""); // Set state to handle unsupported browsers
        });
    } else {
      setStateIndex(""); // Set state to handle unsupported browsers
    }
  }, []);

  const record = () => {
    setStateIndex(1);
    mediaRecorderRef.current.start();
  };

  const stopRecording = () => {
    setStateIndex(2);
    mediaRecorderRef.current.stop();
  };

  const downloadAudio = () => {
    const downloadLink = document.createElement("a");
    downloadLink.href = audioURL;
    downloadLink.setAttribute(t("Download"), t("Audio"));
    downloadLink.click();
  };

  const renderContent = () => {
    switch (State[stateIndex]) {
      case "Initial":
        return (
          <div>
            <button className="custom-button" onClick={record}>
              {t("startRecord")}
            </button>
          </div>
        );

      case "Record":
        return (
          <div>
            <p style={{ color: "#f8f8f8" }}>{t("recording")}</p>
            <button className="custom-button" onClick={stopRecording}>
              {t("stopRecord")}
            </button>
          </div>
        );

      case "Download":
        return (
          <div>
            <audio controls src={audioURL} />
            <button
              className="custom-button"
              onClick={record}
              style={{ marginLeft: "10px", marginTop: "10px" }}
            >
              {t("recordAgain")}
            </button>
            <button
              className="custom-button"
              onClick={downloadAudio}
              style={{ marginLeft: "10px", marginTop: "10px" }}
            >
              {t("downloadAudio")}
            </button>
          </div>
        );

      default:
        return <p>Your browser does not support mediaDevices</p>;
    }
  };

  return (
    <div>
      <h1 style={{ color: "#f8f8f8", fontSize: "24px" }}>Audio Recorder</h1>
      <div>{renderContent()}</div>
    </div>
  );
}

export default Recorder;
