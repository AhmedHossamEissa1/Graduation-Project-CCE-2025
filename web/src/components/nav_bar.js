import React, { useEffect, useState } from 'react'
import './styles/nav_bar.css'
import voiceNav from "../assets/images/voice_nav.svg";
import { NavLink } from "react-router-dom";
import CustomButton from "../core/utils/components/button";
import { useNavigate } from "react-router-dom";
import { useTranslation } from "react-i18next";



export default function NavBar() {
  const { t } = useTranslation();
  const navigate = useNavigate();
  const [isAuthenticated, setIsAuthenticated] = useState(false);

  useEffect(() => {
    const checkAuth = async () => {
      try {
        const response = await fetch("http://localhost:4000/checkAuth", {
          method: "GET",
          credentials: "include"
        });

        if (!response.ok) {
          throw new Error("Unauthorized");
        }

        const data = await response.json();
        console.log("Authorized User:", data.user);
        setIsAuthenticated(true);
      } catch (error) {
        console.error("Authorization error:", error);
        setIsAuthenticated(false);
      }
    };
    checkAuth();
  }, [navigate]);


  const handleSignUp = () => {
    navigate("/sign-up");
  };

    const handleSignIn = () => {
      navigate("/sign-in");
    };

    const handleLogout = async () => {
      try {
        const response = await fetch("http://localhost:4000/logout", {
          method: "POST",
          credentials: "include"
        });
        if (response.ok) {
          setIsAuthenticated(false);
          navigate("/");
        } else {
          throw new Error("Logout failed");
        }
      } catch (error) {
        console.error("Logout failed", error);
      }
    };

  return (
    <div className="app_bar">
      <div className="deef-fake">
        <h3>{t("appName")}</h3>
        <img src={voiceNav} alt="voice" />
      </div>
      <ul>
        <li>
          <NavLink
            to="/"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("home")}
          </NavLink>
          <NavLink
            to="/about"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("about")}
          </NavLink>
          <NavLink
            to="/settings"
            className={({ isActive }) => (isActive ? "active-link" : "")}
          >
            {t("setting")}
          </NavLink>
        </li>
      </ul>
      <div className="buttons">
      {isAuthenticated ? (
        <CustomButton text={t("logout")} handlRegister={handleLogout} />
      ) : (
        <>
          <CustomButton text={t("signIn")} handlRegister={handleSignIn} />
          <CustomButton text={t("signUp")} handlRegister={handleSignUp} />
        </>
      )}
    </div>
    </div>
  );
}
