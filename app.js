'use strict';
const menu=document.querySelector('#menu'),links=document.querySelector('#links'),mobile=matchMedia('(max-width:800px)');
function sync(){links.hidden=mobile.matches;menu.setAttribute('aria-expanded',String(!links.hidden));}
sync();mobile.addEventListener('change',sync);menu.addEventListener('click',()=>{links.hidden=!links.hidden;menu.setAttribute('aria-expanded',String(!links.hidden));});links.addEventListener('click',e=>{if(mobile.matches&&e.target.matches('a'))sync();});
const money=new Intl.NumberFormat('en-IN',{style:'currency',currency:'INR'});
function bind(id,calc){const f=document.getElementById(id);const run=()=>{if(!f.checkValidity())return;const d=new FormData(f);const n=k=>Number(d.get(k));f.querySelector('output').textContent=calc(n);};f.addEventListener('submit',e=>{e.preventDefault();run();});f.addEventListener('input',()=>{f.querySelector('output').textContent='';});run();}
bind('roas',n=>{const s=n('spend'),r=n('revenue'),o=n('orders');return 'ROAS: '+(r/s).toFixed(2)+'×\nCPA: '+money.format(s/o)+'\nRevenue per conversion: '+money.format(r/o);});
bind('margin',n=>'Break-even ROAS: '+(100/n('margin')).toFixed(2)+'×');