# DeepFake Audio Detection & Synthesis Platform

![GitHub License](https://img.shields.io/badge/license-MIT-blue.svg)
![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)

A comprehensive system for detecting and synthesizing DeepFake audio, delivered via cross-platform web and mobile applications. This project combines a state-of-the-art AI detection model with generative AI tools to provide both a practical forensic utility and an educational platform to raise public awareness.

---

## 📋 Table of Contents

1.  [About The Project](#about-the-project)
2.  [Screenshots](#screenshots)
3.  [Key Features](#key-features)
4.  [Tech Stack & Architecture](#tech-stack--architecture)
5.  [AI Model Details](#ai-model-details)
6.  [Getting Started](#getting-started)
    *   [Prerequisites](#prerequisites)
    *   [Installation](#installation)
7.  [Usage](#usage)
8.  [Contributing](#contributing)
9.  [License](#license)
10. [Contact](#contact)

---

## 📖 About The Project

The rapid advancement of generative AI has made it alarmingly easy to create synthetic audio, or "DeepFakes," that are nearly indistinguishable from real human speech. This technology poses significant threats, from financial scams and political disinformation to personal harassment.

Our platform was developed to address this challenge head-on by providing an accessible, reliable, and educational tool to combat audio manipulation. We offer a dual-purpose solution:

*   **Detection:** Users can upload or record audio to determine its authenticity using our novel, high-accuracy AI model.
*   **Education:** By allowing users to ethically experiment with voice cloning and conversion, and by engaging them in interactive games, we aim to improve their ability to discern synthetic media, fostering a more resilient and informed public.

This repository contains the source code for the entire system, including the React web app, the Flutter mobile app, and the Node.js backend that orchestrates the AI services.

---

## 📸 Screenshots

<!-- IMPORTANT: Replace these with actual screenshots from your project -->
<table>
  <tr>
    <td align="center"><strong>Web App - Detection Interface</strong></td>
    <td align="center"><strong>Mobile App - Results Screen</strong></td>
    <td align="center"><strong>Web App - Voice Synthesis</strong></td>
  </tr>
  <tr>
    <td><img src="./docs/screenshots/web-detection.png" alt="Web App Detection Screen" width="100%"></td>
    <td><img src="./docs/screenshots/mobile-results.png" alt="Mobile App Results Screen" width="100%"></td>
    <td><img src="./docs/screenshots/web-synthesis.png" alt="Web App Voice Synthesis" width="100%"></td>
  </tr>
</table>

---

## ✨ Key Features

*   **🔬 AI-Powered Detection:** Utilizes a novel ensemble model (Wav2Vec 2.0 + CNN) for state-of-the-art accuracy in identifying spoofed audio.
*   **🗣️ Real-time Voice Conversion:** Speech-to-speech (S2S) functionality to transform the timbre of a user's voice in real-time.
*   ** cloning ️ Voice Cloning (TTS):** High-fidelity text-to-speech (TTS) synthesis to clone voices from short audio samples.
*   **🎮 Educational Games:** Interactive "Detect the Fake" games to train users' ears and improve their critical listening skills.
*   **🌐 Cross-Platform Access:** A fully responsive web application built with **React** and a native-like mobile app for iOS and Android built with **Flutter**.
*   **🔴 Live Recording & File Upload:** Supports both uploading existing audio files (`.wav`, `.mp3`) and recording directly in the app.

---

## 🛠️ Tech Stack & Architecture

The system is built on a modern, microservice-oriented architecture to separate concerns and ensure scalability.

### Frontend
*   **Web App:** [React.js](https://reactjs.org/), [TypeScript](https://www.typescriptlang.org/), [Tailwind CSS](https://tailwindcss.com/), [Axios](https://axios-http.com/)
*   **Mobile App:** [Flutter](https://flutter.dev/), [Dart](https://dart.dev/), [Provider](https://pub.dev/packages/provider), [Dio](https://pub.dev/packages/dio)

### Backend
*   **API Gateway/Orchestrator:** [Node.js](https://nodejs.org/), [Express.js](https://expressjs.com/), [TypeScript](https://www.typescriptlang.org/)
*   **AI Model Serving:** [Python](https://www.python.org/), [Flask](https://flask.palletsprojects.com/)/[FastAPI](https://fastapi.tiangolo.com/), [PyTorch](https://pytorch.org/)
*   **Real-time Communication:** [WebSockets](https://developer.mozilla.org/en-US/docs/Web/API/WebSockets_API) (for live synthesis)

### Database
*   **Primary Database:** [MongoDB](https://www.mongodb.com/) with [Mongoose](https://mongoosejs.com/)

### DevOps
*   **Containerization:** [Docker](https://www.docker.com/)
*   **CI/CD:** [GitHub Actions](https://github.com/features/actions)

---

## 🤖 AI Model Details

The core of our system is its advanced AI pipeline.

*   **Detection Model:** A novel ensemble architecture combining:
    1.  A fine-tuned **Wav2Vec 2.0** model to capture deep contextual and latent representations from raw audio waveforms.
    2.  A custom **Convolutional Neural Network (CNN)** that analyzes spectral features from Mel-spectrograms to identify subtle, machine-generated artifacts.
    *   **Dataset:** Trained primarily on the **ASVspoof 2019** logical access dataset.

*   **Synthesis Models:**
    *   **Speech-to-Speech:** Integrated **SEED-VC** model for real-time, zero-shot voice conversion.
    *   **Text-to-Speech:** Integrated multilingual **`xtts_v2`** model for high-fidelity voice cloning from a short audio prompt.

---

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps.

### Prerequisites

*   Node.js (v18.x or later)
*   Python (v3.9 or later)
*   Flutter SDK (v3.x or later)
*   Docker (Recommended for AI services)
*   A running MongoDB instance

### Installation

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/your-username/your-repository-name.git
    cd your-repository-name
    ```

2.  **Setup Backend:**
    ```sh
    cd backend
    npm install
    cp .env.example .env 
    # Edit .env with your database connection string and secrets
    npm run dev
    ```

3.  **Setup AI Services (Using Docker is recommended):**
    *   Instructions for building and running the Python Flask/FastAPI services will be in the `/ai-services` directory.
    ```sh
    cd ai-services
    docker-compose up --build
    ```

4.  **Setup Web Frontend:**
    ```sh
    cd web
    npm install
    cp .env.example .env
    # Edit .env to point to your backend API URL
    npm start
    ```

5.  **Setup Mobile Frontend:**
    ```sh
    cd mobile
    flutter pub get
    # Create a config file or use an environment variable solution
    # for your API URL
    flutter run
    ```

---

## USAGE

Once all services are running:
*   Access the web application at `http://localhost:3000`.
*   Run the mobile application on an emulator or a connected device.
*   Use the interface to upload/record an audio file for detection or try the voice synthesis tools.

<!-- Optional: Add a link to a live demo or a video walkthrough -->
Check out our live demo: **[Link to Deployed App]**

---

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

## 📞 Contact

[Your Name] - [Your Portfolio/LinkedIn URL] - [your.email@example.com]

Project Link: [https://github.com/your-username/your-repository-name](https://github.com/your-username/your-repository-name)
