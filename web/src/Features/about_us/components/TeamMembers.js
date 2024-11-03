import React from 'react'
import "../styles/team_members.css"
import mohamed from "../../../assets/images/mohamed.png"
import ahmed from "../../../assets/images/ahmed.png";
import nour from "../../../assets/images/nour.png";
import doctor from "../../../assets/images/doctor.png";
import ali from "../../../assets/images/ali.png";
import kiro from "../../../assets/images/kiro.png";
import yones from "../../../assets/images/yones.png";

import Member from './Member';

const membersList = [
  {
    name: "Mohamed Emad",
    image: mohamed,
  },
  {
    name: "Ahmed Yones",
    image:yones ,
  },
  {
    name: "Ali Taha",
    image: ali,
  },
  {
    name: "Nour Nafady",
    image: nour,
  },
  {
    name: "Ahmed Hossam",
    image: ahmed,
  },
  {
    name: "Kirollos Saad",
    image: kiro,
  },
  {
    name: "Dr Mervat Mikhaiel",
    image: doctor,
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
