import React from 'react'
import "../styles/card.css"
// import {useState } from "react";

export default function Card({ title, description, icon, clickHandler,isloading}) {
  return (
    <div className="card-info">
      {isloading ? (
        <>
          <img className="loading-indicator" src={icon} alt="icon" />
          <div className="uploading">Uploading</div>
        </>
      ) : (
        <img src={icon} alt="icon" onClick={clickHandler} />
      )}
      <h4>{title}</h4>
      <p>{description}</p>

      <button className="detect">Detect</button>
    </div>
  );
}
