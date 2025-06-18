from flask import Flask, request, jsonify
import os
import torch
import numpy as np
import librosa
import soundfile as sf
from transformers import Wav2Vec2Processor, Wav2Vec2ForSequenceClassification
from torch.nn import functional as F
import tempfile
import logging
from flask_cors import CORS


app = Flask(__name__)
CORS(app)

# Device configuration
device = torch.device('cpu')


processor = Wav2Vec2Processor.from_pretrained("facebook/wav2vec2-base-960h", use_auth_token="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")

wav2vec_model = Wav2Vec2ForSequenceClassification.from_pretrained(
    "facebook/wav2vec2-base", num_labels=2, attention_dropout=0.1, hidden_dropout=0.1
)
# Path Nour
# D:\\Graduation Project AI models\\Detection model\\best_wav2vec_model (1).pth
#emad #/home/mohamed/Downloads/Detection model/best_wav2vec_model (1).pth
#Daktara Path
#D:\\Detection model\\Detection model\\best_wav2vec_model (1).pth   
wav2vec_model.load_state_dict(torch.load("D:\\Graduation Project AI models\\Detection model\\best_wav2vec_model (1).pth", map_location=device))
wav2vec_model.to(device)
wav2vec_model.eval()

# Define CNN model class
class SEBlock(torch.nn.Module):
    def __init__(self, channels, reduction=16):
        super(SEBlock, self).__init__()
        self.avg_pool = torch.nn.AdaptiveAvgPool2d(1)
        self.fc = torch.nn.Sequential(
            torch.nn.Linear(channels, channels // reduction, bias=False),
            torch.nn.ReLU(inplace=True),
            torch.nn.Linear(channels // reduction, channels, bias=False),
            torch.nn.Sigmoid()
        )

    def forward(self, x):
        b, c, _, _ = x.size()
        y = self.avg_pool(x).view(b, c)
        y = self.fc(y).view(b, c, 1, 1)
        return x * y.expand_as(x)

class CNNModel(torch.nn.Module):
    def __init__(self, num_classes=2, n_mfcc=40):
        super(CNNModel, self).__init__()
        self.conv1 = torch.nn.Conv2d(1, 32, kernel_size=(3, 3), stride=(1, 1), padding=(1, 1))
        self.se1 = SEBlock(32)
        self.gn1 = torch.nn.GroupNorm(8, 32)
        self.pool1 = torch.nn.MaxPool2d(kernel_size=(2, 2))

        self.conv2 = torch.nn.Conv2d(32, 64, kernel_size=(3, 3), stride=(1, 1), padding=(1, 1))
        self.se2 = SEBlock(64)
        self.gn2 = torch.nn.GroupNorm(8, 64)
        self.pool2 = torch.nn.MaxPool2d(kernel_size=(2, 2))

        self.conv3 = torch.nn.Conv2d(64, 128, kernel_size=(3, 3), stride=(1, 1), padding=(1, 1))
        self.se3 = SEBlock(128)
        self.gn3 = torch.nn.GroupNorm(8, 128)
        self.pool3 = torch.nn.MaxPool2d(kernel_size=(2, 2))

        self.dropout = torch.nn.Dropout(0.5)
        self.fc1 = torch.nn.Linear(128 * 5 * 62, 256)
        self.gn4 = torch.nn.GroupNorm(8, 256)
        self.fc2 = torch.nn.Linear(256, num_classes)

    def forward(self, x):
        x = self.pool1(F.mish(self.gn1(self.se1(self.conv1(x)))))
        x = self.pool2(F.mish(self.gn2(self.se2(self.conv2(x)))))
        x = self.pool3(F.mish(self.gn3(self.se3(self.conv3(x)))))
        x = x.view(x.size(0), -1)
        x = self.dropout(x)
        x = F.mish(self.gn4(self.fc1(x)))
        x = self.dropout(x)
        x = self.fc2(x)
        return x

# Path Nour
# D:\\Graduation Project AI models\\Detection model\\best_cnn_model (1).pth

# Daktara Path
#D:\\Detection model\\Detection model\\best_cnn_model (1).pth
#emad
#/home/mohamed/Downloads/Detection model/best_cnn_model (1).pth
# Load CNN model
cnn_model = CNNModel(num_classes=2)
cnn_model.load_state_dict(torch.load("D:\\Graduation Project AI models\\Detection model\\best_cnn_model (1).pth", map_location=device))
cnn_model.to(device)
cnn_model.eval()

# Preprocess function
def preprocess_audio(file_path, processor, n_mfcc=40):
    if file_path.endswith(".flac"):
        data, sr = sf.read(file_path)
        wav_file_path = file_path.replace(".flac", ".wav")
        sf.write(wav_file_path, data, sr)
        file_path = wav_file_path

    waveform, sr = librosa.load(file_path, sr=16000)
    waveform = waveform.astype(np.float32)
    waveform = waveform / np.max(np.abs(waveform) + 1e-9)

    wav2vec_inputs = processor(waveform, sampling_rate=16000, return_tensors="pt", padding=True)

    mfcc = librosa.feature.mfcc(y=waveform, sr=16000, n_mfcc=n_mfcc)
    mfcc = librosa.power_to_db(mfcc, ref=np.max)
    max_len = 500
    if mfcc.shape[1] < max_len:
        mfcc = np.pad(mfcc, pad_width=((0, 0), (0, max_len - mfcc.shape[1])), mode='constant')
    else:
        mfcc = mfcc[:, :max_len]
    mfcc_tensor = torch.tensor(mfcc, dtype=torch.float).unsqueeze(0).unsqueeze(0)

    return wav2vec_inputs, mfcc_tensor

# Inference function
def perform_inference(file_path):
    wav2vec_inputs, mfcc_tensor = preprocess_audio(file_path, processor)
    wav2vec_inputs = {k: v.to(device) for k, v in wav2vec_inputs.items()}
    mfcc_tensor = mfcc_tensor.to(device)

    with torch.no_grad():
        wav2vec_outputs = wav2vec_model(**wav2vec_inputs)
        wav2vec_probs = torch.softmax(wav2vec_outputs.logits, dim=1)[:, 1].cpu().numpy()

    with torch.no_grad():
        cnn_outputs = cnn_model(mfcc_tensor)
        cnn_probs = torch.softmax(cnn_outputs, dim=1)[:, 1].cpu().numpy()

    combined_prob = (wav2vec_probs + cnn_probs) / 2
    combined_pred = int(combined_prob > 0.5)
    label_map = {0: 'Real', 1: 'Fake'}
    prediction_label = label_map[combined_pred]
    confidence_score = combined_prob[0]

    return prediction_label, confidence_score

# Route for prediction
@app.route('/predict', methods=['POST'])
def predict():
    if 'audio' not in request.files:
        return jsonify({"error": "No audio file provided"}), 400

    audio_file = request.files['audio']
    if audio_file.filename == '':
        return jsonify({"error": "No selected file"}), 400

    tmp_file = None
    try:
        # Create a temporary file
        tmp_file = tempfile.NamedTemporaryFile(delete=False)
        tmp_file.close()  # Close the file to allow re-opening later

        # Save the audio file
        audio_file.save(tmp_file.name)

        # Perform inference
        prediction_label, confidence_score = perform_inference(tmp_file.name)

        # Convert confidence_score to a native Python float
        confidence_score = float(confidence_score)

        return jsonify({"prediction": prediction_label, "confidence_score": confidence_score})

    except Exception as e:
        logging.error(f"Error during inference: {e}")
        return jsonify({"error": str(e)}), 500

    finally:
        # Ensure the temp file is deleted
        if tmp_file and os.path.exists(tmp_file.name):
            os.remove(tmp_file.name)

if __name__ == '__main__':
    app.run(debug=False, host='0.0.0.0', port=5000)
