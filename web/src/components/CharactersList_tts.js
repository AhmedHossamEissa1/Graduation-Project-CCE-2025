import React, { useState } from "react";
import "./styles/characters.css";
import { useTranslation } from "react-i18next";
import elsadat from "../assets/images/sadat.png";
import shalby from "../assets/images/medhat.png";
import ibrahim from "../assets/images/ibrahim.png";

export default function CharacterSelector({ onSelectCharacter }) {
  const { t } = useTranslation();

  const charactersData = [
    { id: 1, name: t("elSadat"), avatar: elsadat },
    { id: 2, name: t("amrAdeeb"), avatar: elsadat },
    { id: 3, name: t("medhatShalaby"), avatar: shalby },
    { id: 4, name: t("ibrahim"), avatar: ibrahim },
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
<<<<<<< Updated upstream:web/src/components/CharactersList_tts.js
        <span className="dropdown-arrow">▾</span>
=======
>>>>>>> Stashed changes:web/src/components/CharactersList.js
      </div>

      {isModalOpen && (
        <div className="modal-overlay">
          <div className="modal-content">
<<<<<<< Updated upstream:web/src/components/CharactersList_tts.js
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
=======
            <h2 className="modal-title">Select a Character</h2>
            <button className="close-button" onClick={() => setIsModalOpen(false)}>×</button>
>>>>>>> Stashed changes:web/src/components/CharactersList.js

            <div className="characters-grid">
              {charactersData.map((char) => (
                <div
                  key={char.id}
                  className={`character-card ${selectedCharacter.id === char.id ? "selected" : ""}`}
                  onClick={() => handleCharacterSelect(char)}
                >
<<<<<<< Updated upstream:web/src/components/CharactersList_tts.js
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
=======
                  <img src={char.avatar} alt={char.name} />
                  <p>{char.name}</p>
>>>>>>> Stashed changes:web/src/components/CharactersList.js
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}