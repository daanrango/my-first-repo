from flask import Flask, jsonify
import socket

app = Flask(__name__)


@app.get("/")
def home():
    return jsonify({
        "message": "Hola mundo desde Python",
        "hostname": socket.gethostname()
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=3000)