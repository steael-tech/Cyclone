
(function () {
  const D = window.CYCLONE_DATA, L = D.layout, T = D.thresholds, C = D.theme.colors;
  const CFG = D.demo, F = CFG.format, CV = CFG.canvas;
  const FULL = T.time.degreesFullCircle, QUARTER = T.time.degreesQuarter;
  const HALF_CIRCLE = FULL / 2;
  const images = {};
  const cache = new Map();

  function load() {
    const paths = new Set();
    for (const s of Object.values(D.screens)) {
      for (const f of Object.values(s.fonts)) paths.add(f.image);
    }
    return Promise.all([...paths].map(path => new Promise((resolve, reject) => {
      const im = new Image();
      im.onload = () => { images[path] = im; resolve(); };
      im.onerror = reject;
      im.src = path;
    })));
  }

  const col = name => F.colorPrefix + (C[name] || name);
  const two = n => String(n).padStart(CFG.dateTimeDigits, F.padding);
  const round = n => Math.sign(n) * Math.round(Math.abs(n));

  function render(canvas, state, now = new Date()) {
    const S = Number(state.size), screen = D.screens[String(S)];
    if (canvas.width !== S) { canvas.width = S; canvas.height = S; }
    const ctx = canvas.getContext(CV.context);
    const str = D.strings[state.lang] || D.strings[CFG.defaultWatchLanguage];
    const c = S / 2;
    const p = v => Math.round(v * S);
    const X = (a, b) => p(L[a][b]);
    const rect = a => a.map(p);
    const fonts = screen.fonts;
    function font(name) {
      const key = name + F.fontSeparator + state.lang;
      return fonts[key] || fonts[name];
    }
    function width(text, name) {
      const f = font(name);
      return [...text].reduce((sum, ch) => sum + (f.chars[ch] ? f.chars[ch].xadvance : 0), 0);
    }
    function tinted(path, color) {
      const key = path + color;
      if (!cache.has(key)) {
        const im = images[path], cv = document.createElement(CV.element);
        cv.width = im.width; cv.height = im.height;
        const g = cv.getContext(CV.context);
        g.drawImage(im, 0, 0);
        g.globalCompositeOperation = CV.composite;
        g.fillStyle = color;
        g.fillRect(0, 0, cv.width, cv.height);
        cache.set(key, cv);
      }
      return cache.get(key);
    }
    function text(x, y, name, value, color, align = CV.left) {
      const f = font(name), atlas = tinted(f.image, col(color));
      let cursor = x;
      if (align === CV.center) cursor -= Math.trunc(width(value, name) / 2);
      const top = y - Math.trunc(f.lineHeight / 2);
      for (const ch of value) {
        const g = f.chars[ch];
        if (!g) continue;
        if (g.width && g.height) {
          ctx.drawImage(atlas, g.x, g.y, g.width, g.height,
            cursor + g.xoffset, top + g.yoffset, g.width, g.height);
        }
        cursor += g.xadvance;
      }
    }
    const center = (x, y, name, value, color) => text(x, y, name, value, color, CV.center);
    function ink(color) { ctx.fillStyle = ctx.strokeStyle = col(color); }
    function pen(a, b) { ctx.lineWidth = Math.max(1, p(L[a][b])); }
    function circle(x, y, r, fill = true) {
      ctx.beginPath(); ctx.arc(x, y, Math.max(0, r), 0, Math.PI * 2);
      if (fill) ctx.fill(); else ctx.stroke();
    }
    function line(x1, y1, x2, y2) {
      ctx.beginPath(); ctx.moveTo(x1, y1); ctx.lineTo(x2, y2); ctx.stroke();
    }
    function poly(points) {
      ctx.beginPath();
      points.forEach((pt, i) => i ? ctx.lineTo(pt[0], pt[1]) : ctx.moveTo(pt[0], pt[1]));
      ctx.closePath(); ctx.fill();
    }
    const angle = deg => (deg - QUARTER) * Math.PI / HALF_CIRCLE;
    const polar = (a, r) => [c + Math.round(Math.cos(a) * r), c + Math.round(Math.sin(a) * r)];

    const unitSet = Object.values(T.units.sets).find(item => item.key === state.units)
      || T.units.sets[str.DefaultMetricUnits];
    const dateFmt = T.units.dateFormats[unitSet.dateFormat || str.DefaultDateFormat];
    const missing = str.NoData;
    const firstDate = dateFmt.monthFirst ? now.getMonth() + 1 : now.getDate();
    const secondDate = dateFmt.monthFirst ? now.getDate() : now.getMonth() + 1;
    const date = two(firstDate) + str[dateFmt.separatorString] + two(secondDate);
    let hour = now.getHours();
    let hours = two(hour);
    if (!state.h24) {
      hour %= T.time.hoursHalfDay;
      hours = String(hour || T.time.hoursHalfDay);
    }
    const minutes = two(now.getMinutes()), seconds = two(now.getSeconds());
    const period = state.h24 ? F.empty
      : (now.getHours() < T.time.hoursHalfDay ? str.TimeAm : str.TimePm);

    function roundedPressure(v) {
      const value = v * T.pressure.paPerMmHg / unitSet.pressurePa;
      return round(value * unitSet.pressureScale);
    }

    function pressure(v, signed = false) {
      const scale = unitSet.pressureScale;
      const scaled = roundedPressure(v), abs = Math.abs(scaled);
      let result = String(Math.trunc(abs / scale));
      if (scale > 1) result += str.Dot + two(abs % scale);
      if (scaled < 0) return str.MinusSign + result;
      return (signed && scaled > 0 ? str.PlusSign : F.empty) + result;
    }

    function pressureState(delta) {
      const states = T.pressure.states;
      if (delta === null) return states.unknown;
      const scaled = roundedPressure(delta);
      if (scaled > 0) return states.up;
      if (scaled < 0) return states.down;
      return states.flat;
    }

    ctx.setTransform(1, 0, 0, 1, 0, 0);
    ctx.clearRect(0, 0, S, S);
    ctx.save();
    ctx.beginPath(); ctx.arc(c, c, c, 0, Math.PI * 2); ctx.clip();
    ink('black'); ctx.fillRect(0, 0, S, S);
    ctx.lineCap = CV.lineCap; ctx.lineJoin = CV.lineJoin;

    function caption(mode, x, offsetY) {
      const m = L.caption[mode];
      center(x, p(m.y) + offsetY, m.bitmapFont, str.DefaultCaption, m.color);
    }

    if (state.aod) {
      const shifts = L.aod.shiftOffsets, sh = shifts[now.getMinutes() % shifts.length];
      const ox = p(sh[0]), oy = p(sh[1]);
      const value = hours + str.Colon + minutes;
      let tf = 'aodTime';
      for (const candidate of L.aod.timeFonts) {
        tf = candidate;
        const w = width(hours, tf) + width(str.Colon, tf) + width(minutes, tf);
        let cursor = c + ox - Math.trunc(w / 2);
        const cy = X('aod', 'timeY') + oy;
        let fits = true;
        for (const ch of value) {
          for (const pt of L.aod.timeOutlines[ch]) {
            const dx = cursor + Math.round(pt[0] * L.aod.timeFontScales[tf] * S) - c;
            const dy = cy + Math.round(pt[1] * L.aod.timeFontScales[tf] * S) - c;
            if (dx * dx + dy * dy > X('aod', 'timeSafeRadius') ** 2) fits = false;
          }
          cursor += width(ch, tf);
        }
        if (fits) break;
      }
      const hw = width(hours, tf), cw = width(str.Colon, tf), mw = width(minutes, tf);
      const total = hw + cw + mw, start = c + ox - Math.trunc(total / 2);
      const ty = X('aod', 'timeY') + oy;
      caption('aod', c + ox, oy);
      text(start, ty, tf, hours, 'aodWhite');
      text(start + hw, ty, tf, str.Colon, 'aodWhite');
      text(start + hw + cw, ty, tf, minutes, 'aodOrange');
      const hrStr = state.missing ? missing : String(state.heart);
      const pressStr = state.missing ? missing : pressure(state.pressure);
      const infoY = X('aod', 'infoY') + oy;
      if (state.h24) {
        const sep = str.Space + str.AodSep + str.Space;
        const summary = date + sep + hrStr + sep + pressStr;
        center(c + ox, infoY, 'aodInfo', summary, 'aodInfo');
      } else {
        const dot = str.AodSep, gap = X('aod', 'infoSepGap12h'), dw = width(dot, 'aodInfo');
        const parts = [period, date, hrStr, pressStr].map(part => [part, width(part, 'aodInfo')]);
        let total = (parts.length - 1) * (gap + dw + gap);
        for (const [, w] of parts) total += w;
        let cur = c + ox - Math.trunc(total / 2);
        parts.forEach(([part, w], i) => {
          if (i > 0) {
            text(cur, infoY, 'aodInfo', dot, 'aodInfo');
            cur += dw + gap;
          }
          text(cur, infoY, 'aodInfo', part, 'aodInfo');
          cur += w + gap;
        });
      }
      ctx.restore();
      return;
    }

    for (const bg of D.theme.background.circles) {
      ink(bg.color);
      circle(p(D.theme.background.centerX), p(D.theme.background.centerY), p(bg.radius));
    }

    const R = L.ring;
    ink('ring'); pen('common', 'line'); circle(c, c, p(R.innerRadius), false);
    const bearing = state.missing ? null : state.bearing;
    for (let i = 0; i < R.tickCount; i++) {
      const deg = i * FULL / R.tickCount;
      let dist = deg % QUARTER;
      if (dist > QUARTER / 2) dist = QUARTER - dist;
      if (dist < R.cardinalClearanceDeg) continue;
      if (bearing !== null) {
        let wd = Math.abs(deg - bearing);
        if (wd > HALF_CIRCLE) wd = FULL - wd;
        if (wd < R.windTickClearanceDeg) continue;
      }
      const major = i % R.majorEvery === 0, a = angle(deg);
      ink(major ? 'tickMajor' : 'tick');
      pen('ring', major ? 'majorWidth' : 'tickWidth');
      line(...polar(a, p(major ? R.tickMajorInner : R.tickInner)), ...polar(a, p(R.tickOuter)));
    }
    const cardIds = CFG.cardinals;
    cardIds.forEach((id, i) => {
      center(...polar(angle(i * QUARTER), p(R.cardinalRadius)), 'cardinal', str[id],
        i === 0 ? 'orange' : 'cardinal');
    });

    let windColor = T.windStormColor;
    if (state.missing) windColor = T.windMissingColor;
    else {
      const rule = T.wind.find(r => state.wind < r.max);
      if (rule) windColor = rule.color;
    }
    if (bearing !== null) {
      const a = angle(bearing), half = p(R.windHalfWidth);
      const bx = c + Math.cos(a) * p(R.windBaseRadius);
      const by = c + Math.sin(a) * p(R.windBaseRadius);
      const pts = [
        polar(a, p(R.windTipRadius)),
        [Math.round(bx - Math.sin(a) * half), Math.round(by + Math.cos(a) * half)],
        [Math.round(bx + Math.sin(a) * half), Math.round(by - Math.cos(a) * half)]
      ];
      ink(windColor); poly(pts);
      if (state.wind >= T.windRimMinSpeed) {
        ink('white'); pen('ring', 'windRimWidth');
        pts.forEach((pt, i) => line(...pt, ...pts[(i + 1) % pts.length]));
      }
    }
    const sa = angle(now.getSeconds() / T.time.secondsPerMinute * FULL);
    for (const layer of R.secondsMarkerLayers) {
      ink(layer.color); circle(...polar(sa, p(R.secondsRadius)), p(layer.radius));
    }

    const row = X('status', 'rowY');
    const b = rect(L.status.battery), t = rect(L.status.terminal);
    let statusBatteryX = b[0] + b[2] + X('status', 'batteryGap');
    let sepX = X('status', 'separatorX'), statusDateX = X('status', 'dateX');
    let periodX = statusDateX;
    if (!state.h24) {
      const statusGap = X('status', 'gap12h');
      const statusBatt = (state.missing ? missing : String(state.battery)) + str.PercentSign;
      const battW = width(statusBatt, 'md'), dateW = width(date, 'md');
      const periodW = width(period, 'md');
      const totalW = (t[0] + t[2] - b[0]) + statusGap + battW
        + statusGap + statusGap + dateW + statusGap + periodW;
      const shift = (c - Math.trunc(totalW / 2)) - b[0];
      b[0] += shift; t[0] += shift;
      statusBatteryX = t[0] + t[2] + statusGap;
      sepX = statusBatteryX + battW + statusGap;
      statusDateX = sepX + statusGap;
      periodX = statusDateX + dateW + statusGap;
    }
    ink('batteryTrack'); ctx.fillRect(...b); ctx.fillRect(...t);
    let batteryText = missing, batteryColor = T.battery.missingColor;
    if (!state.missing) {
      const pct = state.battery;
      batteryText = String(pct);
      const level = T.battery.levels.find(l => pct <= l.max);
      batteryColor = level.color;
      const fillW = Math.round(b[2] * pct / T.battery.maxPercent);
      if (level.gradient) {
        const G = D.theme.batteryGradient;
        for (let i = 0; i < G.steps; i++) {
          const start = Math.trunc(i * b[2] / G.steps);
          let end = Math.trunc((i + 1) * b[2] / G.steps);
          if (start >= fillW) break;
          end = Math.min(end, fillW);
          const hexDigits = T.colorEncoding.mask.toString(T.colorEncoding.base).length;
          const rgb = [0, hexDigits, hexDigits * 2].map(j => {
            const a = parseInt(C[G.start].slice(j, j + hexDigits), T.colorEncoding.base);
            const z = parseInt(C[G.end].slice(j, j + hexDigits), T.colorEncoding.base);
            return Math.round(a + (z - a) * i / (G.steps - 1));
          });
          ctx.fillStyle = F.rgb.start + rgb.join(F.rgb.separator) + F.rgb.end;
          if (end > start) ctx.fillRect(b[0] + start, b[1], end - start, b[3]);
        }
      } else if (fillW > 0) {
        ink(batteryColor); ctx.fillRect(b[0], b[1], fillW, b[3]);
      }
    }
    ink(batteryColor); pen('status', 'batteryBorder');
    ctx.strokeRect(b[0], b[1], b[2] - 1, b[3] - 1);
    ctx.fillRect(...t);
    text(statusBatteryX, row, 'md', batteryText + str.PercentSign, batteryColor);
    ink('divider'); pen('common', 'line');
    const sepH = X('status', 'separatorHalf');
    line(sepX, row - sepH, sepX, row + sepH);
    text(statusDateX, row, 'md', date, 'date');
    if (!state.h24) text(periodX, row, 'md', period, L.status.periodColor);

    const hw = width(hours, 'time'), cw = width(str.Colon, 'time'), mw = width(minutes, 'time');
    const sw = width(seconds, 'sec'), gap = X('time', 'secondsGap');
    const start = c - Math.trunc((hw + cw + mw + gap + sw) / 2), ty = X('time', 'y');
    caption('main', c, 0);
    text(start, ty, 'time', hours, 'white');
    text(start + hw, ty, 'time', str.Colon, 'colon');
    const mx = start + hw + cw;
    text(mx, ty, 'time', minutes, 'orange');
    const inset = X('time', 'accentInset');
    ink('turquoise');
    ctx.fillRect(mx + inset, X('time', 'accentY'), mw - inset - inset, X('time', 'accentHeight'));
    const sx = start + hw + cw + mw + gap;
    text(sx, ty + X('time', 'secondsOffsetY'), 'sec', seconds, 'turquoise');
    const days = CFG.weekdays;
    center(sx + Math.trunc(sw / 2), X('weekday', 'y'), 'weekday',
      str[F.weekdayPrefix + days[now.getDay()]], L.weekday.color);

    const K = L.columns;
    const left = p(K.dividerLeft), dw = p(K.dividerWidth), dy = p(K.dividerY);
    pen('common', 'line');
    ctx.lineCap = CV.lineCap;
    ctx.lineJoin = CV.lineJoin;
    D.theme.dividerColors.forEach((color, i, arr) => {
      ink(color);
      const startX = left + Math.trunc(i * dw / arr.length);
      const endX = left + Math.trunc((i + 1) * dw / arr.length);
      ctx.fillRect(startX, dy, endX - startX, p(L.common.line));
    });
    ink('divider'); pen('common', 'line');
    ctx.lineCap = CV.lineCap; ctx.lineJoin = CV.lineJoin;
    for (const vx of K.verticalX) line(p(vx), p(K.verticalTop), p(vx), p(K.verticalBottom));

    function icon(name, x, y, scale) {
      const overrides = L.common.iconLineOverrides;
      ctx.lineWidth = Math.max(1, p(overrides[name] ?? L.common.iconLine));
      for (const sh of L.icons[name]) {
        ink(sh[1]);
        const q = i => Math.round(sh[i] * scale);
        if (sh[0] === 'circle') circle(x + q(2), y + q(3), q(4));
        else if (sh[0] === 'line') line(x + q(2), y + q(3), x + q(4), y + q(5));
        else if (sh[0] === 'rect') ctx.fillRect(x + q(2), y + q(3), q(4), q(5));
        else if (sh[0] === 'poly') {
          const pts = [];
          for (let j = 2; j + 1 < sh.length; j += 2) pts.push([x + q(j), y + q(j + 1)]);
          poly(pts);
        }
      }
    }

    const hx = X('heart', 'x');
    let heart = state.missing ? missing : String(state.heart);
    if (state.notifications > 0) {
      icon('envelope', hx, X('heart', 'iconY'), X('heart', 'envelopeSize'));
      heart = state.notifications > T.notifications.maxDisplay
        ? str.Overflow : String(state.notifications);
    } else icon('heart', hx, X('heart', 'iconY'), X('heart', 'iconSize'));
    center(hx, X('heart', 'valueY'), 'lg', heart, 'white');

    const wx = X('weather', 'x');
    let tempText = missing;
    if (!state.missing) {
      icon(state.weather, wx, X('weather', 'iconY'), X('weather', 'iconSize'));
      if (unitSet.fahrenheit) {
        tempText = round(state.temp * T.units.fahrenheitScale + T.units.fahrenheitOffset)
          + str.DegreeSign;
      } else {
        const v = round(state.temp);
        tempText = (v > 0 ? str.PlusSign : '') + v + str.DegreeSign;
      }
    } else center(wx, X('weather', 'iconY'), 'sm', missing, 'label');
    const padding = p(K.padding);
    const available = p(K.verticalX[1]) - p(K.verticalX[0]) - padding - padding;
    center(wx, X('weather', 'valueY'), width(tempText, 'lg') > available ? 'md' : 'lg',
      tempText, 'white');

    const unit = str[unitSet.windString];
    const speed = state.wind * unitSet.windScale;
    const windText = (state.missing ? missing : String(round(speed))) + str.Space + unit;
    let windFont = 'sm';
    const wy = X('weather', 'windY');
    if (!state.missing) {
      const dot = X('weather', 'dotRadius'), dotSpace = dot * 2 + X('weather', 'dotGap');
      let total = dotSpace + width(windText, windFont);
      if (total > available) {
        windFont = 'smCompact';
        total = dotSpace + width(windText, windFont);
      }
      const ws = wx - Math.trunc(total / 2);
      ink(windColor); circle(ws + dot, wy, dot);
      text(ws + dotSpace, wy, windFont, windText, windColor);
    } else {
      if (width(windText, windFont) > available) windFont = 'smCompact';
      center(wx, wy, windFont, windText, windColor);
    }

    const P = L.pressure, cx = p(P.x), hy = p(P.headerY), ah = p(P.arrowHalf);
    const delta = state.missing ? null : state.delta;
    const ps = pressureState(delta);
    if (delta !== null) {
      const head = p(P.arrowHead);
      ink(ps.color); pen('pressure', 'arrowWidth');
      if (ps.direction > 0) {
        line(cx, hy + ah, cx, hy - ah);
        line(cx - head, hy - ah + head, cx, hy - ah);
        line(cx + head, hy - ah + head, cx, hy - ah);
      } else if (ps.direction < 0) {
        line(cx, hy - ah, cx, hy + ah);
        line(cx - head, hy + ah - head, cx, hy + ah);
        line(cx + head, hy + ah - head, cx, hy + ah);
      } else {
        line(cx - ah, hy, cx + ah, hy);
        line(cx + ah - head, hy - head, cx + ah, hy);
        line(cx + ah - head, hy + head, cx + ah, hy);
      }
    }
    const pressureText = state.missing ? missing : pressure(state.pressure);
    const leftLimit = p(K.verticalX[1]) + padding;
    const rightLimit = p(P.rightLimit);
    const pressureFont = width(pressureText, 'lg') > rightLimit - leftLimit ? 'md' : 'lg';
    const halfWidth = Math.trunc(width(pressureText, pressureFont) / 2);
    let pressureX = cx;
    if (pressureX - halfWidth < leftLimit) pressureX = leftLimit + halfWidth;
    else if (pressureX + halfWidth > rightLimit) pressureX = rightLimit - halfWidth;
    center(pressureX, p(P.valueY), pressureFont, pressureText, 'white');
    const chart = rect(P.chart);
    if (!state.missing) {
      const samples = Array.from({length: CFG.chartSamples}, (_, i) =>
        state.pressure - state.delta + state.delta * i / (CFG.chartSamples - 1));
      let minV = Math.min(...samples), maxV = Math.max(...samples), span = maxV - minV;
      if (span < P.minSpan) { minV = (minV + maxV) / 2 - P.minSpan / 2; span = P.minSpan; }
      const pts = samples.map((v, i) => [
        chart[0] + Math.round(i / (samples.length - 1) * chart[2]),
        chart[1] + chart[3] - Math.round((v - minV) / span * chart[3])
      ]);
      ink(ps.fillColor);
      poly([...pts, [chart[0] + chart[2], chart[1] + chart[3]], [chart[0], chart[1] + chart[3]]]);
      ink(ps.color); pen('pressure', 'chartLine');
      ctx.beginPath();
      pts.forEach((pt, i) => i ? ctx.lineTo(...pt) : ctx.moveTo(...pt));
      ctx.stroke();
      circle(...pts[pts.length - 1], p(P.chartDot));
    } else {
      ink('divider'); pen('common', 'line');
      line(chart[0], chart[1] + chart[3] / 2, chart[0] + chart[2], chart[1] + chart[3] / 2);
    }
    center(cx, p(P.deltaY), 'sm',
      str.TrendPrefix + str.Space + (delta === null ? missing : pressure(delta, true)), ps.color);
    ctx.restore();
  }

  window.CycloneDemo = {load, render};
})();
