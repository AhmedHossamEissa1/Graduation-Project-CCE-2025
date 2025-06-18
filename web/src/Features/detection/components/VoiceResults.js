import { useRef } from "react";
import { useTranslation } from "react-i18next";
import play from "../../../assets/images/play_detection.svg";
import trash from "../../../assets/images/trash.svg";
import "../styles/voice_results.css";

export default function VoiceResults({ results, onClearResults }) {
  const { t } = useTranslation();
  const audioRefs = useRef([]);

  const handlePlay = (idx) => {
    // Pause all other audios
    audioRefs.current.forEach((audio, i) => {
      if (audio && i !== idx) {
        audio.pause();
        audio.currentTime = 0;
      }
    });
    // Play the selected audio
    const audio = audioRefs.current[idx];
    if (audio) {
      if (audio.paused) {
        audio.currentTime = 0;
        audio.play();
      } else {
        audio.pause();
      }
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

          {/* Audio player at the bottom of the card with 15px margin */}
          {result.audioUrl && (
            <div style={{ margin: "15px", textAlign: "center" }}>
              <audio
                ref={(el) => (audioRefs.current[idx] = el)}
                src={result.audioUrl}
                controls
                style={{ width: "100%", maxWidth: "400px" }}
                preload="auto"
              />
            </div>
          )}
        </div>
      ))}
    </div>
  );
}
