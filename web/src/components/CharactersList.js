import React, { useState } from "react";
import "./styles/characters.css";
import { useTranslation } from "react-i18next";
import elsadat from "../assets/images/sadat.png"
import shalby from "../assets/images/medhat.png";
import ibrahim from "../assets/images/ibrahim.png";



export default function CharacterSelector()
{
  const { t } = useTranslation();

  const charactersData = [
    {
      id: 1,
      name: t("elSadat"),
      avatar: elsadat,
    },
    {
      id: 2,
      name: t("amrAdeeb"),
      avatar: elsadat,
    },
    {
      id: 3,
      name: t("medhatShalaby"),
      avatar: shalby,
    },
    {
      id: 4,
      name: t("ibrahim"),
      avatar: ibrahim,
    },
  ];

  // State management
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [selectedCharacter, setSelectedCharacter] = useState(charactersData[0]);

  // Character selection handler
  const handleCharacterSelect = (character) => {
    setSelectedCharacter(character);
    setIsModalOpen(false);
  };

  return (
    <div className="character-selector">
      <div className="selected-character" onClick={() => setIsModalOpen(true)}>
        <img src={selectedCharacter.avatar} alt="selected avatar" />
        <span>{selectedCharacter.name}</span>
        <svg
          className="dropdown-arrow"
          width="12"
          height="8"
          viewBox="0 0 12 8"
          fill="none"
        >
          <path
            d="M1 1.5L6 6.5L11 1.5"
            stroke="#666"
            strokeWidth="2"
            strokeLinecap="round"
          />
        </svg>
      </div>

      {isModalOpen && (
        <div className="modal-overlay">
          <div className="modal-content">
            <div className="modal-header">
              <h2 className="modal-title">Create Your Voice Character</h2>
              <button
                className="close-button"
                onClick={() => setIsModalOpen(false)}
              >
                ×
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
                      <div className="selected-badge">✓</div>
                    )}
                  </div>
                  <p>{char.name}</p>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
