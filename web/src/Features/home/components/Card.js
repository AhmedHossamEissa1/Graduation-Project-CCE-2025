import React from 'react'
import "../styles/card.css"

export default function Card({title, description,icon}) {
  return (
    <div className="card-body">
          <div className="icon">
              <img src={icon} alt="icon" />
      </div>
          <h4>{title}</h4>
          <p>{description}</p>
    </div>
  );
}
