from flask import Flask, request, jsonify, send_file
import os
os.environ["COQUI_TOS_AGREED"] = "1"
# Added By Nour 
##############
# import torch
# from TTS.tts.configs.xtts_config import XttsConfig
# from TTS.tts.models.xtts import XttsAudioConfig
# import torch.serialization

# torch.serialization.add_safe_globals([XttsConfig, XttsAudioConfig])

# import torch

# _original_load = torch.load

# def custom_load(*args, **kwargs):
#     kwargs["weights_only"] = False
#     return _original_load(*args, **kwargs)

# torch.load = custom_load
#################
from TTS.api import TTS
from pathlib import Path
import re
import os
from flask_cors import CORS


app = Flask(__name__)
CORS(app)

# Character-specific voice models (Replace paths with actual reference audio files)


#Path By Nour 
# D:\\TTS Model Audios\\eldok
# C:\Users\mmema\Downloads\eldok\eldok
pathVarable = "D:\\eldok\\eldok" #! change the path 
CHARACTER_VOICES = {
    1: {"name": "Anwar El Sadat", "reference_audio_dir": pathVarable},
    2: {"name": "Amr Adeeb", "reference_audio_dir": pathVarable},
    3: {"name": "Medhat Shalaby", "reference_audio_dir": pathVarable},
    4: {"name": "Ibrahim", "reference_audio_dir": pathVarable}
}
#Paths By Nour:
# D:\\TTS Model Audios\\processed_audio (El Sadat)
# D:\\TTS Model Audios\\eldok (Amr Adeeb)
# D:\\TTS Model Audios\\medhat shalaby
# D:\\TTS Model Audios\\ibrahim_faiq


#Path Emad
# C:\\Users\\mmema\\Downloads\\eldok\\eldok (Amr Adeeb)
# pathVarable = "C:\\Users\\mmema\\Downloads\\eldok\\eldok" #! change the path 
CHARACTER_VOICES = {
    1: {"name": "Anwar El Sadat", "reference_audio_dir": "D:\\TTS Model Audios\\processed_audio"},
    2: {"name": "Amr Adeeb", "reference_audio_dir": "D:\\TTS Model Audios\\eldok"},
    3: {"name": "Medhat Shalaby", "reference_audio_dir": "D:\\TTS Model Audios\\medhat shalaby"},
    4: {"name": "Ibrahim", "reference_audio_dir": "D:\\TTS Model Audios\\ibrahim_faiq"}
>>>>>>> b2f5ab633887d55b109d512472b5241c5e1c4afa
}

MODEL_NAME = "tts_models/multilingual/multi-dataset/xtts_v2"
LANGUAGE = "ar"
OUTPUT_PATH = "D:\\output.wav"

# Initialize TTS model
tts = TTS(model_name=MODEL_NAME, gpu=False)

def get_reference_audio(character_id):
    """Retrieve and sort WAV files for the selected character."""
    if character_id not in CHARACTER_VOICES:
        raise ValueError("Invalid character ID")

    ref_dir = Path(CHARACTER_VOICES[character_id]["reference_audio_dir"])
    
    if not ref_dir.is_dir():
        raise FileNotFoundError(f"Reference audio directory {ref_dir} not found")

    wav_files = list(ref_dir.glob("*.wav"))
    if not wav_files:
        raise ValueError(f"No WAV files found in {ref_dir}")

    # Sort files naturally
    def natural_sort_key(file_path):
        filename = file_path.name
        return [int(text) if text.isdigit() else text.lower() 
                for text in re.split(r'(\d+)', filename)]
    
    return sorted(wav_files, key=natural_sort_key)

@app.route("/generate_audio", methods=["POST"])
def generate_audio():
    """API endpoint to generate speech for a specific character."""
    try:
        data = request.json
        text = data.get("text", "").strip()
        character_id = data.get("character_id")

        if not text:
            return jsonify({"error": "Text cannot be empty"}), 400
        if not character_id or character_id not in CHARACTER_VOICES:
            return jsonify({"error": "Invalid character selected"}), 400

        text = text  


        reference_files = get_reference_audio(character_id)
        if not reference_files:
            return jsonify({"error": "No reference audio found"}), 500

        tts.tts_to_file(
            text=text,
            speaker_wav=[str(file) for file in reference_files],
            language=LANGUAGE,
            file_path=OUTPUT_PATH,
            temperature=0.3,
            length_penalty=1.3,
            split_sentences=False,
            enable_text_splitting=False
        )

        return send_file(OUTPUT_PATH, as_attachment=True)

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == "__main__":
    app.run(debug=False)  # Set debug to False to prevent auto-restart

