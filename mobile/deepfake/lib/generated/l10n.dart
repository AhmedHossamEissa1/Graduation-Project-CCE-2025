// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `AUDIO DEEP FAKE`
  String get AppName {
    return Intl.message(
      'AUDIO DEEP FAKE',
      name: 'AppName',
      desc: '',
      args: [],
    );
  }

  /// `Upload an audio file (Max file size: 50MB) (wav). The AI will mimic your speaking style.`
  String get CardSpeechDescription {
    return Intl.message(
      'Upload an audio file (Max file size: 50MB) (wav). The AI will mimic your speaking style.',
      name: 'CardSpeechDescription',
      desc: '',
      args: [],
    );
  }

  /// `From Audio file`
  String get CardSpeechTitle {
    return Intl.message(
      'From Audio file',
      name: 'CardSpeechTitle',
      desc: '',
      args: [],
    );
  }

  /// `Upload an audio file (Max file size: 50MB) (wav). The AI will mimic your speaking style.`
  String get CardDetectionDescription {
    return Intl.message(
      'Upload an audio file (Max file size: 50MB) (wav). The AI will mimic your speaking style.',
      name: 'CardDetectionDescription',
      desc: '',
      args: [],
    );
  }

  /// `From Audio file`
  String get CardDetectionhTitle {
    return Intl.message(
      'From Audio file',
      name: 'CardDetectionhTitle',
      desc: '',
      args: [],
    );
  }

  /// `Record yourself directly from your browser. The AI voice you select will imitate your speaking style, including cadence, vocal range, speed, and intonation.`
  String get CardRecordDescription {
    return Intl.message(
      'Record yourself directly from your browser. The AI voice you select will imitate your speaking style, including cadence, vocal range, speed, and intonation.',
      name: 'CardRecordDescription',
      desc: '',
      args: [],
    );
  }

  /// `From Live Adio Recording`
  String get CradRecordTitle {
    return Intl.message(
      'From Live Adio Recording',
      name: 'CradRecordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Live Audio Recording`
  String get RecordViewTitle {
    return Intl.message(
      'Live Audio Recording',
      name: 'RecordViewTitle',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get Submit {
    return Intl.message(
      'Submit',
      name: 'Submit',
      desc: '',
      args: [],
    );
  }

  /// `Audio Recording`
  String get RecordControl {
    return Intl.message(
      'Audio Recording',
      name: 'RecordControl',
      desc: '',
      args: [],
    );
  }

  /// `Stop`
  String get Stop {
    return Intl.message(
      'Stop',
      name: 'Stop',
      desc: '',
      args: [],
    );
  }

  /// `Record`
  String get Record {
    return Intl.message(
      'Record',
      name: 'Record',
      desc: '',
      args: [],
    );
  }

  /// `Convert`
  String get Convert {
    return Intl.message(
      'Convert',
      name: 'Convert',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get Download {
    return Intl.message(
      'Download',
      name: 'Download',
      desc: '',
      args: [],
    );
  }

  /// `Oh no!`
  String get Warning {
    return Intl.message(
      'Oh no!',
      name: 'Warning',
      desc: '',
      args: [],
    );
  }

  /// `Record Audio First`
  String get RecordWarining {
    return Intl.message(
      'Record Audio First',
      name: 'RecordWarining',
      desc: '',
      args: [],
    );
  }

  /// `Upload Audio First, Press on the Icon to Upload or Record`
  String get UploadWarning {
    return Intl.message(
      'Upload Audio First, Press on the Icon to Upload or Record',
      name: 'UploadWarning',
      desc: '',
      args: [],
    );
  }

  /// `Play Original Audio`
  String get PlayOriginalAudio {
    return Intl.message(
      'Play Original Audio',
      name: 'PlayOriginalAudio',
      desc: '',
      args: [],
    );
  }

  /// `Uploading Success`
  String get UploadingSuccess {
    return Intl.message(
      'Uploading Success',
      name: 'UploadingSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Uploading...`
  String get Uploading {
    return Intl.message(
      'Uploading...',
      name: 'Uploading',
      desc: '',
      args: [],
    );
  }

  /// `Detection Audio`
  String get DetectionHomeCardTitle {
    return Intl.message(
      'Detection Audio',
      name: 'DetectionHomeCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `Analyze whether the audio is real or AI-generated in seconds. Perfect for ensuring authenticity in media or just for fun.`
  String get DetectionHomeCardDescription {
    return Intl.message(
      'Analyze whether the audio is real or AI-generated in seconds. Perfect for ensuring authenticity in media or just for fun.',
      name: 'DetectionHomeCardDescription',
      desc: '',
      args: [],
    );
  }

  /// `Speech To Speech`
  String get SpeechToSpeechHomeCardTitle {
    return Intl.message(
      'Speech To Speech',
      name: 'SpeechToSpeechHomeCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `AI technology allows for highly realistic voice conversions, opening up new possibilities in entertainment, content creation, and beyond.`
  String get SpeechToSpeechHomeCardDescription {
    return Intl.message(
      'AI technology allows for highly realistic voice conversions, opening up new possibilities in entertainment, content creation, and beyond.',
      name: 'SpeechToSpeechHomeCardDescription',
      desc: '',
      args: [],
    );
  }

  /// `Text To Speech`
  String get TextToSpeechHomeCardTitle {
    return Intl.message(
      'Text To Speech',
      name: 'TextToSpeechHomeCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `Convert Text to Voice With AI`
  String get TextToSpeechHomeCardDescription {
    return Intl.message(
      'Convert Text to Voice With AI',
      name: 'TextToSpeechHomeCardDescription',
      desc: '',
      args: [],
    );
  }

  /// `Interactive Games`
  String get GameHomeCardTitle {
    return Intl.message(
      'Interactive Games',
      name: 'GameHomeCardTitle',
      desc: '',
      args: [],
    );
  }

  /// `Challenge yourself with our fun game mode to guess if the audio is human or AI-made, and improve your skills while having fun.`
  String get GameHomeCardDescription {
    return Intl.message(
      'Challenge yourself with our fun game mode to guess if the audio is human or AI-made, and improve your skills while having fun.',
      name: 'GameHomeCardDescription',
      desc: '',
      args: [],
    );
  }

  /// `Learn how to use the app here`
  String get watchVideo {
    return Intl.message(
      'Learn how to use the app here',
      name: 'watchVideo',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Fake!`
  String get fake {
    return Intl.message(
      'Fake!',
      name: 'fake',
      desc: '',
      args: [],
    );
  }

  /// `Real!`
  String get real {
    return Intl.message(
      'Real!',
      name: 'real',
      desc: '',
      args: [],
    );
  }

  /// `Results`
  String get results {
    return Intl.message(
      'Results',
      name: 'results',
      desc: '',
      args: [],
    );
  }

  /// `Clear All`
  String get clearAll {
    return Intl.message(
      'Clear All',
      name: 'clearAll',
      desc: '',
      args: [],
    );
  }

  /// `Detect`
  String get detect {
    return Intl.message(
      'Detect',
      name: 'detect',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Payment Methods`
  String get paymentMethods {
    return Intl.message(
      'Payment Methods',
      name: 'paymentMethods',
      desc: '',
      args: [],
    );
  }

  /// `Help Centre`
  String get helpCentre {
    return Intl.message(
      'Help Centre',
      name: 'helpCentre',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message(
      'Contact Us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Log Out`
  String get logOut {
    return Intl.message(
      'Log Out',
      name: 'logOut',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message(
      'Dark Mode',
      name: 'darkMode',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Egypt`
  String get egypt {
    return Intl.message(
      'Egypt',
      name: 'egypt',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Logout`
  String get confirmLogout {
    return Intl.message(
      'Confirm Logout',
      name: 'confirmLogout',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to log out?`
  String get sureLogout {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'sureLogout',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Forget Your Password ?`
  String get forgetPassword {
    return Intl.message(
      'Forget Your Password ?',
      name: 'forgetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Remember Me`
  String get rememberme {
    return Intl.message(
      'Remember Me',
      name: 'rememberme',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continuee {
    return Intl.message(
      'Continue',
      name: 'continuee',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signup {
    return Intl.message(
      'Sign Up',
      name: 'signup',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signin {
    return Intl.message(
      'Sign In',
      name: 'signin',
      desc: '',
      args: [],
    );
  }

  /// `Dont have an Account? `
  String get dontHaveAccount {
    return Intl.message(
      'Dont have an Account? ',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `already have an account? `
  String get alreadyHaveAccount {
    return Intl.message(
      'already have an account? ',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Create Your Account`
  String get createaccount {
    return Intl.message(
      'Create Your Account',
      name: 'createaccount',
      desc: '',
      args: [],
    );
  }

  /// `First Name`
  String get firstname {
    return Intl.message(
      'First Name',
      name: 'firstname',
      desc: '',
      args: [],
    );
  }

  /// `Second Name`
  String get secondname {
    return Intl.message(
      'Second Name',
      name: 'secondname',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `I am 13 years of age or older and agree to the terms of the Deepfake Subscriber Agreement and the Deepfake Privacy Policy.`
  String get termssignup {
    return Intl.message(
      'I am 13 years of age or older and agree to the terms of the Deepfake Subscriber Agreement and the Deepfake Privacy Policy.',
      name: 'termssignup',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up with Google`
  String get signwithgoogle {
    return Intl.message(
      'Sign Up with Google',
      name: 'signwithgoogle',
      desc: '',
      args: [],
    );
  }

  /// `Sign In with Google`
  String get signInwithgoogle {
    return Intl.message(
      'Sign In with Google',
      name: 'signInwithgoogle',
      desc: '',
      args: [],
    );
  }

  /// `Return back to listen to the Converted Audio`
  String get return_back {
    return Intl.message(
      'Return back to listen to the Converted Audio',
      name: 'return_back',
      desc: '',
      args: [],
    );
  }

  /// `Record Audio First`
  String get record_first {
    return Intl.message(
      'Record Audio First',
      name: 'record_first',
      desc: '',
      args: [],
    );
  }

  /// `Reveal The Truth`
  String get reveal {
    return Intl.message(
      'Reveal The Truth',
      name: 'reveal',
      desc: '',
      args: [],
    );
  }

  /// `Convert With Music`
  String get convert_with_music {
    return Intl.message(
      'Convert With Music',
      name: 'convert_with_music',
      desc: '',
      args: [],
    );
  }

  /// `convert without music`
  String get convert_without_music {
    return Intl.message(
      'convert without music',
      name: 'convert_without_music',
      desc: '',
      args: [],
    );
  }

  /// `Speech To Text`
  String get speech_to_text {
    return Intl.message(
      'Speech To Text',
      name: 'speech_to_text',
      desc: '',
      args: [],
    );
  }

  /// `Convert Speech To Text in real time`
  String get speech_to_text_description {
    return Intl.message(
      'Convert Speech To Text in real time',
      name: 'speech_to_text_description',
      desc: '',
      args: [],
    );
  }

  /// `Start Recording, Press on the microphone icon`
  String get start {
    return Intl.message(
      'Start Recording, Press on the microphone icon',
      name: 'start',
      desc: '',
      args: [],
    );
  }

  /// `Not Autherized`
  String get not_Authorized {
    return Intl.message(
      'Not Autherized',
      name: 'not_Authorized',
      desc: '',
      args: [],
    );
  }

  /// `Enter The Text`
  String get enterTheText {
    return Intl.message(
      'Enter The Text',
      name: 'enterTheText',
      desc: '',
      args: [],
    );
  }

  /// `Convert`
  String get convert {
    return Intl.message(
      'Convert',
      name: 'convert',
      desc: '',
      args: [],
    );
  }

  /// `Anwar Elsadat`
  String get anwarElsadat {
    return Intl.message(
      'Anwar Elsadat',
      name: 'anwarElsadat',
      desc: '',
      args: [],
    );
  }

  /// `Amr Adeeb`
  String get amrAdeeb {
    return Intl.message(
      'Amr Adeeb',
      name: 'amrAdeeb',
      desc: '',
      args: [],
    );
  }

  /// `Medhat Shalaby`
  String get medhatShalaby {
    return Intl.message(
      'Medhat Shalaby',
      name: 'medhatShalaby',
      desc: '',
      args: [],
    );
  }

  /// `Ibrahim Fayek`
  String get ibrahimFayek {
    return Intl.message(
      'Ibrahim Fayek',
      name: 'ibrahimFayek',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to the Audio Deepfake Challenge!\n`
  String get welcometotheAudioDeepfakeChallenge {
    return Intl.message(
      'Welcome to the Audio Deepfake Challenge!\n',
      name: 'welcometotheAudioDeepfakeChallenge',
      desc: '',
      args: [],
    );
  }

  /// `In this exciting game, you will put your skills to the test by determining whether audio recordings are real or deep fakes.\nAre you ready to challenge the AI?\nClick the next button to listen, then decide if the audio is real or fake. Each round counts towards your score.`
  String get gameDescription {
    return Intl.message(
      'In this exciting game, you will put your skills to the test by determining whether audio recordings are real or deep fakes.\nAre you ready to challenge the AI?\nClick the next button to listen, then decide if the audio is real or fake. Each round counts towards your score.',
      name: 'gameDescription',
      desc: '',
      args: [],
    );
  }

  /// `Can You Detect the Audio Deep fake?`
  String get canYouDetecttheAudioDeepfake {
    return Intl.message(
      'Can You Detect the Audio Deep fake?',
      name: 'canYouDetecttheAudioDeepfake',
      desc: '',
      args: [],
    );
  }

  /// `Challenge the AI and test your skills!?`
  String get challengetheAIandtestyourskills {
    return Intl.message(
      'Challenge the AI and test your skills!?',
      name: 'challengetheAIandtestyourskills',
      desc: '',
      args: [],
    );
  }

  /// `Start the Challenge`
  String get starttheChallenge {
    return Intl.message(
      'Start the Challenge',
      name: 'starttheChallenge',
      desc: '',
      args: [],
    );
  }

  /// `Score: {score}/{totalRounds}`
  String scoreText(Object score, Object totalRounds) {
    return Intl.message(
      'Score: $score/$totalRounds',
      name: 'scoreText',
      desc: '',
      args: [score, totalRounds],
    );
  }

  /// `Round {currentRound} of {totalRounds}`
  String roundText(Object currentRound, Object totalRounds) {
    return Intl.message(
      'Round $currentRound of $totalRounds',
      name: 'roundText',
      desc: '',
      args: [currentRound, totalRounds],
    );
  }

  /// `Can you identify if this audio is real or fake?`
  String get canyouidentifyifthisaudioisrealorfake {
    return Intl.message(
      'Can you identify if this audio is real or fake?',
      name: 'canyouidentifyifthisaudioisrealorfake',
      desc: '',
      args: [],
    );
  }

  /// `Real`
  String get realButton {
    return Intl.message(
      'Real',
      name: 'realButton',
      desc: '',
      args: [],
    );
  }

  /// `Fake`
  String get fakeButton {
    return Intl.message(
      'Fake',
      name: 'fakeButton',
      desc: '',
      args: [],
    );
  }

  /// `Restart Game`
  String get restartGame {
    return Intl.message(
      'Restart Game',
      name: 'restartGame',
      desc: '',
      args: [],
    );
  }

  /// `Correct!`
  String get correctFeedback {
    return Intl.message(
      'Correct!',
      name: 'correctFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect!`
  String get incorrectFeedback {
    return Intl.message(
      'Incorrect!',
      name: 'incorrectFeedback',
      desc: '',
      args: [],
    );
  }

  /// `Ahmed Abu Zaid`
  String get aboZaid {
    return Intl.message(
      'Ahmed Abu Zaid',
      name: 'aboZaid',
      desc: '',
      args: [],
    );
  }

  /// `Eldah7i7 (Ahmed Ghadnour)`
  String get elda7i7 {
    return Intl.message(
      'Eldah7i7 (Ahmed Ghadnour)',
      name: 'elda7i7',
      desc: '',
      args: [],
    );
  }

  /// `El Gayar`
  String get elGayar {
    return Intl.message(
      'El Gayar',
      name: 'elGayar',
      desc: '',
      args: [],
    );
  }

  /// `Lamis El-Hadidy`
  String get lamis {
    return Intl.message(
      'Lamis El-Hadidy',
      name: 'lamis',
      desc: '',
      args: [],
    );
  }

  /// `Mona El-Shazly`
  String get mona {
    return Intl.message(
      'Mona El-Shazly',
      name: 'mona',
      desc: '',
      args: [],
    );
  }

  /// `Mohamed Ramadan`
  String get ramadan {
    return Intl.message(
      'Mohamed Ramadan',
      name: 'ramadan',
      desc: '',
      args: [],
    );
  }

  /// `Marawan Sery`
  String get sery {
    return Intl.message(
      'Marawan Sery',
      name: 'sery',
      desc: '',
      args: [],
    );
  }

  /// `Abo Hafeza (Akram Hossney)`
  String get aboHafeeza {
    return Intl.message(
      'Abo Hafeza (Akram Hossney)',
      name: 'aboHafeeza',
      desc: '',
      args: [],
    );
  }

  /// `Osta Abdo`
  String get osta {
    return Intl.message(
      'Osta Abdo',
      name: 'osta',
      desc: '',
      args: [],
    );
  }

  /// `Abo Treka`
  String get aboTreka {
    return Intl.message(
      'Abo Treka',
      name: 'aboTreka',
      desc: '',
      args: [],
    );
  }

  /// `Upload New or the same Audio again to convert it`
  String get uploadAgian {
    return Intl.message(
      'Upload New or the same Audio again to convert it',
      name: 'uploadAgian',
      desc: '',
      args: [],
    );
  }

  /// `Please Wait, the AI is processing your audio, this may take a few minutes`
  String get wait {
    return Intl.message(
      'Please Wait, the AI is processing your audio, this may take a few minutes',
      name: 'wait',
      desc: '',
      args: [],
    );
  }

  /// `Upload File, Problem occurred with Model , Please try again`
  String get uploadFile {
    return Intl.message(
      'Upload File, Problem occurred with Model , Please try again',
      name: 'uploadFile',
      desc: '',
      args: [],
    );
  }

  /// `No Internet Connection, Please check your internet connection`
  String get noInternet {
    return Intl.message(
      'No Internet Connection, Please check your internet connection',
      name: 'noInternet',
      desc: '',
      args: [],
    );
  }

  /// `Please check your email or password`
  String get checkEmailPassword {
    return Intl.message(
      'Please check your email or password',
      name: 'checkEmailPassword',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get wrong {
    return Intl.message(
      'Something went wrong',
      name: 'wrong',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get emailRequired {
    return Intl.message(
      'Email is required',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get passwordRequired {
    return Intl.message(
      'Password is required',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address`
  String get emailValid {
    return Intl.message(
      'Please enter a valid email address',
      name: 'emailValid',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters long`
  String get passwordValid {
    return Intl.message(
      'Password must be at least 8 characters long',
      name: 'passwordValid',
      desc: '',
      args: [],
    );
  }

  /// `Password must have at least one special character (@#$%^&+=)`
  String get passwordLimit {
    return Intl.message(
      'Password must have at least one special character (@#\$%^&+=)',
      name: 'passwordLimit',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
