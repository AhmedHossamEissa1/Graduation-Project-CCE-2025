// import React, { useState } from "react";
// import DetectionNavBar from "../detection/components/DetectionNavBar";
// import ChoiceSelector from "../components/ChoiceSelector";
// import SpeechForm from "../components/SpeechForm";

// export default function SpeechPage() {
//   const [mode, setMode] = useState(null);

//   return (
//     <div className="container">
//       <DetectionNavBar />
//       <div className="speech-body">
//         <div className="background">
//           {mode === null ? (
//             <ChoiceSelector onSelect={setMode} />
//           ) : (
//             <SpeechForm mode={mode} onBack={() => setMode(null)} />
//           )}
//         </div>
//       </div>
//     </div>
//   );
// }
