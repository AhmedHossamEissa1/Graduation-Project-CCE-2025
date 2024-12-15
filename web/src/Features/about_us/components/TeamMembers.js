import React from 'react'
import "../styles/team_members.css"
import mohamed from "../../../assets/images/mohamed.png"
import ahmed from "../../../assets/images/ahmed.png";
import nour from "../../../assets/images/nour.png";
import doctor from "../../../assets/images/doctor.png";
import ali from "../../../assets/images/ali.png";
import kiro from "../../../assets/images/kiro.png";
import yones from "../../../assets/images/yones.png";
import { useTranslation } from "react-i18next";

import Member from './Member';


export default function TeamMembers() {
  const { t } = useTranslation();

  const membersList = [
    {
      name: t('mohamedEmad'),
      image: mohamed,
      role: null,
    },
    {
      name: t('ahmedYones'),
      image: yones,
      role: null,
    },
    {
      name: t('aliTaha'),
      image: ali,
      role: null,
    },
    {
      name: t('Nour Nafady'),
      image: nour,
      role: null,
    },
    {
      name: t('ahmedHossam'),
      image: ahmed,
      role: null,
    },
    {
      name: t('Kiro'),
      image: kiro,
      role: null,
    },
    {
      name: t('drMervat'),
      image: doctor,
      role: t('supervisor'),
    },
  ];

  return (
    <div className="team">
      {membersList.map((member, index) => (
        <Member
          key={index}
          image={member.image}
          name={member.name}
          role={member.role ? t(member.role) : null} // Translate role dynamically
        />
      ))}
    </div>
  );
}
