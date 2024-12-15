import React from "react";
import "../styles/member.css";

export default function Member({ image, name, role }) {
  return (
    <div className="member">
      {role && <p className="role">{role}</p>} {/* Display role if available */}
      <img src={image} alt={name} />
      <p>{name}</p>
    </div>
  );
}
