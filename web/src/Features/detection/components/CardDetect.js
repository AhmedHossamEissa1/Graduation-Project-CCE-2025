import React from 'react'
import "../styles/card.css"
// import {useState } from "react";
import { useTranslation } from "react-i18next";

export default function Card({ title, description, icon, clickHandler, isloading, text, display,detectionClick })
{
  const { t } = useTranslation();
  return (
    <div className="card-info">
      {isloading ? (
        <>
          <img className="loading-indicator" src={icon} alt="icon" />
          <div className="uploading">{t("upload")}</div>
        </>
      ) : (
        <img src={icon} alt="icon" onClick={clickHandler} />
      )}
      <h4>{title}</h4>
      <p>{description}</p>

      <button
        onClick={detectionClick}
        className="detect"
        style={{ display: display ? display : "none" }}
      >
        {text ? text : t("detect")}
      </button>
    </div>
  );
}
