import http from "http";
import fs from "fs";
import colors from "colors";
import dayjs from "dayjs";

const server = http.createServer((req, res) => {
  if (req.url === "/") {
    let html = fs.readFileSync("./index.html", "utf-8");
    res.writeHead(200, { "Content-type": "text/html" });
    res.end(html);
    console.log(colors.green(`[${dayjs().format()}] GET /`));
    // return
  } else if (req.url === "/contacto") {
    let html = fs.readFileSync("./contacto.html", "utf-8");
    res.writeHead(200, { "Content-type": "text/html" });
    res.end(html);
    console.log(colors.green(`[${dayjs().format()}] GET /`));
    //return
  } else if (req.url === "/nosotros") {
    let html = fs.readFileSync("./nosotros.html", "utf-8");
    res.writeHead(200, { "Content-type": "text/html" });
    res.end(html);
    console.log(colors.green(`[${dayjs().format()}] GET /`));
    // return
  } else {
    res.writeHead(404, { "Content-type": "text/plain" });
    res.end("404 Not Found");
    //return
  }
});

server.listen(3000, () => {
  console.log(colors.cyan("Servidor ejecutandose en el puerto 3000"));
});
