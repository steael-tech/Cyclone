(function () {
  const I = window.CYCLONE_DEMO_LOCALES;
  const $ = id => document.getElementById(id);
  const CFG=window.CYCLONE_DATA.demo, F=CFG.format;
  const map=Object.fromEntries(Object.entries(CFG.languages).map(([k,v])=>[k,v.watch]));
  const names=Object.fromEntries(Object.entries(CFG.languages).map(([k,v])=>[k,v.name]));
  const params = new URLSearchParams(location.search);
  const requested=params.get('lang');
  let ui=Object.prototype.hasOwnProperty.call(CFG.languages,requested)
    ? requested : CFG.defaultLanguage;
  let plain = false, ready = false;
  const defaultUnits=lang=>{
    const D=window.CYCLONE_DATA;
    return D.thresholds.units.sets[D.strings[lang].DefaultMetricUnits].key;
  };
  const defaults=()=>({
    ...CFG.defaults,size:window.CYCLONE_DATA.referenceSize,
    lang:map[ui],units:defaultUnits(map[ui])
  });

  function fillSelect(id,entries){
    $(id).replaceChildren(...entries.map(([value,label])=>{
      const option=document.createElement('option');
      option.value=String(value);
      option.textContent=label;
      return option;
    }));
  }
  fillSelect('lang',Object.entries(CFG.watchLanguages));
  fillSelect('size',CFG.screens.map(screen=>[screen.size,screen.label]));
  fillSelect('time',CFG.timeFormats.map(format=>[format.value,format.label]));
  fillSelect('units',CFG.units.map(unit=>[unit,F.empty]));
  fillSelect('weather',CFG.weather.map(weather=>[weather,F.empty]));
  const time24=String(CFG.timeFormats[0].value);
  const time12=String(CFG.timeFormats[1].value);
  for(const [id,range] of Object.entries(CFG.ranges)){
    for(const [attribute,value] of Object.entries(range))
      $(id).setAttribute(attribute,String(value));
  }
  fillSelect('trend',CFG.trendValues.map(value=>[value,F.empty]));
  let state = defaults();

  function sync() {
    $('lang').value=state.lang; $('units').value=state.units; $('size').value=state.size;
    $('time').value=state.h24?time24:time12;
    const controls=CFG.controls;
    for(const k of controls) $(k).value=state[k];
    $('trend').value=state.delta; $('missing').checked=state.missing;
  }
  function translate() {
    const t=I[ui];
    document.documentElement.lang=ui;
    document.querySelectorAll('[data-t]').forEach(el=>el.textContent=t[el.dataset.t]);
    for(const id of ['units','weather']) {
      for(const option of $(id).options) option.textContent=t[option.value];
    }
    [...$('trend').options].forEach((o,i)=>o.textContent=t[CFG.trends[i]]);
    $('uiLang').replaceChildren(...Object.keys(I).map(k=>{
      const b=document.createElement('button');
      b.textContent=names[k];
      b.setAttribute('aria-pressed',String(k===ui));
      b.onclick=()=>{ui=k;state.lang=map[k];state.units=defaultUnits(state.lang);sync();translate();
        const u=new URL(location.href);
        u.searchParams.set('lang',k);
        history.replaceState(null,F.empty,u);
        draw();
      };
      return b;
    }));
    $('message').textContent=t.hint;
    document.querySelector('footer a').href=CFG.repository+CFG.languages[ui].readme;
  }
  function draw() {
    const T=window.CYCLONE_DATA.thresholds, s=window.CYCLONE_DATA.strings[state.lang];
    const screen=CFG.screens.find(item=>item.size===state.size);
    const language=CFG.languages[ui];
    const millimeters=language.millimeters||F.millimeters;
    const model=screen.model+s.Space+millimeters;
    $('subtitle').textContent=
      I[ui].subtitle.replace(F.modelPlaceholder,()=>model);
    $('mainMode').setAttribute('aria-pressed',String(!state.aod));
    $('aodMode').setAttribute('aria-pressed',String(state.aod));
    $('view').textContent=plain?I[ui].wrist:I[ui].screen;
    $('stage').classList.toggle('plain',plain);
    const spec=Object.values(T.units.sets).find(item=>item.key===state.units)
      ||T.units.sets[s.DefaultMetricUnits];
    $('windOut').textContent=Math.round(state.wind*spec.windScale)+s.Space+s[spec.windString];
    $('bearingOut').textContent=state.bearing+s.DegreeSign;
    $('tempOut').textContent=spec.fahrenheit
      ? Math.round(state.temp*T.units.fahrenheitScale+T.units.fahrenheitOffset)
        +s.Space+s.DegreeSign+CFG.temperatureUnits.us
      : state.temp+s.Space+s.DegreeSign+CFG.temperatureUnits.metric;
    const pa=state.pressure*T.pressure.paPerMmHg;
    const rawPress=pa/spec.pressurePa;
    const pressureValue=spec.pressureScale>1
      ? rawPress.toFixed(CFG.pressureDecimals) : Math.round(rawPress);
    const localPress=language.pressureUnits&&language.pressureUnits[spec.pressureUnit];
    const pressureUnit=localPress||spec.pressureUnit;
    $('pressureOut').textContent=pressureValue+s.Space+pressureUnit;
    $('batteryOut').textContent=state.battery+s.PercentSign;
    $('heartOut').textContent=state.heart;
    if(ready) window.CycloneDemo.render($('watch'),state);
  }
  for(const k of CFG.numericControls)
    $(k).addEventListener('input',e=>{state[k]=Number(e.target.value);draw();});
  $('lang').onchange=e=>{state.lang=e.target.value;draw();};
  $('units').onchange=e=>{state.units=e.target.value;draw();};
  $('size').onchange=e=>{state.size=Number(e.target.value);draw();};
  $('time').onchange=e=>{state.h24=e.target.value===time24;draw();};
  $('weather').onchange=e=>{state.weather=e.target.value;draw();};
  $('trend').onchange=e=>{state.delta=Number(e.target.value);draw();};
  $('missing').onchange=e=>{state.missing=e.target.checked;draw();};
  $('mainMode').onclick=()=>{state.aod=false;draw();};
  $('aodMode').onclick=()=>{state.aod=true;draw();};
  $('view').onclick=()=>{plain=!plain;draw();};
  $('notify').onclick=()=>{
    const limit=window.CYCLONE_DATA.thresholds.notifications.maxDisplay+1;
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
    const r=watch.getBoundingClientRect();
    const x=(e.clientX-r.left)/r.width,y=(e.clientY-r.top)/r.height;
    const L=window.CYCLONE_DATA.layout;
    const hit=a=>x>=a[0]&&y>=a[1]&&x<=a[0]+a[2]&&y<=a[1]+a[3];
    timer=setTimeout(()=>{
      let target=null;
      const distance=Math.hypot(x-L.common.centerX,y-L.common.centerY);
      if(y>L.columns.dividerY&&x<L.columns.verticalX[0]&&distance<=L.ring.innerRadius)
        target=state.notifications?'notifications':'heartRate';
      else if(hit(L.columns.weatherHit))target='weatherSection';
      else if(hit(L.columns.pressureHit))target='pressureSection';
      else if(hit(L.status.batteryHit))target='batterySection';
      else if(hit(L.status.dateHit))target='calendar';
      if(target){
        $('message').textContent=I[ui].open+I[ui][target];
        if(target==='notifications'){state.notifications=0;draw();}
      }
    },CFG.longPressMs);
  });
  for(const ev of ['pointerup','pointerleave','pointercancel'])watch.addEventListener(ev,cancel);
  watch.addEventListener('contextmenu',e=>e.preventDefault());

  sync();translate();draw();
  window.CycloneDemo.load().then(()=>{
    ready=true;
    draw();
    setInterval(draw,CFG.refreshMs);
  }).catch(()=>{
    $('message').textContent=I[ui].loadError;
  });
})();
