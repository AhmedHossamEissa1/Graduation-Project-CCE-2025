import React from "react";
import Body from "./components/Body";
import CardList from "./components/CardList";
import { Link } from "react-router-dom";
import playIcon from "../../assets/images/play.svg";
import NavBar from "../../components/nav_bar";
import "./styles/home.css";

export default function Home()
{
  return (
    <div>
      <NavBar />
      <Body />
      <CardList />
      <div className="play">
        <img src={playIcon} alt="" />
        <Link>Watch how detect works</Link>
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