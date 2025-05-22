import { useRef, useState } from "react";
import { useNavigate } from "react-router-dom";
import email from "../../../assets/images/email.svg";
import eyeShow from "../../../assets/images/eye_close_up_svgrepo.svg";
import GoogleIcon from "../../../assets/images/google.png"; // added by "Nour"
import hide from "../../../assets/images/hide.svg";
import lock from "../../../assets/images/lock.svg";
import QRCode from "../../../assets/images/qr.png";
import "../styles/sign_in.css";
// eye - close - up - svgrepo - com;
import { BackendEndPoints } from "../../../core/backend_end_points/backend_end_points";

export default function FromSignIn() {
  const navigate = useNavigate();
  const emailRef = useRef(null);
  const passwordRef = useRef(null);

  const handleSignUp = () => {
    navigate("/sign-up");
  };

  const handleGoogleLogin = () => {
    window.location.href = "http://localhost:4000/google"; // Redirect to backend OAuth route
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    const formData = new FormData(e.target);

    const emailValue = formData.get("email")?.trim();
    const password = formData.get("password")?.trim();

    // Email regex (simple version)
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!emailValue || !emailRegex.test(emailValue)) {
      alert("Please enter a valid email address.");
      if (emailRef.current) emailRef.current.value = "";
      return;
    }
    if (!password || password.length < 6) {
      alert("Password is required and should be at least 6 characters.");
      if (passwordRef.current) passwordRef.current.value = "";
      return;
    }

    try {
      const response = await fetch(
        BackendEndPoints.base_url + BackendEndPoints.sign_in,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          credentials: "include",
          body: new URLSearchParams(formData),
        }
      );

      if (response.ok) {
        const result = await response.text();
        console.log("Success:", result);
        alert(result);
        navigate("/");
      } else {
        console.error("Error:", response.status, response.statusText);
        const errorMessage = await response.text();
        console.error("Server Message:", errorMessage);
        alert(errorMessage);

        // Clear the input fields
        if (emailRef.current) emailRef.current.value = "";
        if (passwordRef.current) passwordRef.current.value = "";
      }
    } catch (error) {
      console.error("Error during fetch:", error);
      alert(
        "An error occurred. Please try again, check your internet connection."
      );
      return;
    }
  };

  const [showPassword, setShowPassword] = useState(false);

  // Toggle password visibility
  const togglePasswordVisibility = () => {
    setShowPassword(!showPassword);
  };

  return (
    <div className="signup">
      <div className="qr-and-signin">
        <form onSubmit={handleSubmit} className="signin-form">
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
                  ref={emailRef}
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
                  ref={passwordRef}
                />
                <span
                  className="icon show-hide-icon"
                  onClick={togglePasswordVisibility}
                  style={{ cursor: "pointer" }}
                >
                  <img
                    src={showPassword ? eyeShow : hide}
                    alt="toggle visibility"
                    className="eye-icon"
                    style={{ width: "20px", height: "20px" }}
                  />
                </span>
              </div>
            </div>

            <button class="submit-button">Continue</button>
            <button class="submit-button" onClick={handleGoogleLogin}>
              <img src={GoogleIcon} alt="Google Icon" class="icon" />
              Login With Google
            </button>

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
            Use The{" "}
            <span style={{ borderBottom: "1px solid black" }}>
              Steam Mobile
            </span>{" "}
            App To Sign In Via QR Code
          </p>
        </div>
      </div>
    </div>
  );
}
