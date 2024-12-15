import React from 'react'
import talkingImage from "../../../assets/images/talking.svg";
import "../styles/body.css"
import arrow from "../../../assets/images/arrow.svg";
import lines from "../../../assets/images/test.svg";
import { useTranslation } from "react-i18next";

export default function Body()
{
  const { t, i18n } = useTranslation();
  return (
    <div className="body">
      {console.log(window.innerWidth)}
      <img className="lines" src={lines} alt="" />
      <div className="text">
        <h3>
          {t('experience')}
          <br /> {t('future')} <span>{t('audio')}</span>
          <br />
          <span>{t('technology')}</span>
        </h3>

        <p>
          {t('with')}
          <br /> {t('digital')}
          <br />
          {t('new')}
          <br /> {t('await')}
        </p>

        <button className="working custom-button">
          {t('howItWorks')} <img src={arrow} alt="" />
        </button>
      </div>

      <div className="image"></div>
      <img className="talking" src={talkingImage} alt="talking" />
    </div>
  );
}
