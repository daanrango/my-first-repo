from flask import Flask


app = Flask(__name__)


@app.get("/")
def home():
    return "Hola mundo desde Python"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=3000)
