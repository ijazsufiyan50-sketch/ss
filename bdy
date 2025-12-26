<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Happy Birthday My Love ❤️</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
body{
  margin:0;
  font-family:'Segoe UI',sans-serif;
  background:linear-gradient(135deg,#ff9a9e,#fad0c4);
  color:white;
  text-align:center;
  overflow:hidden;
}
.page{
  display:none;
  min-height:100vh;
  padding:60px 20px;
  flex-direction:column;
  justify-content:center;
}
.page.active{display:flex;}
h1{font-size:3em;text-shadow:0 0 20px rgba(255,255,255,0.8);}
.gf-name{
  font-size:3.5em;
  animation:heartbeat 1.5s infinite, glow 2s infinite alternate;
}
@keyframes heartbeat{0%,100%{transform:scale(1);}50%{transform:scale(1.15);}}
@keyframes glow{from{text-shadow:0 0 10px #fff;}to{text-shadow:0 0 30px #ff69b4;}}
p{
  max-width:900px;
  margin:auto;
  font-size:1.15em;
  line-height:1.9;
}
button{
  margin-top:30px;
  padding:15px 35px;
  border:none;
  border-radius:30px;
  font-size:1.1em;
  background:#ff5fa2;
  color:white;
  cursor:pointer;
}
.gallery{
  display:flex;
  justify-content:center;
  gap:20px;
  flex-wrap:wrap;
}
.gallery img{
  width:250px;
  border-radius:25px;
  box-shadow:0 15px 30px rgba(0,0,0,0.4);
}
.heart{
  position:fixed;
  bottom:-20px;
  font-size:24px;
  animation:floatUp 6s linear infinite;
}
@keyframes floatUp{from{transform:translateY(0);opacity:1;}to{transform:translateY(-100vh);opacity:0;}}
#lockScreen,#popup,#proposal{
  position:fixed;inset:0;
  background:rgba(0,0,0,0.85);
  display:flex;flex-direction:column;
  justify-content:center;align-items:center;
  z-index:9999;
}
#popup,#proposal{display:none;}
.box{
  background:white;color:#ff5fa2;
  padding:40px;border-radius:30px;
  max-width:450px;
}
input{
  padding:12px;border-radius:20px;
  border:none;margin-top:15px;text-align:center;
}
</style>
</head>

<body>

<!-- PASSWORD -->
<div id="lockScreen">
  <h1>🔐 Only For My Baby</h1>
  <input type="password" id="pass" placeholder="Password">
  <button onclick="unlock()">Unlock ❤️</button>
</div>

<!-- MUSIC -->
<audio autoplay loop>
  <source src="https://cdn.pixabay.com/download/audio/2022/03/15/audio_29c5cfa3c1.mp3">
</audio>

<!-- PAGE 1 -->
<div class="page active">
  <h1>Happy Birthday 🎂</h1>
  <h1 class="gf-name">YOUR LOVE NAME</h1>
  <button onclick="next()">Next ➡️</button>
</div>

<!-- PAGE 2 -->
<div class="page">
  <h1>My Feelings 💖</h1>
  <p>
  Mera bachaaa, meri jaaaan, mera dil, mera sukoon, mera sab kuch ❤️  
  tum meri zindagi ka wo hissa ho jo bina kahe sab samajh jata hai.
  </p>
  <button onclick="next()">Next ➡️</button>
</div>

<!-- PAGE 3 -->
<div class="page">
  <h1>Bubu & Dudu 🐻</h1>
  <div class="gallery">
    <img src="https://i.pinimg.com/564x/0c/9b/90/0c9b90a2e0b41a4f2c8c3f1f3f4a4b3f.jpg">
    <img src="https://i.pinimg.com/564x/7f/7b/6a/7f7b6a4b91d93dc7d56c7d8e9b2d6f7c.jpg">
    <img src="https://i.pinimg.com/564x/21/3f/7b/213f7b4a2d6a4a9b1b2c3d4e5f6a7b8c.jpg">
  </div>
  <button onclick="next()">Next ➡️</button>
</div>

<!-- PAGE 4 -->
<div class="page">
  <h1>Beloved Message 💌</h1>
  <p>
Happy happy happy birthday to you meri jaan ❤️  
Allah kare ye tumhara sab se happiest birthday ho mere sath In Sha Allah.  
Allah tumhein hamesha khush rakhe, tumhari har muraad poori ho 🌸  
Tum meri zindagi ka wo haseen lamha ho jisko main hamesha thamay rakhna chahta hoon.
  </p>
  <button onclick="next()">Next ➡️</button>
</div>

<!-- PAGE 5 -->
<div class="page">
  <h1>More From My Heart 💞</h1>
  <p>
You are the prettiest, caring, humble, gorgeous, romantic & beautiful girl for me.  
Tum meri duniya ho, mera sakoon ho, meri Angry Bird ho 🐦❤️  
Main hamesha tumhare sath rahoon ga, har mushkil, har khushi mein.
  </p>
  <button onclick="next()">Next ➡️</button>
</div>

<!-- PAGE 6 -->
<div class="page">
  <h1>One Last Thing 🎁</h1>
  <p>
Ye choti si mehnat maine apni jaan ke liye code likh kar ki hai.  
Please isay qabool kar lo meri Bubu 🥹❤️
  </p>
  <button onclick="showPopup()">Final Surprise</button>
</div>

<!-- PAGE 7 -->
<div class="page">
  <h1>Forever 💖</h1>
  <p>
Happy Birthday meri duniya 🌍❤️  
Main tumse bepanah mohabbat karta hoon.
  </p>
</div>

<!-- POPUP -->
<div id="popup">
  <div class="box">
    <h2>💖 Surprise 💖</h2>
    <p>Ab aakhri sawaal meri jaan…</p>
    <button onclick="openProposal()">Next 💍</button>
  </div>
</div>

<!-- PROPOSAL -->
<div id="proposal">
  <div class="box">
    <h2>💍 Will You Marry Me?</h2>
    <p>Tum meri zindagi banogi?</p>
    <button onclick="alert('She said YES ❤️')">YES ❤️</button>
  </div>
</div>

<script>
let current=0;
const pages=document.querySelectorAll('.page');
function next(){
  pages[current].classList.remove('active');
  current++;
  pages[current].classList.add('active');
}
function unlock(){
  if(pass.value==="myjaan"){lockScreen.style.display="none";}
  else alert("Wrong password 💔");
}
function showPopup(){popup.style.display="flex";}
function openProposal(){popup.style.display="none";proposal.style.display="flex";}
setInterval(()=>{
  const h=document.createElement("div");
  h.className="heart";h.innerHTML="❤️";
  h.style.left=Math.random()*100+"vw";
  document.body.appendChild(h);
  setTimeout(()=>h.remove(),6000);
},300);
</script>

</body>
</html>
