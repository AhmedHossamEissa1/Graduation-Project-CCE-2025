import React from 'react'
import "./styles/button.css"

export default function CustomButton({ text }) {
  return (
      <div>
          <button className='custom-button'>{text}</button>
    </div>
  )
}
