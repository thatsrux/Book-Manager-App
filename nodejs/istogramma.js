let s = "Peppe seNza spazi \n neanche gli accapo";
let counter = {};
s = s.toUpperCase();
s.replace(" ",'');
s = s.replace('\n','');

for(let i = 0; i < s.length; i++)
{
    if(counter[s[i]] === undefined)
        counter[s[i]] = 1;
    else
        counter[s[i]] = counter[s[i]] + 1;
}

console.log(counter);

/* for(let i = 0; i < s.length; i++)
{
    console.log(`${i} e-simo carattere della stringa ${s[i]}`);
    console.log(i + ' i-esimo carattere della stringa ' + s[i]);
} */