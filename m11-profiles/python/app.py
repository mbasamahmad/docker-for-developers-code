from flask import Flask, jsonify, request, send_from_directory

from slug import slug

app = Flask(__name__, static_folder="static")


@app.get("/")
def index():
    return send_from_directory("static", "index.html")


@app.get("/api/slug")
def api_slug():
    url = request.args.get("url")
    if not url:
        return jsonify(error="the url query parameter is required"), 400
    try:
        length = int(request.args.get("length", 7))
        code = slug(url, length)
    except ValueError:
        return jsonify(error="length must be a number between 4 and 9"), 400
    return jsonify(url=url, code=code, length=length, runtime="python")
