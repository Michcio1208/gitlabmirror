from pathlib import Path
from urllib.parse import urljoin
import subprocess, requests, pymupdf4llm
from bs4 import BeautifulSoup
from google import genai

URL = "https://www.imio.pw.edu.pl/index.php/pl/studia/dyplomowanie"
soup = BeautifulSoup(requests.get(URL).content, "html.parser")
href = soup.find("a", string="pytania na egzamin dyplomowy inżynierski")["href"]
Path("pytania.pdf").write_bytes(requests.get(urljoin(URL, href)).content)
pytania_md = pymupdf4llm.to_markdown("pytania.pdf")
Path("pytania.md").write_text(pytania_md, encoding="utf-8")

client = genai.Client()
odp = client.models.generate_content(
    model="gemini-helium",
    contents=f"Odpowiedz dokładnie po polsku w Markdownie (wzory w LaTeX między $ lub $$ bez spacji przy $) na poniższe pytania:\n\n{pytania_md}",
).text
Path("odpowiedzi.md").write_text(odp, encoding="utf-8")
subprocess.run(["pandoc", "odpowiedzi.md", "-s", "-o", "odpowiedzi.tex", "-f", "markdown+tex_math_single_backslash"], check=True)
subprocess.run(["xelatex", "-interaction=nonstopmode", "odpowiedzi.tex"])