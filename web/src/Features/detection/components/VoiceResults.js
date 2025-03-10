import React from "react";
import "../styles/voice_results.css";
import trash from "../../../assets/images/trash.svg";
import play from "../../../assets/images/play_detection.svg";
import { useTranslation } from "react-i18next";

export default function VoiceResults({ results, onClearResults }) {
  const { t } = useTranslation();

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
      {results.map((result) => (
        <div className="inner" key={result.id}>
          <div className="first">
            <img src={play} alt="play" />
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
        </div>
      ))}
    </div>
  );
}