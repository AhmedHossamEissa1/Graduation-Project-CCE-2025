import React from "react";
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";

export default function ChoiceSelector({ onSelect }) {
  const { t } = useTranslation();

  return (
    <div className="choice-selector">
      <CustomButton
        text={t("convert")}
        handlRegister={() => onSelect("speech")}
      />
      <CustomButton
        text={t("convert_music")}
        handlRegister={() => onSelect("music")}
      />
    </div>
  );
}
