const domande = [
    {
        id: 1,
        domanda: "Qual è il risultato della seguente addizione?<br>12 + 3.",
        risposte: ["9", "15", "36", "17"],
        rispostaEsatta: "15",
        punti: 1
    },
    {
        id: 2,
        domanda: "Qual è il risultato della seguente sottrazione?<br>38 - 19.",
        risposte: ["19", "27", "29", "9"],
        rispostaEsatta: "19",
        punti: 1
    },
    {
        id: 3,
        domanda: "Qual è il risultato della seguente moltiplicazione?<br>12 * 6.",
        risposte: ["18", "72", "6", "12"],
        rispostaEsatta: "72",
        punti: 2
    },
    {
        id: 4,
        domanda: "Qual è il risultato della seguente divisione?<br>60 / 10.",
        risposte: ["50", "0.6", "6", "67"],
        rispostaEsatta: "6",
        punti: 2
    },
    {
        id: 5,
        domanda: "Qual è il risultato della seguente divisione intera?<br>124 // 10.",
        risposte: ["12", "12.4", "1240", "104"],
        rispostaEsatta: "12",
        punti: 4
    },
];

function impostaDomandaBox(box, n_domanda) {
    box.className = "column";

    const p = document.createElement("p");
    p.className = "row";
    p.textContent = domande[n_domanda].domanda;
    box.append(p);

    const risposteElem = document.createElement("div");
    risposteElem.className = "column";

    let domandaBox;
    domande[n_domanda].risposte.forEach((d)=> {
        const radioBtn = document.createElement("input");
        radioBtn.type = "radio";
        radioBtn.name = String(d.id);
        
        domandaBox = document.createElement("div");
        domandaBox.className = "row";
        domandaBox.append(radioBtn);
        domandaBox.append(d);
        box.append(domandaBox);
    });
    
    box.append(risposteElem);
    document.body.append(box);
}


const container = document.createElement("div");
const domanda1Box = document.createElement("div");
const domanda2Box = document.createElement("div");
const domanda3Box = document.createElement("div");
const domanda4Box = document.createElement("div");
const domanda5Box = document.createElement("div");

impostaDomandaBox(domanda1Box, 0);
impostaDomandaBox(domanda2Box, 1);
impostaDomandaBox(domanda3Box, 2);
impostaDomandaBox(domanda4Box, 3);
impostaDomandaBox(domanda5Box, 4);

container.className = "container";

const valutaBtn = document.createElement("input");
valutaBtn.type = "button";
valutaBtn.innerHTML = "Valuta";
valutaBtn.addEventListener("click", ()=> {
    domande.forEach((d)=> {
        // manca la validazione.
        if (x === d.rispostaEsatta) {
            return;
        }
    });
});

console.log(valutaBtn);
container.append(valutaBtn);
document.body.append(container);
document.body.className = "body";
