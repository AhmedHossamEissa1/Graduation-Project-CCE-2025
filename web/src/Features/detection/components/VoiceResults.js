import React from "react";
import "../styles/voice_results.css";
import trash from "../../../assets/images/trash.svg";
import play from "../../../assets/images/play_detection.svg";
import { useTranslation } from "react-i18next";

export default function VoiceResults({ result })
{
  const { t } = useTranslation();
  const handleClearResults = () => {
    // Logic to clear results
    console.log("Clear all results");
  };

  if (!result) {
    return <div className="no-results">{t("NoResults")}</div>;
  }

  return (
    <div className="results-total">
      <div className="outer">
        <h4>{t("Results")}</h4>
        <h4 onClick={handleClearResults} className="clear-all">Clear All</h4>
      </div>
      <div className="inner">
        <div className="first">
          <img src={play} alt="play" />
          <div className="voice-data">
            <p>{result.fileName || t('Audio File')}</p>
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
                {`Confidence: ${result.confidence ? (result.confidence * 100).toFixed(2) : "0.00"}%`}
              </div>
            </>
          )}
          <img src={trash} alt="trash" onClick={handleClearResults} />
        </div>
      </div>
    </div>
  );
}
