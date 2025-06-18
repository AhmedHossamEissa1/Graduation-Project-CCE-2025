import React, { useRef } from "react";
import "../styles/voice_results.css";
import trash from "../../../assets/images/trash.svg";
import play from "../../../assets/images/play_detection.svg";
import { useTranslation } from "react-i18next";

export default function VoiceResults({ results, onClearResults }) {
  const { t } = useTranslation();
  const audioRefs = useRef([]);

  const handlePlay = (idx) => {
    // Pause all other audios
    audioRefs.current.forEach((audio, i) => {
      if (audio && i !== idx) audio.pause();
    });
    // Play the selected audio
    const audio = audioRefs.current[idx];
    if (audio) {
      audio.currentTime = 0;
      audio.play();
    }
  };

  if (!results || results.length === 0) {
    return <div className="no-results">{t("NoResults")}</div>;
  }

  return (
    <div className="results-total">
      <div className="outer">
        <h4>{t("results")}</h4>
        <h4 onClick={() => onClearResults()} className="clear-all">
          {t("clear_all")}
        </h4>
      </div>
      {results.map((result, idx) => (
        <div className="inner" key={result.id}>
          <div className="first">
            <img
              src={play}
              alt="play"
              style={{ cursor: "pointer" }}
              onClick={() => handlePlay(idx)}
              title="Play/Pause Audio"
            />
            <div className="voice-data">
              <p>{result.fileName || t("Audio File")}</p>
              <p>{result.date || new Date().toLocaleString()}</p>
              {result.audioUrl && (
                <audio
                  ref={(el) => (audioRefs.current[idx] = el)}
                  src={result.audioUrl}
                  style={{ display: "none" }}
                  preload="auto"
                />
              )}
            </div>
          </div>

          <div className="last">
            {result.error ? (
              <p>{result.error}</p>
            ) : (
              <>
                <div className={`result-${result.prediction.toLowerCase()}`}>
                  {result.prediction || "Unknown"}
                </div>
                <div className="confidence">
                  {`Confidence: ${
                    result.confidence
                      ? (result.confidence * 100).toFixed(2)
                      : "0.00"
                  }%`}
                </div>
              </>
            )}
            <img
              style={{ cursor: "pointer" }}
              src={trash}
              alt="trash"
              onClick={() => onClearResults(result.id)}
            />
          </div>

          
        </div>
      ))}
    </div>
  );
}
