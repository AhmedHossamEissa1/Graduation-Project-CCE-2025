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
      </div>

      {isModalOpen && (
        <div className="modal-overlay">
          <div className="modal-content">
            <h2 className="modal-title">Select a Character</h2>
            <button className="close-button" onClick={() => setIsModalOpen(false)}>×</button>

            <div className="characters-grid">
              {charactersData.map((char) => (
                <div
                  key={char.id}
                  className={`character-card ${selectedCharacter.id === char.id ? "selected" : ""}`}
                  onClick={() => handleCharacterSelect(char)}
                >
                  <img src={char.avatar} alt={char.name} />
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
