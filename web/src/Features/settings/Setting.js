import React from "react";
import { useTranslation } from "react-i18next";
import CustomButton from "../../core/utils/components/button";
import NavBar from "../../components/nav_bar";

export default function Setting() {
  const { t, i18n } = useTranslation();

  const changeLanguage = (lang) => {
    i18n.changeLanguage(lang); // Dynamically switch the language
    console.log("Language changed to:", lang); // Debug log
  };

  return (
    <div>
      <NavBar></NavBar>
      <h1>{t("setting")}</h1>
      <CustomButton
        text="Switch To English"
        handlRegister={() => changeLanguage("en")}
      />
      <CustomButton
        text="التبديل إلى العربية"
        handlRegister={() => changeLanguage("ar")}
      />
    </div>
  );
}
