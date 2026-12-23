from pathlib import Path
from urllib.parse import urljoin
import subprocess, requests, pymupdf4llm
from bs4 import BeautifulSoup
from google import genai

URL = "https://www.imio.pw.edu.pl/index.php/pl/studia/dyplomowanie"
soup = BeautifulSoup(requests.get(URL).content, "html.parser")
href = next(a["href"] for a in soup.find_all("a", href=True) if ".pdf" in a["href"].lower() and ("inżyniersk" in a.text.lower() or "inzyniersk" in a["href"].lower()))
Path("pytania.pdf").write_bytes(requests.get(urljoin(URL, href)).content)
pytania_md = pymupdf4llm.to_markdown("pytania.pdf")
Path("pytania.md").write_text(pytania_md, encoding="utf-8")

client = genai.Client()
odp = client.models.generate_content(
    model="gemini-helium",
    contents=f"Odpowiedz dokładnie po polsku w Markdownie (wzory w LaTeX między $ lub $$ bez spacji przy $) na poniższe pytania:\n\n{pytania_md}",
).text
Path("odpowiedzi.md").write_text(odp, encoding="utf-8")
subprocess.run(["pandoc", "odpowiedzi.md", "-o", "odpowiedzi.pdf", "--pdf-engine=xelatex", "-f", "markdown+tex_math_single_backslash"], check=True)