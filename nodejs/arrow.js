const plus1 = x => x + 1;
//console.log(plus1(2));

let a = [];
a.push(1,2,3);
a.reverse();
a.dist = function() {
    let p1 = this[0];
    let p2 = this[1];
    let a = p1 - p2;
    return a;
}
console.log(a.dist());