import React, { useState } from "react";
import "./styles/characters.css";
import { useTranslation } from "react-i18next";

import treka from "../assets/images/abo_treka.png";
import sery from "../assets/images/sery.png";
import ramadan from "../assets/images/ramadan.png";
import mona from "../assets/images/mona.png";
import lamis from "../assets/images/lamis.png";
import elgayar from "../assets/images/elgayar.png";
import elda7i7 from "../assets/images/elda7i7.png";
import aboziad from "../assets/images/abozaid.jpeg";
import amrAdeeb from "../assets/images/amr_adeeb.png";
import osta from "../assets/images/3bdo.png";
import aboHafeeza from "../assets/images/abo7afiza.png";


// amr_adeeb.png;


// abo_treka;
    // "1": "/content/abohafiza.wav",
    // "2": "/content/abozid.wav",
    // "3": "/content/amradib.wav",
    // "4": "/content/da7i7.wav",
    // "5": "/content/gayar.wav",
    // "6": "/content/lamis.wav",
    // "7": "/content/mona.wav",
    // "8": "/content/osta.wav",
    // "9": "/content/ramadan.wav",
    // "10": "/content/serry.wav",
    // "11": "/content/trika.wav"
export default function CharacterSelector({ onSelectCharacter }) {
  const { t } = useTranslation();

  const charactersData = [
    { id: 1, name: t("aboHafeeza"), avatar: aboHafeeza },
    { id: 2, name: t("aboZaid"), avatar: aboziad },
    { id: 3, name: t("amrAdeeb"), avatar: amrAdeeb },
    { id: 4, name: t("elda7i7"), avatar: elda7i7 },
    { id: 5, name: t("elGayar"), avatar: elgayar },
    { id: 6, name: t("lamis"), avatar: lamis },
    { id: 7, name: t("mona"), avatar: mona },
    { id: 8, name: t("osta"), avatar: osta },
    { id: 9, name: t("ramadan"), avatar: ramadan },
    { id: 10, name: t("sery"), avatar: sery },
    { id: 11, name: t("aboTreka"), avatar: treka },
  ];

  const [isModalOpen, setIsModalOpen] = useState(false);
  const [selectedCharacter, setSelectedCharacter] = useState(charactersData[1]); // Default: Amr Adeeb

  const handleCharacterSelect = (character) => {
    setSelectedCharacter(character);
    setIsModalOpen(false);
    onSelectCharacter(character.id); // Pass the selected character ID to parent
  };

  return (
    <div className="character-selector">
      <div className="selected-character" onClick={() => setIsModalOpen(true)}>
        <img src={selectedCharacter.avatar} alt="selected avatar" />
        <span>{selectedCharacter.name}</span>
        <span className="dropdown-arrow">▾</span>
      </div>

      {isModalOpen && (
        <div className="modal-overlay">
          <div className="modal-content">
            <div className="modal-header">
              {/* <h5 className="modal-title">{t("select_character")}</h5> */}
              <button
                className="close-button"
                onClick={() => setIsModalOpen(false)}
              >
                <svg
                  width="24"
                  height="24"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  strokeWidth="2"
                >
                  <path d="M18 6L6 18M6 6l12 12" />
                </svg>
              </button>
            </div>

            <div className="characters-grid">
              {charactersData.map((char) => (
                <div
                  key={char.id}
                  className={`character-card ${
                    selectedCharacter.id === char.id ? "selected" : ""
                  }`}
                  onClick={() => handleCharacterSelect(char)}
                >
                  <div className="avatar-container">
                    <img src={char.avatar} alt={char.name} />
                    {selectedCharacter.id === char.id && (
                      <div className="selected-badge">
                        <svg
                          width="16"
                          height="16"
                          viewBox="0 0 24 24"
                          fill="white"
                        >
                          <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
                        </svg>
                      </div>
                    )}
                  </div>
                  <p className="character-name">{char.name}</p>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}