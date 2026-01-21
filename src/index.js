const express = require("express");
const connectDB = require("./db");
const usersRouter = require("./routes/users");

const app = express();

app.use(express.json());

connectDB();

app.use("/users", usersRouter);

app.get("/", (req, res) => {
  res.send("Secure CRUD API running (MongoDB)");
});

const PORT = 5000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
