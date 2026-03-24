const express = require("express");
const path = require("path");
const bodyParser = require("body-parser");
const { Pool } = require("pg");

const app = express();
const PORT = 3000;



const pool = new Pool({
  user: "suhanireddy",       // your postgres username
  host: "localhost",
  database: "energyflow",
  password: "", 
  port: 5431,
});

pool.connect()
  .then(() => console.log("✅ DB connected"))
  .catch(err => console.error("❌ DB connection error:", err));

/* ---------------- MIDDLEWARE ---------------- */

app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, "public"))); // CSS, JS, images

/* ---------------- ROUTES ---------------- */
app.use(express.json()); 

app.get("/", (req, res) => {
  res.redirect("/index.html");
});



app.post("/register", async (req, res) => {
  const { name, email, password } = req.body;

  try {
    await pool.query(
      "INSERT INTO users (name, email, password) VALUES ($1, $2, $3)",
      [name, email, password]
    );

    res.redirect("/login.html?msg=Registered%20successfully");

  } catch (err) {
    res.redirect("/login.html?msg=Email%20already%20exists");
  }
});



app.post("/login", async (req, res) => {
  const { email, password } = req.body;

  try {
    const result = await pool.query(
      "SELECT * FROM users WHERE email=$1 AND password=$2",
      [email, password]
    );

    if (result.rows.length > 0) {
      res.redirect("/welcome.html");   // next page after login
    } else {
      res.redirect("/login.html?msg=Invalid%20email%20or%20password");
    }

  } catch (err) {
    res.redirect("/login.html?msg=Server%20error");
  }
});
app.post("/onboarding", async (req, res) => {
  const { email, name, energy, personality, workstyle, mood, activities, daily_goal } = req.body;

  try {
    await pool.query(
      "INSERT INTO onboarding(email, name, energy, personality, workstyle, mood, activities, daily_goal) VALUES ($1, $2, $3, $4, $5, $6, $7, $8)",
      [email, name, energy, personality, workstyle, mood, activities, daily_goal]
    );

    res.status(201).send("Onboarding data saved");
  } catch (err) {
    console.error("Error saving onboarding data:", err);
    res.status(500).send("Server error");
  }
});

app.listen(PORT, () => {
  console.log(`🚀 Server running → http://localhost:${PORT}`);
});
