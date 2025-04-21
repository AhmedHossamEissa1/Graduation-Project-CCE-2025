import React, { useState, useEffect } from 'react'
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";
import "./styles/speech.css";
import DetectionNavBar from "../detection/components/DetectionNavBar";
import { useNavigate } from "react-router-dom";
import loadingSpinner from "../../assets/images/loading.svg";

export default function SpeechChoices()
{
  const { t } = useTranslation();
  const navigate = useNavigate();
  const [isAuthorized, setIsAuthorized] = useState(null);

  // 🛡️ Auth check on mount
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
        console.log("Auth check data:", data);
        setIsAuthorized(true);
      } catch (error) {
        setIsAuthorized(false);
        navigate("/sign-in", { replace: true });
      }
    };

    checkAuth();
  }, [navigate]);

  // Show spinner while checking auth
  if (isAuthorized === null) {
    return (
      <div className="auth-spinner">
        <img src={loadingSpinner} alt="Loading..." style={{ width: 50, height: 50 }} />
      </div>
    );
  }

  // If unauthorized, redirect will have happened
  if (!isAuthorized) {
    return null;
  }
  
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
