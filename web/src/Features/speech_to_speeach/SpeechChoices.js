import React from 'react'
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import { useNavigate } from "react-router-dom";

export default function SpeechChoices()
{
  const { t } = useTranslation();
  const navigate = useNavigate();
  
    const goToSpeech = (mode) => {
      // pass the mode so Speech.jsx can read it
      navigate("/speech", { state: { mode } });
    };
  
  return (
    <div className="container">
      <DetectionNavBar />

      <div className="speech-body">
        <div className="background">
          <div className="custom-buttons">
            <CustomButton
              text={t("convert")}
              handlRegister={() => goToSpeech("speech-to-speech")}
            />{" "}
            {/* //! handel convert with Music here */}
            <CustomButton
              text={t("convert_music")}
              handlRegister={() => goToSpeech("speech-to-music")}
            />
          </div>
        </div>
      </div>
    </div>
  );
}
