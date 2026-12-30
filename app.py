from flask import Flask, jsonify

VERSION = "1.0.2"
app = Flask(__name__)


@app.get("/health")
def health():
    return jsonify(status="ok", version=VERSION)


@app.get("/add/<int:a>/<int:b>")
def add(a, b):
    return jsonify(result=a + b)
