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
  const fileInputRef = useRef(null); // Create a reference to the file input

  const handleIconClick = () => {
    if (onRecordClick) {
      // Handle the case for live recording
      onRecordClick();
    } else {
      // Handle file upload
      fileInputRef.current.click();
    }
  };

  const handleFileChange = (event) => {
    const file = event.target.files[0];
    if (file) {
      console.log("Selected file:", file);

      // Start the loading state and notify the parent to hide the other card
      setIsLoading(true);
      onUploadStart(); // Notify the parent component that upload started

      // Simulate a file upload delay of 2 seconds (replace this with real upload logic)
      setTimeout(() => {
        setIsLoading(false);
        alert(t("complete")) // TODO: replace setTimeout in real upload logic
      }, 2000);
    }
  };

  return (
    <div>
      <Card
        isloading={isLoading} // Show loading when either local or parent loading state is true
        icon={isLoading ? loadingIndicator : icon} // Show loading indicator when uploading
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
