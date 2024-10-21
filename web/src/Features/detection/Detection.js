import { useRef, useState } from "react";
import React from 'react'
import NavBar from './components/NavBar'
import "./styles/body.css"
import Card from './components/CardDetect';
import "./styles/card.css";
import upload from "../../assets/images/upload.svg";
import loadingIndicator from "../../assets/images/loading.svg";


export default function Detection()
{
  const [isLoading, setIsLoading] = useState(false);
    const fileInputRef = useRef(null); // Create a reference to the file input

    const handleIconClick = () => {
      fileInputRef.current.click(); // Trigger the file input click
    };

    // Function to handle file upload when a user selects a file
     const handleFileChange = (event) => {
       const file = event.target.files[0];
       if (file) {
         console.log("Selected file:", file);

         // Start the loading state
         setIsLoading(true);

         // Simulate a file upload delay of 2 seconds (replace this with real upload logic)
         setTimeout(() => {
           setIsLoading(false);
           console.log("File upload completed"); //TODO : delete settime in real upload!!!
         }, 2000);
       }
     };
  
  
  
  return (
    <div className="container">
      <NavBar />
      <div className="detection-body">
        <Card
          isloading={isLoading}
          icon = {
            isLoading ? (
              loadingIndicator
            ) : (
              upload
            )
          }
          title="From audio file"
          description={`Upload an audio file (Max file size: 50MB) (wav, mp3, flac & ogg supported). The AI will mimic your speaking style."`}
          clickHandler={handleIconClick}
        />
        <input
          type="file"
          ref={fileInputRef}
          style={{ display: "none" }}
          accept=".mp3,.wav,.flac,.ogg" // Specify accepted file formats
          onChange={handleFileChange} // Handle file selection
        />
      </div>
    </div>
  );
}
