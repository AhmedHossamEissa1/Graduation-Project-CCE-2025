import React, { useRef, useState } from "react";
import loadingIndicator from "../../../assets/images/loading.svg";
import Card from "../../detection/components/CardDetect";
import { t } from "i18next";

export default function FileInput({
  title,
  description,
  icon,
  onRecordClick,
  onUploadStart,
}) {
  const [isLoading, setIsLoading] = useState(false);
  const fileInputRef = useRef(null);

  const handleIconClick = () => {
    if (onRecordClick) {
      onRecordClick();
    } else if (fileInputRef.current) {
      fileInputRef.current.click();
    }
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (file) {
      console.log("Selected file:", file);

      setIsLoading(true);
      onUploadStart?.();

      setTimeout(() => {
        setIsLoading(false);
        alert(t("complete"));
      }, 2000);
    }
  };

  return (
    <div>
      <Card
        isloading={isLoading}
        icon={isLoading ? loadingIndicator : icon}
        title={title}
        description={description}
        clickHandler={handleIconClick}
      />
      <input
        type="file"
        ref={fileInputRef}
        style={{ display: "none" }}
        accept=".wav"
        onChange={handleFileChange}
      />
    </div>
  );
}
