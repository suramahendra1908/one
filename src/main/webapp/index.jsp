<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bazaar Basket</title>
<style>
:root{--bg:#f3f6f4;--card:#fff;--ink:#14281f;--mute:#5b6e65;--line:#d5e0da;--brand:#0b6b4a;--on:#fff;--pop:#ffc43d}
@media(prefers-color-scheme:dark){:root{--bg:#0f1a15;--card:#17261f;--ink:#e6f0ea;--mute:#9db1a7;--line:#2b4036;--brand:#5fd3a6;--on:#08251a;color-scheme:dark}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 system-ui,sans-serif}
header{position:sticky;top:0;background:var(--bg);border-bottom:1px solid var(--line);display:flex;gap:12px;flex-wrap:wrap;align-items:center;padding:12px 16px}
h1{font-size:1.5rem;margin:0;margin-right:auto}
input,select,button{font:inherit;color:inherit;background:var(--card);border:1px solid var(--line);border-radius:8px;padding:8px 12px}
button{cursor:pointer}
.primary{background:var(--brand);color:var(--on);border-color:var(--brand);font-weight:600}
:focus-visible{outline:3px solid var(--pop);outline-offset:2px}
main{max-width:1000px;margin:auto;padding:16px}
#grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(180px,1fr));gap:14px}
.item{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:12px;display:flex;flex-direction:column;gap:6px}
.pic{font-size:64px;text-align:center;background:var(--bg);border-radius:8px;padding:12px}
.item button{margin-top:auto}
small{color:var(--mute)}
dialog{background:var(--card);color:var(--ink);border:1px solid var(--line);border-radius:12px;width:min(420px,94vw);max-height:85vh}
.row{display:flex;gap:8px;align-items:center;justify-content:space-between;margin:10px 0}
.row span:first-child{flex:1}
form input{width:100%;margin-bottom:8px}
</style>
</head>
<body>
<header>
  <h1>Bazaar Basket</h1>
  <input id="q" type="search" placeholder="Search products" aria-label="Search products">
  <select id="cat" aria-label="Category"></select>
  <button class="primary" id="open">Cart (<span id="count">0</span>)</button>
</header>
<main><div id="grid"></div></main>
<dialog id="dlg" aria-label="Cart"><div id="body"></div><button id="close">Close</button></dialog>
<script>
const products=[
 [1,"Headphones","Electronics",1499,"🎧"],[2,"Smart watch","Electronics",2499,"⌚"],
 [3,"Running shoes","Fashion",1999,"👟"],[4,"Backpack","Fashion",999,"🎒"],
 [5,"Sunglasses","Fashion",599,"🕶️"],[6,"Coffee mug","Home",249,"☕"],
 [7,"Desk lamp","Home",799,"💡"],[8,"Notebook set","Home",199,"📓"]
].map(([id,name,cat,price,icon])=>({id,name,cat,price,icon}));
const $=id=>document.getElementById(id);
const money=n=>"₹"+n.toLocaleString("en-IN");
let cart={};
try{cart=JSON.parse(localStorage.getItem("cart"))||{}}catch(e){}

["All",...new Set(products.map(p=>p.cat))].forEach(c=>$("cat").add(new Option(c)));

function showGrid(){
  const q=$("q").value.trim().toLowerCase(),c=$("cat").value;
  const list=products.filter(p=>(c==="All"||p.cat===c)&&p.name.toLowerCase().includes(q));
  $("grid").innerHTML=list.map(p=>`<div class="item"><div class="pic">${p.icon}</div>
    <b>${p.name}</b><small>${p.cat}</small><span>${money(p.price)}</span>
    <button class="primary" data-add="${p.id}">Add to cart</button></div>`).join("")
    ||"<p>No products match. Try another word or category.</p>";
}
function save(){
  try{localStorage.setItem("cart",JSON.stringify(cart))}catch(e){}
  $("count").textContent=Object.values(cart).reduce((a,b)=>a+b,0);
}
const total=()=>products.reduce((s,p)=>s+p.price*(cart[p.id]||0),0);
function showCart(){
  const rows=products.filter(p=>cart[p.id]).map(p=>`<div class="row"><span>${p.icon} ${p.name}<br><small>${money(p.price)}</small></span>
    <button data-dec="${p.id}" aria-label="Remove one">−</button>${cart[p.id]}<button data-add="${p.id}" aria-label="Add one">+</button></div>`).join("");
  $("body").innerHTML="<h2>Your cart</h2>"+(rows?rows+`<h3>Total: ${money(total())}</h3>
    <form id="order"><input required placeholder="Full name" aria-label="Full name">
    <input required placeholder="Address" aria-label="Address">
    <input required pattern="[0-9]{10}" inputmode="numeric" placeholder="10-digit phone" aria-label="Phone">
    <p><small>Demo only: no payment is taken and nothing is sent.</small></p>
    <button class="primary">Place order</button></form>`:"<p>Your cart is empty. Add a product to get started.</p>");
}
document.addEventListener("click",e=>{
  const {add,dec}=e.target.dataset;
  if(add)cart[add]=(cart[add]||0)+1;
  else if(dec){if(--cart[dec]<1)delete cart[dec]}
  else return;
  save();
  if($("dlg").open)showCart();
});
document.addEventListener("submit",e=>{
  e.preventDefault();
  const t=total();cart={};save();
  $("body").innerHTML=`<h2>Order placed</h2><p>Your demo order of ${money(t)} is confirmed.</p>`;
});
$("open").onclick=()=>{showCart();$("dlg").showModal()};
$("close").onclick=()=>$("dlg").close();
$("q").oninput=$("cat").onchange=showGrid;
showGrid();save();
</script>
</body>
</html>
