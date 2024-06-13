class Napoli {
    constructor(x, y){
        this.x = x;
        this.y = y;
    }

    printatk(){
        console.log("Kvara osi politano");
    }
    somma(){
        return this.x + this.y;
    }
}

let p = new Napoli(2,3);
p.printatk();
console.log(p.somma());
fetch("https://google.com")
    .then(response => {
        if(!response.ok)
            throw new Error("Errore");
        return response.json();
    })
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error("errore: ", error);
    })