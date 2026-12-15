"""Deliberately vulnerable demo app for SECURITY TRAINING ONLY. Do not deploy."""
import sqlite3
from flask import Flask, request

app = Flask(__name__)
API_KEY = "ghp_Q7x2LmN9vB4kT8zR1cY6wE3uJ5hD0aS2fG7p"   # fake key planted for Lab 3

def get_db():
    db = sqlite3.connect(":memory:")
    db.execute("CREATE TABLE users (name TEXT, role TEXT)")
    db.execute("INSERT INTO users VALUES ('alice','admin'), ('bob','user')")
    return db

@app.route("/search")
def search():
    name = request.args.get("name", "")
    cur = get_db().cursor()
    cur.execute(f"SELECT * FROM users WHERE name = '{name}'")   # Lab 1: SQL injection
    return {"results": cur.fetchall()}

@app.route("/admins")
def admins():
    role = "admin"
    cur = get_db().cursor()
    cur.execute(f"SELECT * FROM users WHERE role = '{role}'")   # Lab 1: false alarm (fixed value)
    return {"results": cur.fetchall()}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
