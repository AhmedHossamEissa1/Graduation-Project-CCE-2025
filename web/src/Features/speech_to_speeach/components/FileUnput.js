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

      // Check file size (50MB = 50 * 1024 * 1024 bytes)
      const maxSize = 50 * 1024 * 1024;
      if (file.size > maxSize) {
        setUploadStatus(t("fileSizeError") || "File size exceeds 50MB limit");
        // Reset file input
        if (fileInputRef.current) {
          fileInputRef.current.value = "";
        }
        return;
      }

      setIsLoading(true);
      setUploadStatus("");
      onUploadStart?.();

      // Simulate upload process
      setTimeout(() => {
        setIsLoading(false);
        setUploadStatus(t("uploaded_successfully"));
      }, 20);
    }
  };

  // Determine what text to display (description or status message)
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
