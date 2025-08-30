//  const String ip = '10.0.2.2';
// emad
// const String ip = '192.168.1.5';

// const String ip = '192.168.1.13';
// eldok

// const String ip = 'localhost';
const String ip = "192.168.1.4";

class BackEndEndpoints {
  static const String baseUrl = 'http://$ip:4000';
  // static const String signIn = '$baseUrl/signin';
  // static const String signUp = '$baseUrl/signup';
  static const String predict = '$baseUrl/predict';
  static const String uploadMusic = '$baseUrl/music'; //? edit endpoint
  static const String uploadAudio = '$baseUrl/audio';
  static const String checkAuth = '/checkAuth';
  static const String speechToSpeech = '/speechToSpeech';
  static const String textToSpeech = '$baseUrl/tts';
  static const String googleSignIn = '$baseUrl/google';
}
