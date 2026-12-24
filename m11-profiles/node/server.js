import express from "express";
import { slug, MIN_LENGTH, MAX_LENGTH } from "./slug.js";

const app = express();
const port = Number(process.env.PORT ?? 8080);

app.use(express.static("public"));

app.get("/api/slug", (req, res) => {
  const { url } = req.query;
  const length = Number(req.query.length ?? 7);
  if (!url) {
    return res.status(400).json({ error: "the url query parameter is required" });
  }
  if (!Number.isInteger(length) || length < MIN_LENGTH || length > MAX_LENGTH) {
    return res.status(400).json({ error: "length must be a number between 4 and 9" });
  }
  res.json({ url, code: slug(url, length), length, runtime: "node" });
});

app.listen(port, () => console.log(`SnipLink (Node.js) listening on port ${port}`));
