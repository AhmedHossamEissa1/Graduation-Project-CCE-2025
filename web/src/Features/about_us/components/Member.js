import React from 'react'
import "../styles/member.css"

export default function Member({image,name}) {
  return (
      <div className='member'>
          <img src={image} alt="person" />
          <p>{name}</p>
    </div>
  )
}
