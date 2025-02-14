import React from 'react'
import DetectionNavBar from '../detection/components/DetectionNavBar'
import CustomButton from '../../core/utils/components/button'
import { useTranslation } from "react-i18next";
import { t } from 'i18next';
import "./styles/text_to_speech.css"
import CharactersList from '../../components/CharactersList';

export default function TextToSpeech() {
  return (
    <div>
      <DetectionNavBar />

          <div className="text-to-speech-container">
              <CharactersList />
        <textarea type="text" placeholder={t("enterYourText")} />
        <CustomButton text={t("convert")} />
        <audio controls src=""></audio>
      </div>
    </div>
  );
}
