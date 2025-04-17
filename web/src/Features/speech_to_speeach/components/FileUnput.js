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
  onAudioLoaded, // ✅ Added to pass file back to Speech.js
}) {
  const [isLoading, setIsLoading] = useState(false);
  const [uploadStatus, setUploadStatus] = useState("");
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

      const maxSize = 50 * 1024 * 1024; // 50MB
      if (file.size > maxSize) {
        setUploadStatus(t("fileSizeError") || "File size exceeds 50MB limit");
        if (fileInputRef.current) {
          fileInputRef.current.value = "";
        }
        return;
      }

      setIsLoading(true);
      setUploadStatus("");
      onUploadStart?.();

      const fileUrl = URL.createObjectURL(file); // ✅ Get local blob URL

      if (onAudioLoaded) {
        onAudioLoaded(fileUrl); // ✅ Send to Speech.js
      }

      setTimeout(() => {
        setIsLoading(false);
        setUploadStatus(t("uploaded_successfully"));
      }, 20);
    }
  };

  const displayText = uploadStatus || description;

  return (
    <div>
      <Card
        isloading={isLoading}
        icon={isLoading ? loadingIndicator : icon}
        title={title}
        description={displayText}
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
