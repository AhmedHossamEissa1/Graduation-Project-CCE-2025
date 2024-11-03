import React from 'react'
import "./styles/button.css"

export default function CustomButton({ text,handlRegister }) {
  return (
    <div>
      <button className="custom-button" onClick={handlRegister}>
        {text}
      </button>
    </div>
  );
}
