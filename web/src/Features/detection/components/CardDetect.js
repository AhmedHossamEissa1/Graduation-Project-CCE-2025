import React from 'react'
import "../styles/card.css"

export default function Card({title,description,icon}) {
    return <div className="card-info">
        <img src={icon} alt="icon" />
        <h4>{title}</h4>
        <p>{description}</p>

        <button className='detect'>
            Detect
       </button>
  </div>;
}
