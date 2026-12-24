const form = document.getElementById("shorten-form");
const input = document.getElementById("url");
const result = document.getElementById("result");
const recent = document.getElementById("recent");

function row(link) {
  const tr = document.createElement("tr");
  const short = document.createElement("a");
  short.href = link.shortUrl;
  short.textContent = link.code;
  const cells = [short, link.url, String(link.clicks)];
  for (const value of cells) {
    const td = document.createElement("td");
    if (value instanceof Node) td.append(value); else td.textContent = value;
    tr.append(td);
  }
  return tr;
}

async function loadRecent() {
  const res = await fetch("/api/links?limit=10");
  const links = await res.json();
  recent.replaceChildren(...links.map(row));
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  const res = await fetch("/api/links", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ url: input.value }),
  });
  const body = await res.json();
  result.textContent = res.ok ? `Short link: ${body.shortUrl}` : `Error: ${body.error}`;
  if (res.ok) {
    input.value = "";
    loadRecent();
  }
});

loadRecent();
