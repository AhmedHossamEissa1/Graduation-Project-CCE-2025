import React, { useEffect } from "react";
import "./styles/snack_bar.css";

export default function SnackBar({ message, duration = 3000, onClose }) {
  useEffect(() => {
    if (!message) return;
    const timer = setTimeout(() => {
      onClose();
    }, duration);
    return () => clearTimeout(timer);
  }, [message, duration, onClose]);

  if (!message) return null;

  return (
    <div id="snackbar" className="show">
      {message}
    </div>
  );
}
