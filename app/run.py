from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route("/healthz")
def healthz():
    env_name = os.getenv("ENV_NAME", "local")
    return jsonify(status="ok", service="app", env=env_name), 200

@app.route("/")
def root():
    return "ok\n", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)