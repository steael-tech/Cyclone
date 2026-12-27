
(function () {
const I = {
en:{
subtitle:'Interactive demo · Garmin epix (Gen 2) 47 mm',
main:'Main screen',aod:'Dimmed screen',wrist:'Show on wrist',screen:'Show screen only',
caption:
 'Demo visualization. The time is your current local time; weather and sensor values are examples.',
watchLang:'Watch face language',units:'Units',size:'Screen size',time:'Time format',
metric:'Metric — °C, m/s, mmHg',us:'United States — °F, mph, inHg',
uk:'United Kingdom — °C, mph, hPa',
wind:'Wind speed',direction:'Wind comes from',weather:'Weather',temp:'Temperature',
pressure:'Pressure',trend:'Pressure trend',battery:'Battery',heart:'Heart rate',
clear:'Clear',partly:'Partly cloudy',cloudy:'Cloudy',rain:'Rain',snow:'Snow',storm:'Thunderstorm',
falling:'Falling',steady:'Steady',rising:'Rising',
notify:'New notification',clearNotify:'Clear notifications',missing:'Simulate unavailable data',
reset:'Reset demo',
back:'← Back to the Epix Ocean repository',
open:'Long press: on the watch, this opens ',heartRate:'heart rate',notifications:'notifications',
weatherSection:'weather',pressureSection:'pressure',batterySection:'battery',calendar:'calendar',
hint:'Press and hold an area of the main screen to see its shortcut.',
loadError:'Unable to load the watch face. Reload the page to try again.',
author:'Author: Roman (steael-tech), Kazakhstan',
},
fr:{
subtitle:'Démonstration interactive · Garmin epix (Gen 2) 47 mm',
main:'Écran principal',aod:'Écran atténué',wrist:'Afficher au poignet',
screen:'Afficher uniquement l’écran',
caption:
 'Visualisation de démonstration. L’heure affichée est votre heure locale ; les données météo et les mesures sont des exemples.',
watchLang:'Langue du cadran',units:'Unités',size:'Taille de l’écran',time:'Format de l’heure',
metric:'Métrique — °C, m/s, mmHg',us:'États-Unis — °F, mph, inHg',uk:'Royaume-Uni — °C, mph, hPa',
wind:'Vitesse du vent',direction:'Direction d’où vient le vent',weather:'Météo',temp:'Température',
pressure:'Pression',trend:'Tendance de la pression',battery:'Batterie',heart:'Fréquence cardiaque',
clear:'Dégagé',partly:'Partiellement nuageux',cloudy:'Nuageux',rain:'Pluie',snow:'Neige',
storm:'Orage',
falling:'En baisse',steady:'Stable',rising:'En hausse',
notify:'Nouvelle notification',clearNotify:'Effacer les notifications',
missing:'Simuler des données indisponibles',reset:'Réinitialiser',
back:'← Retour au dépôt Epix Ocean',
open:'Appui long : sur la montre, cette zone ouvre ',heartRate:'la fréquence cardiaque',
notifications:'les notifications',
weatherSection:'la météo',pressureSection:'la pression',batterySection:'la batterie',
calendar:'le calendrier',
hint:'Maintenez le doigt sur une zone de l’écran principal pour découvrir son raccourci.',
loadError:'Impossible de charger le cadran. Rechargez la page pour réessayer.',
author:'Auteur : Roman (steael-tech), Kazakhstan',
},
de:{
subtitle:'Interaktive Demo · Garmin epix (Gen 2) 47 mm',
main:'Hauptansicht',aod:'Abgedunkelte Ansicht',wrist:'Am Handgelenk zeigen',
screen:'Nur Display zeigen',
caption:
 'Demonstrationsvisualisierung. Angezeigt wird Ihre aktuelle Ortszeit; Wetter- und Sensorwerte sind Beispiele.',
watchLang:'Sprache des Zifferblatts',units:'Einheiten',size:'Displaygröße',time:'Zeitformat',
metric:'Metrisch — °C, m/s, mmHg',us:'USA — °F, mph, inHg',
uk:'Vereinigtes Königreich — °C, mph, hPa',
wind:'Windgeschwindigkeit',direction:'Wind kommt aus',weather:'Wetter',temp:'Temperatur',
pressure:'Luftdruck',trend:'Luftdrucktrend',battery:'Akku',heart:'Herzfrequenz',
clear:'Klar',partly:'Teilweise bewölkt',cloudy:'Bewölkt',rain:'Regen',snow:'Schnee',
storm:'Gewitter',
falling:'Fallend',steady:'Gleichbleibend',rising:'Steigend',
notify:'Neue Benachrichtigung',clearNotify:'Benachrichtigungen löschen',
missing:'Fehlende Daten simulieren',reset:'Demo zurücksetzen',
back:'← Zurück zum Epix-Ocean-Repository',
open:'Langes Drücken: Auf der Uhr öffnet dieser Bereich ',heartRate:'die Herzfrequenz',
notifications:'die Benachrichtigungen',
weatherSection:'das Wetter',pressureSection:'den Luftdruck',batterySection:'den Akku',
calendar:'den Kalender',
hint:'Halten Sie einen Bereich der Hauptansicht gedrückt, um die zugehörige Verknüpfung zu sehen.',
loadError:'Das Zifferblatt konnte nicht geladen werden. Laden Sie die Seite neu.',
author:'Autor: Roman (steael-tech), Kasachstan',
},
es:{
subtitle:'Demostración interactiva · Garmin epix (Gen 2) 47 mm',
main:'Pantalla principal',aod:'Pantalla atenuada',wrist:'Mostrar en la muñeca',
screen:'Mostrar solo la pantalla',
caption:
 'Visualización de demostración. La hora es tu hora local actual; los datos meteorológicos y de los sensores son ejemplos.',
watchLang:'Idioma de la esfera',units:'Unidades',size:'Tamaño de pantalla',time:'Formato de hora',
metric:'Métrico — °C, m/s, mmHg',us:'Estados Unidos — °F, mph, inHg',
uk:'Reino Unido — °C, mph, hPa',
wind:'Velocidad del viento',direction:'Dirección de donde viene el viento',weather:'Tiempo',
temp:'Temperatura',
pressure:'Presión',trend:'Tendencia de la presión',battery:'Batería',heart:'Frecuencia cardíaca',
clear:'Despejado',partly:'Parcialmente nublado',cloudy:'Nublado',rain:'Lluvia',snow:'Nieve',
storm:'Tormenta',
falling:'Bajando',steady:'Estable',rising:'Subiendo',
notify:'Nueva notificación',clearNotify:'Borrar notificaciones',
missing:'Simular datos no disponibles',reset:'Restablecer demo',
back:'← Volver al repositorio de Epix Ocean',
open:'Pulsación larga: en el reloj, esta zona abre ',heartRate:'la frecuencia cardíaca',
notifications:'las notificaciones',
weatherSection:'el tiempo',pressureSection:'la presión',batterySection:'la batería',
calendar:'el calendario',
hint:'Mantén pulsada una zona de la pantalla principal para ver su acceso directo.',
loadError:'No se pudo cargar la esfera. Recarga la página para volver a intentarlo.',
author:'Autor: Roman (steael-tech), Kazajistán',
},
ru:{
subtitle:'Интерактивная демонстрация · Garmin epix (Gen 2) 47 мм',
main:'Основной экран',aod:'Затемнённый экран',wrist:'Показать на руке',
screen:'Показать только экран',
caption:
 'Демонстрационная визуализация. Показано ваше текущее местное время; погода и показания датчиков приведены для примера.',
watchLang:'Язык циферблата',units:'Единицы измерения',size:'Размер экрана',time:'Формат времени',
metric:'Метрические — °C, м/с, мм рт. ст.',us:'США — °F, миль/ч, дюймы рт. ст.',
uk:'Великобритания — °C, миль/ч, гПа',
wind:'Скорость ветра',direction:'Откуда дует ветер',weather:'Погода',temp:'Температура',
pressure:'Давление',trend:'Изменение давления',battery:'Заряд батареи',heart:'Пульс',
clear:'Ясно',partly:'Переменная облачность',cloudy:'Облачно',rain:'Дождь',snow:'Снег',storm:'Гроза',
falling:'Падает',steady:'Без изменений',rising:'Растёт',
notify:'Новое уведомление',clearNotify:'Скрыть уведомления',missing:'Показать отсутствие данных',
reset:'Сбросить демо',
back:'← Назад в репозиторий Epix Ocean',
open:'Долгое нажатие: на часах эта область открывает ',heartRate:'пульс',
notifications:'уведомления',
weatherSection:'погоду',pressureSection:'давление',batterySection:'заряд батареи',
calendar:'календарь',
hint:'Нажмите и удерживайте область основного экрана, чтобы узнать, какой раздел она открывает.',
loadError:'Не удалось загрузить циферблат. Обновите страницу и попробуйте снова.',
author:'Автор: Роман (steael-tech), Казахстан',
}
};
const $ = id => document.getElementById(id);
const map = {en:'eng',fr:'fre',de:'deu',es:'spa',ru:'rus'};
const names = {en:'English',fr:'Français',de:'Deutsch',es:'Español',ru:'Русский'};
const params = new URLSearchParams(location.search);
let ui = I[params.get('lang')] ? params.get('lang') : 'en';
let plain = false, ready = false;
const defaults = () => ({
 size:416,lang:map[ui],units:'metric',aod:false,h24:true,
 wind:5,bearing:300,weather:'partly',temp:18,pressure:760,delta:-3,
 battery:80,heart:72,notifications:0,missing:false
});
let state = defaults();

function sync() {
 $('lang').value=state.lang; $('units').value=state.units; $('size').value=state.size;
 $('time').value=state.h24?'24':'12';
 const controls=['wind','bearing','weather','temp','pressure','battery','heart'];
 for(const k of controls) $(k).value=state[k];
 $('trend').value=state.delta; $('missing').checked=state.missing;
}
function translate() {
 const t=I[ui];
 document.documentElement.lang=ui;
 document.querySelectorAll('[data-t]').forEach(el=>el.textContent=t[el.dataset.t]);
 for(const k of ['metric','us','uk']) {
   $('units').querySelector('option[value="'+k+'"]').textContent=t[k];
 }
 for(const k of ['clear','partly','cloudy','rain','snow','storm'])
   $('weather').querySelector('option[value="'+k+'"]').textContent=t[k];
 [...$('trend').options].forEach((o,i)=>o.textContent=[t.falling,t.steady,t.rising][i]);
 $('uiLang').replaceChildren(...Object.keys(I).map(k=>{
   const b=document.createElement('button');
   b.textContent=names[k];
   b.setAttribute('aria-pressed',String(k===ui));
   b.onclick=()=>{ui=k;state.lang=map[k];sync();translate();
     const u=new URL(location.href);
     u.searchParams.set('lang',k);
     history.replaceState(null,'',u);
     draw();
   };
   return b;
 }));
 $('message').textContent=t.hint;
 const pages={
   en:'README.md',fr:'README.fr.md',de:'README.de.md',es:'README.es.md',ru:'README.ru.md'
 };
 const repository='https://github.com/steael-tech/EpixOcean/blob/main/';
 document.querySelector('footer a').href=repository+pages[ui];
}
function draw() {
 const T=window.EPIX_DATA.thresholds, s=window.EPIX_DATA.strings[state.lang];
 $('mainMode').setAttribute('aria-pressed',String(!state.aod));
 $('aodMode').setAttribute('aria-pressed',String(state.aod));
 $('view').textContent=plain?I[ui].wrist:I[ui].screen;
 $('stage').classList.toggle('plain',plain);
 $('windOut').textContent=state.units==='metric'
   ? state.wind+' '+s.UnitMs : Math.round(state.wind*T.units.mphPerMs)+' '+s.UnitMph;
 $('bearingOut').textContent=state.bearing+'°';
 $('tempOut').textContent=state.units==='us'
   ? Math.round(state.temp*T.units.fahrenheitScale+T.units.fahrenheitOffset)+' °F'
   : state.temp+' °C';
 const pa=state.pressure*T.pressure.paPerMmHg;
 $('pressureOut').textContent=state.units==='us'?(pa/T.units.paPerInHg).toFixed(2)+' inHg'
   :state.units==='uk'?Math.round(pa/T.units.paPerHpa)+' hPa'
   :state.pressure+(ui==='ru'?' мм рт. ст.':' mmHg');
 $('batteryOut').textContent=state.battery+'%';
 $('heartOut').textContent=state.heart;
 if(ready) window.EpixDemo.render($('watch'),state);
}
for(const k of ['wind','bearing','temp','pressure','battery','heart'])
 $(k).addEventListener('input',e=>{state[k]=Number(e.target.value);draw();});
$('lang').onchange=e=>{state.lang=e.target.value;draw();};
$('units').onchange=e=>{state.units=e.target.value;draw();};
$('size').onchange=e=>{state.size=Number(e.target.value);draw();};
$('time').onchange=e=>{state.h24=e.target.value==='24';draw();};
$('weather').onchange=e=>{state.weather=e.target.value;draw();};
$('trend').onchange=e=>{state.delta=Number(e.target.value);draw();};
$('missing').onchange=e=>{state.missing=e.target.checked;draw();};
$('mainMode').onclick=()=>{state.aod=false;draw();};
$('aodMode').onclick=()=>{state.aod=true;draw();};
$('view').onclick=()=>{plain=!plain;draw();};
$('notify').onclick=()=>{
 const limit=window.EPIX_DATA.thresholds.notifications.maxDisplay+1;
 state.notifications=state.notifications>=limit?1:state.notifications+1;
 draw();
};
$('clearNotify').onclick=()=>{state.notifications=0;draw();};
$('reset').onclick=()=>{state=defaults();sync();draw();};

let timer=null;
const watch=$('watch');
function cancel(){clearTimeout(timer);timer=null;}
watch.addEventListener('pointerdown',e=>{
 cancel();
 if(state.aod)return;
 const r=watch.getBoundingClientRect(),x=(e.clientX-r.left)/r.width,y=(e.clientY-r.top)/r.height;
 const L=window.EPIX_DATA.layout;
 const hit=a=>x>=a[0]&&y>=a[1]&&x<=a[0]+a[2]&&y<=a[1]+a[3];
 timer=setTimeout(()=>{
   let target=null;
   if(y>L.columns.dividerY&&x<L.columns.verticalX[0]&&Math.hypot(x-.5,y-.5)<=L.ring.innerRadius)
     target=state.notifications?'notifications':'heartRate';
   else if(hit(L.columns.weatherHit))target='weatherSection';
   else if(hit(L.columns.pressureHit))target='pressureSection';
   else if(hit(L.status.batteryHit))target='batterySection';
   else if(hit(L.status.dateHit))target='calendar';
   if(target){
     $('message').textContent=I[ui].open+I[ui][target];
     if(target==='notifications'){state.notifications=0;draw();}
   }
 },600);
});
for(const ev of ['pointerup','pointerleave','pointercancel'])watch.addEventListener(ev,cancel);
watch.addEventListener('contextmenu',e=>e.preventDefault());

sync();translate();draw();
window.EpixDemo.load().then(()=>{
 ready=true;
 draw();
 setInterval(draw,250);
}).catch(()=>{
 $('message').textContent=I[ui].loadError;
});
})();
