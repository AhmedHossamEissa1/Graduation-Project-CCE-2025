import React from "react";
import Card from "./Card";
import "../styles/card_list.css";
import lampIcon from "../../../assets/images/lamp.svg";
import speechIcon from "../../../assets/images/speech.svg";
import musicIcon from "../../../assets/images/music.svg";
import { useNavigate } from "react-router-dom";

const featuresList = [
  {
    icon: lampIcon,
    title: "Detect Audio",
    description:
      "Analyze whether the audio is real or AI-generated in seconds. Perfect for ensuring authenticity in media or just for fun.",
    route: "/detect-audio",
  },
  {
    icon: speechIcon,
    title: "Speech to Speech",
    description:
      "AI technology allows for highly realistic voice conversions, opening up new possibilities in entertainment, content creation, and beyond.",
    route: "/speech-to-speech",
  },
  {
    icon: musicIcon,
    title: "Interactive Games",
    description:
      "Challenge yourself with our fun game mode to guess if the audio is human or AI-made, and improve your skills while having fun.",
    route: "/interactive-games",
  },
];


export default function CardList()

{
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
