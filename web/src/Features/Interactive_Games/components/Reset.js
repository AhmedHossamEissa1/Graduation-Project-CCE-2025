import React from 'react'
import CustomButton from '../../../core/utils/components/button';
import { useTranslation } from "react-i18next";
import "../styles/reset.css"

export default function Reset({ onReset, score }) {
  const { t } = useTranslation();
  return (
    <div className='reset-button'>
      <CustomButton
        text={t("reset")}
        handlRegister={onReset} // or whatever you want to do with onReset
      />

      <p className='questions-score' style={{ color: "F8F8F8" }}>
        {score === 5
          ? t("excellent")
          : score === 4
          ? t("great")
          : score === 3
          ? t("good")
          : t("bad")}{" "}
        {t("finalScore")}: {score}/5
      </p>
    </div>
  );
}

