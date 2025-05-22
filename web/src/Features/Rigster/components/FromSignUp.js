import { useRef, useState } from "react";
import { useNavigate } from "react-router-dom";
import email from "../../../assets/images/email.svg";
import GoogleIcon from "../../../assets/images/google.png"; // added by "Nour"
import hide from "../../../assets/images/hide.svg";
import lock from "../../../assets/images/lock.svg";
import unhide from "../../../assets/images/unhide.png";
import { BackendEndPoints } from "../../../core/backend_end_points/backend_end_points";
import "../styles/sign_up.css";
import countries from "./countries";

export default function FormSignUp() {
  const navigate = useNavigate();
  const firstNameRef = useRef(null);
  const lastNameRef = useRef(null);
  const emailRef = useRef(null);
  const passwordRef = useRef(null);
  const [showPassword, setShowPassword] = useState(false);

  const handleSignIn = () => {
    navigate("/sign-in");
  };

  const handleGoogleSingUp = () => {
    window.location.href = BackendEndPoints.base_url + BackendEndPoints.google; // Redirect to backend OAuth route
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    const formData = new FormData(e.target);

    // Frontend validation
    const firstName = formData.get("first-name")?.trim();
    const lastName = formData.get("last-name")?.trim();
    const emailValue = formData.get("email")?.trim();
    const password = formData.get("password")?.trim();
    const country = formData.get("country");
    const accepted = formData.get("check");

    // Email regex (simple version)
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!firstName) {
      alert("First name is required.");
      return;
    }
    if (!lastName) {
      alert("Last name is required.");
      return;
    }
    if (!emailValue || !emailRegex.test(emailValue)) {
      alert("Please enter a valid email address.");
      return;
    }
    if (!password || password.length < 6) {
      alert("Password is required and should be at least 6 characters.");
      return;
    }
    if (!country) {
      alert("Please select your country.");
      return;
    }
    if (!accepted) {
      alert("You must accept the terms to continue.");
      return;
    }

    try {
      const response = await fetch(
        BackendEndPoints.base_url + BackendEndPoints.sign_up,
        {
          method: "POST",
          headers: {
            "Content-Type": "application/x-www-form-urlencoded",
          },
          body: new URLSearchParams(formData),
          credentials: "include",
        }
      );
      if (response.ok) {
        const result = await response.text();
        console.log("Success:", result);
        navigate("/");
      } else {
        console.error("Error:", response.status, response.statusText);
        const errorMessage = await response.text();
        console.error("Server Message:", errorMessage);
        alert(errorMessage);
      }
    } catch (error) {
      console.error("Error:", error);
      alert(
        "An error occurred while processing your request, check your internet connection."
      );
      return;
    }

    // Clear the input fields
    if (firstNameRef.current) firstNameRef.current.value = "";
    if (lastNameRef.current) lastNameRef.current.value = "";
    if (emailRef.current) emailRef.current.value = "";
    if (passwordRef.current) passwordRef.current.value = "";
  };

  // Toggle password visibility
  const togglePasswordVisibility = () => {
    setShowPassword(!showPassword);
  };

  return (
    <div className="signup">
      <form onSubmit={handleSubmit} className="signup-form">
        <div className="signup-container">
          <div className="input-container">
            <label htmlFor="first-name" className="floating-label">
              First Name<span>*</span>
            </label>
            <div className="input-with-icon">
              <input
                type="text"
                id="first-name"
                name="first-name"
                placeholder="Enter your First Name"
                ref={firstNameRef}
              />
            </div>
          </div>

          <div className="input-container">
            <label htmlFor="Last-name" className="floating-label">
              Last Name<span>*</span>
            </label>
            <div className="input-with-icon">
              <input
                type="text"
                id="last-name"
                name="last-name"
                placeholder="Enter your Last Name"
                ref={lastNameRef}
              />
            </div>
          </div>

          <div className="input-container">
            <label htmlFor="email" className="floating-label">
              Email Address<span>*</span>
            </label>
            <div className="input-with-icon">
              <span className="icon">
                <img src={email} alt="email" />
              </span>
              <input
                type="email"
                id="email"
                name="email"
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
                  src={showPassword ? unhide : hide}
                  alt="toggle visibility"
                  className="eye-icon"
                />
              </span>
            </div>
          </div>

          <div className="input-container">
            <label htmlFor="country" className="floating-label">
              Country of Residence
            </label>
            <select id="country" name="country" defaultValue="">
              <option value="" disabled>
                Select your country
              </option>
              {countries.map((country) => (
                <option key={country} value={country}>
                  {country}
                </option>
              ))}
            </select>
          </div>

          <div className="checkbox-container">
            <input
              type="checkbox"
              id="terms"
              name="check"
              value="accepted"
            ></input>
            <label htmlFor="terms">
              "I Am 13 Years Of Age Or Older And Agree To The Terms Of The Steam
              Subscriber Agreement And The Valve Privacy Policy."
            </label>
          </div>

          <button className="submit-button">Continue</button>
          <button class="submit-button" onClick={handleGoogleSingUp}>
            <img src={GoogleIcon} alt="Google Icon" class="icon" />
            Sign Up With Google
          </button>

          <div className="goto-signup">
            Already Have an account?{" "}
            <span onClick={handleSignIn} style={{ cursor: "pointer" }}>
              Sign In
            </span>
          </div>
        </div>
      </form>
    </div>
  );
}
