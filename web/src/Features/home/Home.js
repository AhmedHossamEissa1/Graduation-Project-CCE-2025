import React from "react";
import Body from "./components/Body";
import CardList from "./components/CardList";
import { Link } from "react-router-dom";
import playIcon from "../../assets/images/play.svg";
import NavBar from "../../components/nav_bar";
import "./styles/home.css";
import { useTranslation } from "react-i18next";

export default function Home()
{
  const { t, i18n } = useTranslation();
  return (
    <div>
      <NavBar />
      <Body />
      <CardList />
      <div className="play">
        <img src={playIcon} alt="" />
        <Link>{ t('watch')}</Link>
      </div>
    </div>
  );
}


      // <Body />
      // <CardList />

      // <div className="play">
      //   <img src={playIcon} alt="" />
      //   <Link>watch how detect works</Link>
      // </div>