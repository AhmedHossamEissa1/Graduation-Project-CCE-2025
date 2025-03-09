import React from "react";
import Card from "./Card";
import "../styles/card_list.css";
import lampIcon from "../../../assets/images/lamp.svg";
import speechIcon from "../../../assets/images/speech.svg";
import textToSpeechIcon from "../../../assets/images/text_to_speech.png";
import musicIcon from "../../../assets/images/music.svg";
import { useNavigate } from "react-router-dom";
import { useTranslation } from "react-i18next";





export default function CardList()

{
  const { t } = useTranslation();
  const featuresList = [
    {
      icon: lampIcon,
      title: t("detectionCardTitle"),
      description: t("detectionCardDescription"),
      route: "/detect-audio",
    },
    {
      icon: speechIcon,
      title: t("speechCardTitle"),
      description: t("speechCardDescription"),
      route: "/speech-to-speech",
    },
    {
      icon: textToSpeechIcon,
      title: t("textToSpeechCardTitle"),
      description: t("textToSpeechCardDescription"),
      route: "/text-to-speech",
    },
    {
      icon: musicIcon,
      title: t("gamesCardTitle"),
      description: t("gamesCardDescription"),
      route: "/interactive-games",
    },
  ];

  const navigate = useNavigate();
  const handleCardClick = (route) => {
    navigate(route);
  };
  return (
    <div className="card-list">
      {featuresList.map((feature, index) => (
        <Card
          key={index}
          title={feature.title}
          description={feature.description}
          icon={feature.icon}
          onClick={() => handleCardClick(feature.route)}
        />
      ))}
    </div>
  );
}
