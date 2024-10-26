import React from 'react'
import "../styles/card.css"
// import {useState } from "react";

export default function Card({ title, description, icon, clickHandler,isloading,text,display}) {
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

      <button className="detect" style={{ display: display ? display : "none" }}>
        {text ? text : "Detect"}
      </button>
    </div>
  );
}
