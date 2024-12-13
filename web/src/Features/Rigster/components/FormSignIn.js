import React, { useState } from "react";
import "../styles/sign_in.css";
import email from "../../../assets/images/email.svg";
import lock from "../../../assets/images/lock.svg";
import hide from "../../../assets/images/hide.svg";
import unhide from "../../../assets/images/unhide.png";
import { useNavigate } from "react-router-dom";
import QRCode from '../../../assets/images/qr.png'


export default function FromSignIn()
{
    const navigate = useNavigate();

          const handleSignUp = () => {
            navigate("/sign-up");
          };

          const handleSubmit = (e) => {
            e.preventDefault();
            // Add form validation or additional logic here
          };
    
  const [showPassword, setShowPassword] = useState(false);

  // Toggle password visibility
  const togglePasswordVisibility = () => {
    setShowPassword(!showPassword);
  };

  return (
    <div className="signup">
      <div className="qr-and-signin">
        <form onSubmit={handleSubmit} action="http://localhost:4000/signin" className="signin-form">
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
                  name="email"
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
                  name="password"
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

            <button class="submit-button">Continue</button>

            <div className="goto-signup">
              Don’t have an Account?{" "}
              <span onClick={handleSignUp} style={{ cursor: "pointer" }}>
                Sign Up
              </span>
            </div>
          </div>
        </form>
        <div className="qr-code">
          <p>QR sign in with QR</p>
          <img src={QRCode} alt="qr" />
          <p>
            Use The <span style={{ borderBottom: "1px solid black" }}>Steam Mobile</span> App To Sign In Via QR Code
          </p>
        </div>
      </div>
    </div>
  );
}
