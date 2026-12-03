<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no">
<title>Daily Lucky Wheel - Voice Chat ET</title>
<style>
*{box-sizing:border-box;margin:0;padding:0;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,sans-serif}
body{background:radial-gradient(circle at top,#2e1065,#0f0722);color:#fff;min-height:100vh;display:flex;flex-direction:column;align-items:center;padding:16px}
.top{width:100%;max-width:420px;display:flex;justify-content:space-between;align-items:center;margin-bottom:14px}
.back{background:rgba(255,255,255,.15);color:#fff;border:1px solid rgba(255,255,255,.3);border-radius:12px;padding:6px 12px;font-weight:800;font-size:12px;text-decoration:none}
h1{color:#ffd700;font-size:22px;letter-spacing:.5px;margin-bottom:14px;text-shadow:0 2px 10px rgba(255,215,0,.4)}
.stats{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;width:100%;max-width:380px;margin-bottom:18px}
.box{background:rgba(255,255,255,.08);border:1.5px solid #f59e0b;border-radius:14px;padding:8px;text-align:center}
.box span{font-size:10px;color:#fcd34d;display:block}
.box b{font-size:16px;color:#fff}
.wheel-wrap{position:relative;width:290px;height:290px;margin:10px auto 22px}
.ptr{position:absolute;top:-14px;left:50%;transform:translateX(-50%);width:0;height:0;border-left:14px solid transparent;border-right:14px solid transparent;border-top:26px solid #ff4d8d;z-index:20;filter:drop-shadow(0 3px 6px rgba(0,0,0,.5))}
canvas{width:290px;height:290px;border-radius:50%;border:6px solid #ffd700;box-shadow:0 0 28px rgba(255,215,0,.45);transition:transform 4s cubic-bezier(.17,.67,.12,.99)}
.hub{position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);width:54px;height:54px;border-radius:50%;background:#1e1b4b;border:3px solid #ffd700;color:#ffd700;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:13px;z-index:10}
.spin-btn{width:100%;max-width:300px;padding:15px;border:none;border-radius:30px;background:linear-gradient(90deg,#ff6b00,#ff9500);color:#fff;font-weight:900;font-size:16px;cursor:pointer;box-shadow:0 6px 20px rgba(255,107,0,.45)}
.spin-btn:disabled{opacity:.6;cursor:not-allowed}
.msg{margin-top:14px;font-size:13px;color:#4ade80;font-weight:700;text-align:center;min-height:20px}
</style>
</head>
<body>
<div class="top"><a href="/" class="back">&lt; Back to App</a><span id="bal" style="font-size:12px;font-weight:800;color:#ffd700">Coins: 0</span></div>
<h1>DAILY LUCKY WHEEL</h1>
<div class="stats">
  <div class="box"><span>PRIZE</span><b id="p-val">...</b></div>
  <div class="box"><span>MULTIPLIER</span><b id="m-val">?x</b></div>
  <div class="box"><span>TOTAL</span><b id="t-val">...</b></div>
</div>
<div class="wheel-wrap">
  <div class="ptr"></div>
  <canvas id="whl" width="300" height="300"></canvas>
  <div class="hub">VIP</div>
</div>
<button id="btn" class="spin-btn">SPIN WHEEL (100 COINS)</button>
<div id="msg" class="msg">Spin with 100 Coins &amp; win up to 10x Multiplier!</div>

<script>
var slices=[
  {t:"25 C",v:25,c:"#10b981"},
  {t:"500 C",v:500,c:"#facc15"},
  {t:"10 C",v:10,c:"#f43f5e"},
  {t:"50 C",v:50,c:"#8b5cf6"},
  {t:"15 C",v:15,c:"#0ea5e9"},
  {t:"100 C",v:100,c:"#f97316"},
  {t:"20 C",v:20,c:"#ef4444"},
  {t:"200 C",v:200,c:"#7c3aed"}
];
var cv=document.getElementById("whl"),ctx=cv.getContext("2d"),deg=0,busy=false;
function getCoins(){return Number(localStorage.getItem("vc_coins")||"0");}
function setCoins(v){localStorage.setItem("vc_coins",String(v));document.getElementById("bal").textContent="Coins: "+v.toLocaleString();}
setCoins(getCoins());

function draw(){
  var arc=(Math.PI*2)/slices.length;
  for(var i=0;i<slices.length;i++){
    var a=i*arc-Math.PI/2;
    ctx.beginPath();ctx.moveTo(150,150);ctx.arc(150,150,148,a,a+arc);ctx.fillStyle=slices[i].c;ctx.fill();ctx.strokeStyle="#fff";ctx.lineWidth=2;ctx.stroke();
    ctx.save();ctx.translate(150,150);ctx.rotate(a+arc/2);ctx.fillStyle="#fff";ctx.font="bold 16px sans-serif";ctx.fillText(slices[i].t,72,6);ctx.restore();
  }
}
draw();

document.getElementById("btn").onclick=function(){
  if(busy)return;
  var cur=getCoins();
  if(cur<100){
    alert("Insufficient Coins (0 Balance)! Please Recharge via USDT/USD or Official Agency first.");
    location.href="/";
    return;
  }
  busy=true;
  setCoins(cur-100);
  var idx=Math.floor(Math.random()*slices.length);
  var mult=[1,2,3,5,10][Math.floor(Math.random()*5)];
  var sliceDeg=360/slices.length;
  var target=360-(idx*sliceDeg + sliceDeg/2);
  deg+=1800 + target - (deg%360);
  cv.style.transform="rotate("+deg+"deg)";
  document.getElementById("msg").textContent="Spinning...";
  setTimeout(function(){
    var prize=slices[idx].v,total=prize*mult;
    setCoins(getCoins()+total);
    document.getElementById("p-val").textContent=prize+" C";
    document.getElementById("m-val").textContent=mult+"x";
    document.getElementById("t-val").textContent=total+" C";
    document.getElementById("msg").textContent="Won "+prize+" C x "+mult+" = "+total+" Coins!";
    busy=false;
  },4100);
};
</script>
</body>
</html>
