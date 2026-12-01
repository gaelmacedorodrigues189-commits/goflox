const $=id=>document.getElementById(id);function tick(){$('clock').textContent=new Date().toLocaleTimeString('pt-BR',{hour:'2-digit',minute:'2-digit'})}tick();setInterval(tick,1000);
function show(title,txt){$('title').textContent=title;$('output').textContent=txt;$('window').hidden=false}
$('term').onclick=()=>show('Terminal GOFLOX','GOFLOX Shell de demonstração. Digite help.');
$('files').onclick=()=>show('Arquivos','O gerenciador de arquivos será implementado em uma etapa futura.');
$('settings').onclick=()=>show('Configurações','Painel de configurações em desenvolvimento.');
$('about').onclick=()=>show('Sobre','GOFLOX OS — independente, x86_64, kernel C++ e interface web experimental.');
$('close').onclick=()=>{$('window').hidden=true};
$('form').onsubmit=e=>{e.preventDefault();let c=$('cmd').value.trim(),r={'help':'Comandos: help, about, version, date, clear','about':'GOFLOX OS independente x86_64.','version':'GOFLOX OS DEV 0.2','date':new Date().toLocaleString('pt-BR'),'clear':''}[c]??'Comando não reconhecido. Digite help.';if(c==='clear')$('output').textContent='';else $('output').textContent+='\n> '+c+'\n'+r;$('cmd').value=''};
