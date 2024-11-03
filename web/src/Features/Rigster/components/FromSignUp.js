import React, { useState } from "react";
import email from "../../../assets/images/email.svg";
import hide from "../../../assets/images/hide.svg";
import lock from "../../../assets/images/lock.svg";
import unhide from "../../../assets/images/unhide.png";
import "../styles/sign_up.css";
import countries from "./countries";

export default function FormSignUp() {
  const [showPassword, setShowPassword] = useState(false);

  // Toggle password visibility
  const togglePasswordVisibility = () => {
    setShowPassword(!showPassword);
  };

  return (
    <div className="signup">
      <form action="" className="signup-form">
        <div className="signup-container">
          <div class="input-container">
            <label for="email" class="floating-label">
              Email Address<span>*</span>
            </label>
            <div class="input-with-icon">
              <span class="icon">
                <img src={email} alt="email" />
              </span>
              <input
                type="email"
                id="email"
                placeholder="Enter your Email"
              ></input>
            </div>
          </div>

          <div className="input-container">
            <label htmlFor="password" className="floating-label">
              Password
            </label>
            <div className="input-with-icon">
              <span className="icon">
                <img src={lock} alt="lock" />
              </span>
              <input
                type={showPassword ? "text" : "password"}
                id="password"
                placeholder="Enter your password"
                style={{ border: "none" }}
              />
              <span
                className="icon show-hide-icon"
                onClick={togglePasswordVisibility}
                style={{ cursor: "pointer" }}
              >
                <img
                  src={showPassword ? unhide : hide}
                  alt="toggle visibility"
                  className="eye-icon"
                />
              </span>
            </div>
          </div>

          <div class="input-container">
            <label for="country" class="floating-label">
              Country of Residence
            </label>
            <select id="country">
              {countries.map((country) => (
                <option key={country} value={country}>
                  {country}
                </option>
              ))}
            </select>
          </div>

          <div class="checkbox-container">
            <input type="checkbox" id="terms"></input>
            <label for="terms">
              "I Am 13 Years Of Age Or Older And Agree To The Terms Of The Steam
              Subscriber Agreement And The Valve Privacy Policy."
            </label>
          </div>

          <button class="submit-button">Continue</button>
        </div>
      </form>
    </div>
  );
}
