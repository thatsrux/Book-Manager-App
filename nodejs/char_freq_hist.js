const fs = require('node:fs');

fs.readFile('ulysses.txt', 'utf8', (err, data) => {
  if (err) {
    console.error(err);
    return;
  }
  console.log(data);
});