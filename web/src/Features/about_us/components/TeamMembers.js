import React from 'react'
import "../styles/team_members.css"
import mohamed from "../../../assets/images/mohamed.jfif"
import Member from './Member';

const membersList = [
  {
    name: "Mohamed Emad",
    image: mohamed,
  },
  {
    name: "Ahmed Yones",
    image: mohamed,
  },
  {
    name: "Ali Taha",
    image: mohamed,
  },
  {
    name: "Nour Nafady",
    image: mohamed,
  },
  {
    name: "Ahmed Hossam",
    image: mohamed,
  },
  {
    name: "Kirollos Saad",
    image: mohamed,
  },
  {
    name: "Dr Mervat Mikhaiel",
    image: mohamed,
  },
];
export default function TeamMembers()
{
    
    return (
      <div className="team">
        {membersList.map((member, index) => (
          <Member key={index} image={member.image} name={member.name} />
        ))}
        
      </div>
    );
}
