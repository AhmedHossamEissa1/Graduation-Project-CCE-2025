import React from 'react'
import "./styles/button.css"

export default function CustomButton({ text }) {
  return (
      <div>
          <button className='button'>{text}</button>
    </div>
  )
}
