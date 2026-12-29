import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.SensorHistory;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;
import Toybox.Weather;

class CycloneView extends WatchUi.WatchFace {
    private var mCfg as CycloneConfig;
    private var mUnits as CycloneUnits;
    private var mIsSleeping as Boolean = false;
    private var mIs24Hour as Boolean = true;
    private var mNotifications as CycloneNotifications;
    private var mCx as Number = 0;
    private var mCy as Number = 0;
    private var mS as Number = 0;
    private var mOriginX as Number = 0;
    private var mOriginY as Number = 0;

    private var mCaption as CycloneCaption;
    private var mFonts as Dictionary<String, Graphics.FontType>;
    private var mHits as Dictionary<String, Array<Number>>;
    private var mStatusBattery as Array<Number>;
    private var mStatusTerminal as Array<Number>;
    private var mDefaultBatteryHit as Array<Number>;
    private var mDefaultDateHit as Array<Number>;
    private var mAodParts as Array<String>;
    private var mAodWidths as Array<Number>;
    private var mPressureCache as Dictionary?;
    private var mPressureMinute as Number? = null;

    function initialize() {
        WatchFace.initialize();
        mCfg = new CycloneConfig();
        mUnits = new CycloneUnits(mCfg);
        mCaption = new CycloneCaption(mCfg);
        mNotifications = new CycloneNotifications(mCfg);
        mFonts = {} as Dictionary<String, Graphics.FontType>;
        mHits = {} as Dictionary<String, Array<Number>>;
        mStatusBattery = [] as Array<Number>;
        mStatusTerminal = [] as Array<Number>;
        mDefaultBatteryHit = [] as Array<Number>;
        mDefaultDateHit = [] as Array<Number>;
        mAodParts = ["", "", "", ""] as Array<String>;
        mAodWidths = [0, 0, 0, 0] as Array<Number>;
    }

    function onLayout(dc as Graphics.Dc) as Void {
        var width = dc.getWidth();
        var height = dc.getHeight();
        mCx = width / 2;
        mCy = height / 2;
        mS = (width < height) ? width : height;
        mOriginX = (width - mS) / 2;
        mOriginY = (height - mS) / 2;

        mCaption.layout(mS);
        loadSettings();

        mFonts["time"] = WatchUi.loadResource(Rez.Fonts.FontTime) as Graphics.FontType;
        mFonts["sec"] = WatchUi.loadResource(Rez.Fonts.FontSec) as Graphics.FontType;
        mFonts["weekday"] = loadFont(Rez.Fonts.FontWeekday,
                [Rez.Fonts.FontWeekdayPor, Rez.Fonts.FontWeekdayJpn,
                 Rez.Fonts.FontWeekdayKor, Rez.Fonts.FontWeekdayZhs]
                    as Array<Lang.ResourceId>,
                Rez.Strings.WeekdayFontAlternate);
        mFonts["lg"] = WatchUi.loadResource(Rez.Fonts.FontMetricLg) as Graphics.FontType;
        mFonts["md"] = WatchUi.loadResource(Rez.Fonts.FontMetricMd) as Graphics.FontType;
        mFonts["sm"] = loadFont(Rez.Fonts.FontLabelSm,
                [Rez.Fonts.FontLabelSmJpn, Rez.Fonts.FontLabelSmKor,
                 Rez.Fonts.FontLabelSmZhs] as Array<Lang.ResourceId>,
                Rez.Strings.LabelFontAlternate);
        mFonts["smCompact"] =
                WatchUi.loadResource(Rez.Fonts.FontLabelSmCompact) as Graphics.FontType;
        mFonts["cardinal"] = loadFont(Rez.Fonts.FontCardinal,
                [Rez.Fonts.FontCardinalRus, Rez.Fonts.FontCardinalJpn,
                 Rez.Fonts.FontCardinalKor, Rez.Fonts.FontCardinalZhs]
                    as Array<Lang.ResourceId>,
                Rez.Strings.CardinalFontAlternate);
        mFonts["aodTime"] = WatchUi.loadResource(Rez.Fonts.FontAodTime) as Graphics.FontType;
        mFonts["aodTimeMedium"] =
                WatchUi.loadResource(Rez.Fonts.FontAodTimeMedium) as Graphics.FontType;
        mFonts["aodTimeWide"] =
                WatchUi.loadResource(Rez.Fonts.FontAodTimeWide) as Graphics.FontType;
        mFonts["aodTimeWidest"] =
                WatchUi.loadResource(Rez.Fonts.FontAodTimeWidest) as Graphics.FontType;
        mFonts["aodInfo"] = WatchUi.loadResource(Rez.Fonts.FontAodInfo) as Graphics.FontType;

        mHits["weather"] = toPixelRect(mCfg.larr("columns", "weatherHit"));
        mHits["pressure"] = toPixelRect(mCfg.larr("columns", "pressureHit"));
        mStatusBattery = toPixelRect(mCfg.larr("status", "battery"));
        mStatusTerminal = toPixelRect(mCfg.larr("status", "terminal"));
        mDefaultBatteryHit = toPixelRect(mCfg.larr("status", "batteryHit"));
        mDefaultDateHit = toPixelRect(mCfg.larr("status", "dateHit"));
        mHits["battery"] = toPixelRect(mCfg.larr("status", "batteryHit"));
        mHits["date"] = toPixelRect(mCfg.larr("status", "dateHit"));
    }

    private function loadSettings() as Void {
        mUnits.refresh();
        mCaption.refresh();
    }

    function onShow() as Void {
        mNotifications.refresh();
        loadSettings();
    }

    function settingsChanged() as Void {
        loadSettings();
    }

    function acknowledgeNotifications() as Void {
        mNotifications.acknowledge();
        WatchUi.requestUpdate();
    }

    function launchUnavailableMessage() as String {
        return mCfg.str("launchUnavailable");
    }

    private function hitHeartColumn(pxX as Number, pxY as Number) as Boolean {
        var vertical = mCfg.larr("columns", "verticalX");
        var right = posX(vertical[0] as Numeric);
        var dx = pxX - mCx;
        var dy = pxY - mCy;
        var radius = size("ring", "innerRadius");
        return pxY > y("columns", "dividerY") && pxX < right
            && dx * dx + dy * dy <= radius * radius;
    }

    function onEnterSleep() as Void {
        mIsSleeping = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        mIsSleeping = false;
        WatchUi.requestUpdate();
    }

    private function hit(x as Number, y as Number, name as String) as Boolean {
        var r = mHits[name];
        return r != null && x >= r[0] && x <= r[0] + r[2] && y >= r[1] && y <= r[1] + r[3];
    }

    function getComplicationTypesAt(x as Number, y as Number) as Array<Complications.Type>? {
        if (mIsSleeping) { return null; }
        if (hitHeartColumn(x, y)) {
            mNotifications.refresh();
            if (mNotifications.isVisible()) {
                return [Complications.COMPLICATION_TYPE_NOTIFICATION_COUNT]
                    as Array<Complications.Type>;
            }
            return [Complications.COMPLICATION_TYPE_HEART_RATE] as Array<Complications.Type>;
        }
        if (hit(x, y, "weather")) {
            return [
                Complications.COMPLICATION_TYPE_CURRENT_WEATHER,
                Complications.COMPLICATION_TYPE_CURRENT_TEMPERATURE
            ] as Array<Complications.Type>;
        }
        if (hit(x, y, "pressure")) {
            return [Complications.COMPLICATION_TYPE_SEA_LEVEL_PRESSURE]
                    as Array<Complications.Type>;
        }
        if (hit(x, y, "battery")) {
            return [Complications.COMPLICATION_TYPE_BATTERY] as Array<Complications.Type>;
        }
        if (hit(x, y, "date")) {
            return [Complications.COMPLICATION_TYPE_CALENDAR_EVENTS,
                    Complications.COMPLICATION_TYPE_DATE] as Array<Complications.Type>;
        }
        return null;
    }

    function onUpdate(dc as Graphics.Dc) as Void {
        if (dc has :setAntiAlias) { dc.setAntiAlias(true); }
        var clockTime = System.getClockTime();
        var now = Time.now();
        var nowInfo = Gregorian.info(now, Time.FORMAT_SHORT);
        var hr = readHeartRate();
        var minute = now.value() / mCfg.ti("time", "secondsPerMinute");
        var pressureInfo = mPressureCache;
        if (pressureInfo == null || minute != mPressureMinute) {
            pressureInfo = readPressureInfo();
            mPressureCache = pressureInfo;
            mPressureMinute = minute;
        }
        var settings = System.getDeviceSettings();
        mNotifications.update(settings);
        mIs24Hour = settings == null || settings.is24Hour;

        dc.setColor(mCfg.color("black"), mCfg.color("black"));
        dc.clear();

        if (mIsSleeping) {
            drawAodMode(dc, clockTime, nowInfo, hr, pressureInfo);
            return;
        }

        var weatherInfo = readWeatherInfo();
        var bg = mCfg.themeSection("background");
        var circles = bg["circles"] as Array;
        var bx = posX(bg["centerX"] as Numeric);
        var by = posY(bg["centerY"] as Numeric);
        for (var i = 0; i < circles.size(); i++) {
            var circle = circles[i] as Dictionary;
            ink(dc, mCfg.color(circle["color"] as String));
            dc.fillCircle(bx, by, px(circle["radius"] as Numeric));
        }

        drawOuterRing(dc, clockTime.sec, weatherInfo);
        drawStatusRow(dc, clockTime, nowInfo, readBatteryPercent());
        drawMainTime(dc, clockTime, nowInfo);
        drawColumns(dc, hr, weatherInfo, pressureInfo);
    }

    private function ink(dc as Graphics.Dc, color as Number) as Void {
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
    }

    private function px(v as Numeric) as Number {
        return Math.round(v.toFloat() * mS).toNumber();
    }
    private function posX(v as Numeric) as Number {
        return mOriginX + px(v);
    }
    private function posY(v as Numeric) as Number {
        return mOriginY + px(v);
    }
    private function x(section as String, key as String) as Number {
        return posX(mCfg.lf(section, key));
    }
    private function y(section as String, key as String) as Number {
        return posY(mCfg.lf(section, key));
    }
    private function size(section as String, key as String) as Number {
        return px(mCfg.lf(section, key));
    }
    private function pen(dc as Graphics.Dc, section as String, key as String) as Void {
        var width = size(section, key);
        dc.setPenWidth(width < 1 ? 1 : width);
    }

    private function loadFont(base as Lang.ResourceId,
            alternates as Array<Lang.ResourceId>,
            selector as Lang.ResourceId) as Graphics.FontType {
        var choice = base;
        var selected = (WatchUi.loadResource(selector) as String).toNumber();
        if (selected != null && selected > 0 && selected <= alternates.size()) {
            choice = alternates[selected - 1];
        }
        return WatchUi.loadResource(choice) as Graphics.FontType;
    }

    private function font(name as String) as Graphics.FontType {
        return mFonts[name] as Graphics.FontType;
    }
    private function widthOf(dc as Graphics.Dc, text as String, name as String) as Number {
        return dc.getTextWidthInPixels(text, font(name));
    }
    private function text(dc as Graphics.Dc, tx as Number, ty as Number,
            name as String, value as String, color as Number, align as Number) as Void {
        ink(dc, color);
        dc.drawText(tx, ty, font(name), value, align | Graphics.TEXT_JUSTIFY_VCENTER);
    }
    private function center(dc as Graphics.Dc, tx as Number,
            ty as Number, name as String, value as String, color as Number) as Void {
        text(dc, tx, ty, name, value, color, Graphics.TEXT_JUSTIFY_CENTER);
    }
    private function num(v as Number) as String {
        return v.format(mCfg.ts("formats", "integer"));
    }
    private function two(v as Number) as String {
        return v.format(mCfg.ts("formats", "twoDigits"));
    }
    private function dateText(info as Gregorian.Info) as String {
        return mUnits.date(info.month as Number, info.day as Number);
    }

    private function angle(deg as Float) as Float {
        return Math.toRadians(deg - mCfg.tf("time", "degreesQuarter")).toFloat();
    }
    private function polarX(rad as Float, radius as Number) as Number {
        return mCx + Math.round(Math.cos(rad) * radius).toNumber();
    }
    private function polarY(rad as Float, radius as Number) as Number {
        return mCy + Math.round(Math.sin(rad) * radius).toNumber();
    }

    private function drawOuterRing(dc as Graphics.Dc,
            sec as Number, weatherInfo as Dictionary) as Void {
        ink(dc, mCfg.color("ring"));
        pen(dc, "common", "line");
        dc.drawCircle(mCx, mCy, size("ring", "innerRadius"));

        var full = mCfg.tf("time", "degreesFullCircle");
        var quarter = mCfg.tf("time", "degreesQuarter");
        var count = mCfg.li("ring", "tickCount");
        var majorEvery = mCfg.li("ring", "majorEvery");
        var clearance = mCfg.lf("ring", "cardinalClearanceDeg");

        var bearing = weatherInfo[:windBearing] as Number?;
        for (var i = 0; i < count; i++) {
            var deg = i * full / count;
            var q = (deg / quarter).toNumber();
            var dist = deg - q * quarter;
            if (dist > quarter / 2) { dist = quarter - dist; }
            if (dist < clearance) { continue; }
            if (bearing != null) {
                var windDist = (deg - bearing).toFloat();
                if (windDist < 0) { windDist = -windDist; }
                if (windDist > full / 2) { windDist = full - windDist; }
                if (windDist < mCfg.lf("ring", "windTickClearanceDeg")) { continue; }
            }

            var rad = angle(deg);
            var major = (i % majorEvery) == 0;
            var inner = major ? size("ring", "tickMajorInner") : size("ring", "tickInner");
            var outer = size("ring", "tickOuter");
            ink(dc, mCfg.color(major ? "tickMajor" : "tick"));
            pen(dc, "ring", major ? "majorWidth" : "tickWidth");
            dc.drawLine(polarX(rad, inner),
                    polarY(rad, inner), polarX(rad, outer), polarY(rad, outer));
        }

        var cardinals = mCfg.larr("ring", "cardinals");
        var cardR = size("ring", "cardinalRadius");
        for (var c = 0; c < cardinals.size(); c++) {
            var a = angle(c * quarter);
            center(dc, polarX(a, cardR), polarY(a, cardR), "cardinal",
                mCfg.str(cardinals[c] as String), mCfg.color(c == 0 ? "orange" : "cardinal"));
        }

        var speed = weatherInfo[:windSpeed] as Float?;
        if (bearing != null) {
            // The pointer always stays on the meteorological bearing: where the wind comes from.
            var wr = angle(bearing.toFloat());
            var tipR = size("ring", "windTipRadius");
            var baseR = size("ring", "windBaseRadius");
            var half = size("ring", "windHalfWidth");
            var co = Math.cos(wr);
            var si = Math.sin(wr);
            var baseX = mCx + co * baseR;
            var baseY = mCy + si * baseR;
            var pts = [
                [polarX(wr, tipR), polarY(wr, tipR)],
                [Math.round(baseX - si * half).toNumber(),
                        Math.round(baseY + co * half).toNumber()],
                [Math.round(baseX + si * half).toNumber(), Math.round(baseY - co * half).toNumber()]
            ] as Array<[Numeric, Numeric]>;
            ink(dc, mCfg.resolveWindColor(speed));
            dc.fillPolygon(pts);
            if (speed != null && speed >= mCfg.windRimMinSpeed()) {
                ink(dc, mCfg.color("white"));
                pen(dc, "ring", "windRimWidth");
                for (var j = 0; j < pts.size(); j++) {
                    var p1 = pts[j];
                    var p2 = pts[(j + 1) % pts.size()];
                    dc.drawLine(p1[0].toNumber(),
                            p1[1].toNumber(), p2[0].toNumber(), p2[1].toNumber());
                }
            }
        }

        var sr = angle(sec.toFloat() / mCfg.tf("time", "secondsPerMinute") * full);
        var secR = size("ring", "secondsRadius");
        var layers = mCfg.larr("ring", "secondsMarkerLayers");
        for (var k = 0; k < layers.size(); k++) {
            var layer = layers[k] as Dictionary;
            ink(dc, mCfg.color(layer["color"] as String));
            dc.fillCircle(polarX(sr, secR), polarY(sr, secR), px(layer["radius"] as Numeric));
        }
    }

    private function copyRect(dst as Array<Number>, src as Array<Number>) as Void {
        dst[0] = src[0];
        dst[1] = src[1];
        dst[2] = src[2];
        dst[3] = src[3];
    }

    private function drawStatusRow(dc as Graphics.Dc, clockTime as System.ClockTime,
            info as Gregorian.Info, battery as Number?) as Void {
        var row = y("status", "rowY");
        var bX = mStatusBattery[0];
        var bY = mStatusBattery[1];
        var bW = mStatusBattery[2];
        var bH = mStatusBattery[3];
        var tX = mStatusTerminal[0];
        var tY = mStatusTerminal[1];
        var tW = mStatusTerminal[2];
        var tH = mStatusTerminal[3];

        var batteryText = (battery != null) ? num(battery) : mCfg.str("noData");
        var batteryLabel = batteryText + mCfg.str("pct");
        var dateLabel = dateText(info);
        var batteryColor = mCfg.resolveBatteryColor(battery);

        var battTextX = bX + bW + px(mCfg.lf("status", "batteryGap"));
        var sepX = x("status", "separatorX");
        var dateX = x("status", "dateX");
        var period = "";
        var periodX = dateX;

        var battHit = mHits["battery"];
        var dateHit = mHits["date"];
        if (mIs24Hour) {
            if (battHit != null) { copyRect(battHit, mDefaultBatteryHit); }
            if (dateHit != null) { copyRect(dateHit, mDefaultDateHit); }
        } else {
            var gap = size("status", "gap12h");
            period = periodText(clockTime.hour);
            var battW = widthOf(dc, batteryLabel, "md");
            var dateW = widthOf(dc, dateLabel, "md");
            var periodW = widthOf(dc, period, "md");
            var totalW = (tX + tW - bX) + gap + battW + gap + gap + dateW + gap + periodW;
            var shift = (mCx - totalW / 2) - bX;
            var leftPad = bX - mDefaultBatteryHit[0];
            var sepPad = sepX - (mDefaultBatteryHit[0] + mDefaultBatteryHit[2]);
            bX += shift;
            tX += shift;
            battTextX = tX + tW + gap;
            sepX = battTextX + battW + gap;
            dateX = sepX + gap;
            periodX = dateX + dateW + gap;
            if (battHit != null) {
                battHit[0] = bX - leftPad;
                battHit[1] = mDefaultBatteryHit[1];
                battHit[2] = (sepX - sepPad) - battHit[0];
                battHit[3] = mDefaultBatteryHit[3];
            }
            if (dateHit != null) {
                dateHit[0] = sepX + sepPad;
                dateHit[1] = mDefaultDateHit[1];
                dateHit[2] = (periodX + periodW + leftPad) - dateHit[0];
                dateHit[3] = mDefaultDateHit[3];
            }
        }

        ink(dc, mCfg.color("batteryTrack"));
        dc.fillRectangle(bX, bY, bW, bH);
        dc.fillRectangle(tX, tY, tW, tH);

        if (battery != null) {
            var fillW = Math.round(bW.toFloat() * battery / mCfg.ti("battery",
                    "maxPercent")).toNumber();
            if (mCfg.batteryUsesGradient(battery)) {
                var gradient = mCfg.batteryGradient();
                var steps = gradient.size();
                for (var i = 0; i < steps; i++) {
                    var startX = (i * bW) / steps;
                    var endX = ((i + 1) * bW) / steps;
                    if (startX >= fillW) { break; }
                    if (endX > fillW) { endX = fillW; }
                    if (endX > startX) {
                        ink(dc, gradient[i]);
                        dc.fillRectangle(bX + startX, bY, endX - startX, bH);
                    }
                }
            } else if (fillW > 0) {
                ink(dc, batteryColor);
                dc.fillRectangle(bX, bY, fillW, bH);
            }
        }
        ink(dc, batteryColor);
        pen(dc, "status", "batteryBorder");
        dc.drawRectangle(bX, bY, bW, bH);
        dc.fillRectangle(tX, tY, tW, tH);

        text(dc, battTextX, row, "md", batteryLabel, batteryColor, Graphics.TEXT_JUSTIFY_LEFT);

        ink(dc, mCfg.color("divider"));
        pen(dc, "common", "line");
        var sepH = px(mCfg.lf("status", "separatorHalf"));
        dc.drawLine(sepX, row - sepH, sepX, row + sepH);
        text(dc, dateX, row, "md", dateLabel, mCfg.color("date"), Graphics.TEXT_JUSTIFY_LEFT);
        if (!mIs24Hour) {
            text(dc, periodX, row, "md", period,
                    mCfg.color(mCfg.ls("status", "periodColor")), Graphics.TEXT_JUSTIFY_LEFT);
        }
    }

    private function drawMainTime(dc as Graphics.Dc, clockTime as System.ClockTime,
            info as Gregorian.Info) as Void {
        var hours = formatHour(clockTime.hour);
        var minutes = two(clockTime.min);
        var seconds = two(clockTime.sec);
        var colon = mCfg.str("colon");
        var hw = widthOf(dc, hours, "time");
        var cw = widthOf(dc, colon, "time");
        var mw = widthOf(dc, minutes, "time");
        var sw = widthOf(dc, seconds, "sec");
        var gap = px(mCfg.lf("time", "secondsGap"));
        var mainW = hw + cw + mw;
        var start = mCx - (mainW + gap + sw) / 2;
        var ty = y("time", "y");

        mCaption.draw(dc, "main", mCx, 0);

        text(dc, start, ty, "time", hours, mCfg.color("white"), Graphics.TEXT_JUSTIFY_LEFT);
        text(dc, start + hw, ty, "time", colon, mCfg.color("colon"), Graphics.TEXT_JUSTIFY_LEFT);
        var mx = start + hw + cw;
        text(dc, mx, ty, "time", minutes, mCfg.color("orange"), Graphics.TEXT_JUSTIFY_LEFT);

        var inset = px(mCfg.lf("time", "accentInset"));
        ink(dc, mCfg.color("turquoise"));
        dc.fillRectangle(mx + inset, y("time", "accentY"),
                mw - inset - inset, size("time", "accentHeight"));
        var sx = start + mainW + gap;
        text(dc, sx, ty + px(mCfg.lf("time", "secondsOffsetY")),
                "sec", seconds, mCfg.color("turquoise"), Graphics.TEXT_JUSTIFY_LEFT);
        var weekday = mCfg.layoutSection("weekday");
        center(dc, sx + sw / 2, y("weekday", "y"), "weekday",
                mCfg.weekday(info.day_of_week as Number),
                mCfg.color(weekday["color"] as String));
    }

    private function drawColumns(dc as Graphics.Dc, hr as Number?,
            weatherInfo as Dictionary, pressureInfo as Dictionary) as Void {
        var colors = mCfg.dividerColors();
        var left = x("columns", "dividerLeft");
        var dw = px(mCfg.lf("columns", "dividerWidth"));
        var dy = y("columns", "dividerY");
        var line = size("common", "line");
        for (var i = 0; i < colors.size(); i++) {
            var a = left + (i * dw) / colors.size();
            var b = left + ((i + 1) * dw) / colors.size();
            ink(dc, colors[i]);
            dc.fillRectangle(a, dy, b - a, line);
        }

        ink(dc, mCfg.color("divider"));
        pen(dc, "common", "line");
        var vertical = mCfg.larr("columns", "verticalX");
        for (var j = 0; j < vertical.size(); j++) {
            var vx = posX(vertical[j] as Numeric);
            dc.drawLine(vx, y("columns", "verticalTop"), vx, y("columns", "verticalBottom"));
        }

        var missing = mCfg.str("noData");
        var hx = x("heart", "x");
        var heartValue = hr != null ? num(hr) : missing;
        if (mNotifications.isVisible()) {
            drawIcon(dc, "envelope", hx, y("heart", "iconY"), size("heart", "envelopeSize"));
            var notifications = mNotifications.count();
            heartValue = notifications > mCfg.ti("notifications", "maxDisplay")
                ? mCfg.str("overflow") : num(notifications);
        } else {
            drawIcon(dc, "heart", hx, y("heart", "iconY"), size("heart", "iconSize"));
        }
        center(dc, hx, y("heart", "valueY"), "lg", heartValue, mCfg.color("white"));

        var wx = x("weather", "x");
        var cond = weatherInfo[:condition] as Number?;
        if (cond != null && Toybox has :Weather) {
            drawIcon(dc, categorizeWeather(cond), wx,
                    y("weather", "iconY"), size("weather", "iconSize"));
        } else {
            center(dc, wx, y("weather", "iconY"), "sm", missing, mCfg.color("label"));
        }
        var temp = weatherInfo[:temperature] as Float?;
        var tempText = missing;
        if (temp != null) {
            tempText = mUnits.temperature(temp);
        }
        var tempFont = "lg";
        var padding = size("columns", "padding");
        var available = posX(vertical[1] as Numeric) - posX(vertical[0] as Numeric)
                - padding - padding;
        if (widthOf(dc, tempText, tempFont) > available) {
            tempFont = "md";
        }
        center(dc, wx, y("weather", "valueY"), tempFont, tempText, mCfg.color("white"));

        var speed = weatherInfo[:windSpeed] as Float?;
        var windColor = mCfg.resolveWindColor(speed);
        var windText = mUnits.wind(speed);
        var windFont = "sm";
        var wy = y("weather", "windY");
        if (speed != null) {
            var dot = size("weather", "dotRadius");
            var dotSpace = dot + dot + px(mCfg.lf("weather", "dotGap"));
            var total = dotSpace + widthOf(dc, windText, windFont);
            if (total > available) {
                windFont = "smCompact";
                total = dotSpace + widthOf(dc, windText, windFont);
            }
            var ws = wx - total / 2;
            ink(dc, windColor);
            dc.fillCircle(ws + dot, wy, dot);
            text(dc, ws + dotSpace, wy, windFont, windText, windColor,
                    Graphics.TEXT_JUSTIFY_LEFT);
        } else {
            if (widthOf(dc, windText, windFont) > available) {
                windFont = "smCompact";
            }
            center(dc, wx, wy, windFont, windText, windColor);
        }

        drawPressure(dc, pressureInfo);
    }

    private function drawPressure(dc as Graphics.Dc, info as Dictionary) as Void {
        var value = info[:currentMmHg] as Float?;
        var delta = info[:delta] as Float?;
        var samples = info[:samples] as Array<Float>;
        var state = mUnits.pressureState(delta);
        var color = mCfg.color(state["color"] as String);
        var direction = (state["direction"] as Numeric).toNumber();
        var cx = x("pressure", "x");
        var hy = y("pressure", "headerY");
        var ah = size("pressure", "arrowHalf");

        if (delta != null) {
            var head = size("pressure", "arrowHead");
            ink(dc, color);
            pen(dc, "pressure", "arrowWidth");
            if (direction > 0) {
                dc.drawLine(cx, hy + ah, cx, hy - ah);
                dc.drawLine(cx - head, hy - ah + head, cx, hy - ah);
                dc.drawLine(cx + head, hy - ah + head, cx, hy - ah);
            } else if (direction < 0) {
                dc.drawLine(cx, hy - ah, cx, hy + ah);
                dc.drawLine(cx - head, hy + ah - head, cx, hy + ah);
                dc.drawLine(cx + head, hy + ah - head, cx, hy + ah);
            } else {
                dc.drawLine(cx - ah, hy, cx + ah, hy);
                dc.drawLine(cx + ah - head, hy - head, cx + ah, hy);
                dc.drawLine(cx + ah - head, hy + head, cx + ah, hy);
            }
        }

        var pressureText = value != null ? mUnits.pressure(value) : mCfg.str("noData");
        var pressureFont = "lg";
        var padding = size("columns", "padding");
        var dividers = mCfg.larr("columns", "verticalX");
        var leftLimit = posX(dividers[1] as Numeric) + padding;
        var rightLimit = x("pressure", "rightLimit");
        if (widthOf(dc, pressureText, pressureFont) > rightLimit - leftLimit) {
            pressureFont = "md";
        }
        var halfWidth = widthOf(dc, pressureText, pressureFont) / 2;
        var pressureX = cx;
        if (pressureX - halfWidth < leftLimit) {
            pressureX = leftLimit + halfWidth;
        } else if (pressureX + halfWidth > rightLimit) {
            pressureX = rightLimit - halfWidth;
        }
        center(dc, pressureX, y("pressure", "valueY"), pressureFont,
                pressureText, mCfg.color("white"));

        var chart = toPixelRect(mCfg.larr("pressure", "chart"));
        var count = samples.size();
        if (count > 1) {
            var minV = samples[0];
            var maxV = samples[0];
            for (var i = 1; i < count; i++) {
                if (samples[i] < minV) { minV = samples[i]; }
                if (samples[i] > maxV) { maxV = samples[i]; }
            }
            var span = maxV - minV;
            var minSpan = mCfg.lf("pressure", "minSpan");
            if (span < minSpan) {
                minV = (minV + maxV) / 2 - minSpan / 2;
                span = minSpan;
            }
            var pts = [] as Array<[Numeric, Numeric]>;
            for (var j = 0; j < count; j++) {
                var gx = chart[0] + Math.round(j.toFloat() / (count - 1) * chart[2]).toNumber();
                var gy = chart[1] + chart[3]
                        - Math.round((samples[j] - minV) / span * chart[3]).toNumber();
                pts.add([gx, gy]);
            }
            var fill = [] as Array<[Numeric, Numeric]>;
            fill.addAll(pts);
            fill.add([chart[0] + chart[2], chart[1] + chart[3]]);
            fill.add([chart[0], chart[1] + chart[3]]);
            ink(dc, mCfg.color(state["fillColor"] as String));
            dc.fillPolygon(fill);
            ink(dc, color);
            pen(dc, "pressure", "chartLine");
            for (var k = 1; k < count; k++) {
                dc.drawLine(pts[k - 1][0].toNumber(),
                        pts[k - 1][1].toNumber(), pts[k][0].toNumber(), pts[k][1].toNumber());
            }
            dc.fillCircle(pts[count - 1][0].toNumber(),
                    pts[count - 1][1].toNumber(), size("pressure", "chartDot"));
        } else {
            ink(dc, mCfg.color("divider"));
            pen(dc, "common", "line");
            dc.drawLine(chart[0], chart[1] + chart[3] / 2,
                    chart[0] + chart[2], chart[1] + chart[3] / 2);
        }

        var prefix = mCfg.str("trendPrefix");
        var deltaText = mCfg.str("noData");
        if (delta != null) {
            deltaText = mUnits.pressureDelta(delta);
        }
        center(dc, cx, y("pressure", "deltaY"), "sm",
                prefix + mCfg.str("space") + deltaText, color);
    }

    private function drawIcon(dc as Graphics.Dc, name as String,
            cx as Number, cy as Number, scale as Number) as Void {
        var shapes = mCfg.icon(name);
        var overrides = mCfg.layoutSection("common")["iconLineOverrides"] as Dictionary;
        if (overrides.hasKey(name)) {
            var width = px(overrides[name] as Numeric);
            dc.setPenWidth(width < 1 ? 1 : width);
        } else {
            pen(dc, "common", "iconLine");
        }
        for (var i = 0; i < shapes.size(); i++) {
            var sh = shapes[i] as Array;
            var kind = sh[0] as String;
            ink(dc, mCfg.color(sh[1] as String));
            if (kind.equals("circle")) {
                dc.fillCircle(
                    cx + iconCoord(sh[2] as Numeric, scale),
                    cy + iconCoord(sh[3] as Numeric, scale),
                    iconCoord(sh[4] as Numeric, scale));
            } else if (kind.equals("line")) {
                dc.drawLine(
                    cx + iconCoord(sh[2] as Numeric, scale),
                    cy + iconCoord(sh[3] as Numeric, scale),
                    cx + iconCoord(sh[4] as Numeric, scale),
                    cy + iconCoord(sh[5] as Numeric, scale));
            } else if (kind.equals("rect")) {
                dc.fillRectangle(
                    cx + iconCoord(sh[2] as Numeric, scale),
                    cy + iconCoord(sh[3] as Numeric, scale),
                    iconCoord(sh[4] as Numeric, scale),
                    iconCoord(sh[5] as Numeric, scale));
            } else if (kind.equals("poly")) {
                var pts = [] as Array<[Numeric, Numeric]>;
                for (var j = 2; j + 1 < sh.size(); j += 2) {
                    pts.add([
                        cx + iconCoord(sh[j] as Numeric, scale),
                        cy + iconCoord(sh[j + 1] as Numeric, scale)
                    ]);
                }
                dc.fillPolygon(pts);
            }
        }
    }

    private function iconCoord(v as Numeric, scale as Number) as Number {
        return Math.round(v.toFloat() * scale).toNumber();
    }

    private function drawAodMode(dc as Graphics.Dc, clockTime as System.ClockTime,
            info as Gregorian.Info, hr as Number?, pressureInfo as Dictionary) as Void {
        var shifts = mCfg.larr("aod", "shiftOffsets");
        var shift = shifts[clockTime.min % shifts.size()] as Array;
        var ox = px(shift[0] as Numeric);
        var oy = px(shift[1] as Numeric);
        var hours = formatHour(clockTime.hour);
        var minutes = two(clockTime.min);
        var colon = mCfg.str("colon");
        var timeFont = "aodTime";
        var candidates = mCfg.larr("aod", "timeFonts");
        var outlines = mCfg.layoutSection("aod")["timeOutlines"] as Dictionary;
        var scales = mCfg.layoutSection("aod")["timeFontScales"] as Dictionary;
        var radius = size("aod", "timeSafeRadius");
        var value = hours + colon + minutes;
        for (var i = 0; i < candidates.size(); i++) {
            timeFont = candidates[i] as String;
            var candidateWidth = widthOf(dc, hours,
                    timeFont) + widthOf(dc, colon, timeFont) + widthOf(dc, minutes, timeFont);
            var cursor = mCx + ox - candidateWidth / 2;
            var centerY = y("aod", "timeY") + oy;
            var outlineScale = (scales[timeFont] as Numeric).toFloat();
            var fits = true;
            for (var j = 0; j < value.length() && fits; j++) {
                var ch = value.substring(j, j + 1) as String;
                var points = outlines[ch] as Array;
                for (var k = 0; k < points.size(); k++) {
                    var point = points[k] as Array;
                    var pointX = (point[0] as Numeric).toFloat() * outlineScale * mS;
                    var pointY = (point[1] as Numeric).toFloat() * outlineScale * mS;
                    var dx = cursor + Math.round(pointX).toNumber() - mCx;
                    var dy = centerY + Math.round(pointY).toNumber() - mCy;
                    if (dx * dx + dy * dy > radius * radius) {
                        fits = false;
                        break;
                    }
                }
                cursor += widthOf(dc, ch, timeFont);
            }
            if (fits) { break; }
        }
        var hw = widthOf(dc, hours, timeFont);
        var cw = widthOf(dc, colon, timeFont);
        var mw = widthOf(dc, minutes, timeFont);
        var total = hw + cw + mw;
        var start = mCx + ox - total / 2;
        var ty = y("aod", "timeY") + oy;

        mCaption.draw(dc, "aod", mCx + ox, oy);
        text(dc, start, ty, timeFont, hours, mCfg.color("aodWhite"), Graphics.TEXT_JUSTIFY_LEFT);
        text(dc, start + hw, ty, timeFont, colon,
                mCfg.color("aodWhite"), Graphics.TEXT_JUSTIFY_LEFT);
        text(dc, start + hw + cw, ty, timeFont, minutes,
                mCfg.color("aodOrange"), Graphics.TEXT_JUSTIFY_LEFT);

        var pressure = pressureInfo[:currentMmHg] as Float?;
        var dateStr = dateText(info);
        var hrStr = (hr != null) ? num(hr) : mCfg.str("noData");
        var pressStr = (pressure != null) ? mUnits.pressure(pressure) : mCfg.str("noData");
        var infoY = y("aod", "infoY") + oy;
        var infoColor = mCfg.color("aodInfo");
        if (mIs24Hour) {
            var sep = mCfg.str("aodSep");
            var summary = dateStr + sep + hrStr + sep + pressStr;
            center(dc, mCx + ox, infoY, "aodInfo", summary, infoColor);
        } else {
            drawAodInfo12h(dc, mCx + ox, infoY, periodText(clockTime.hour),
                    dateStr, hrStr, pressStr, infoColor);
        }
    }

    private function drawAodInfo12h(dc as Graphics.Dc, cx as Number, ty as Number,
            period as String, dateStr as String, hrStr as String, pressStr as String,
            infoColor as Number) as Void {
        var dot = mCfg.str("aodDot");
        var gap = size("aod", "infoSepGap12h");
        var dw = widthOf(dc, dot, "aodInfo");
        mAodParts[0] = period;
        mAodParts[1] = dateStr;
        mAodParts[2] = hrStr;
        mAodParts[3] = pressStr;
        var count = mAodParts.size();
        var total = (count - 1) * (gap + dw + gap);
        for (var i = 0; i < count; i++) {
            var w = widthOf(dc, mAodParts[i], "aodInfo");
            mAodWidths[i] = w;
            total += w;
        }
        var cur = cx - total / 2;
        for (var i = 0; i < count; i++) {
            if (i > 0) {
                text(dc, cur, ty, "aodInfo", dot, infoColor, Graphics.TEXT_JUSTIFY_LEFT);
                cur += dw + gap;
            }
            text(dc, cur, ty, "aodInfo", mAodParts[i], infoColor, Graphics.TEXT_JUSTIFY_LEFT);
            cur += mAodWidths[i] + gap;
        }
    }

    private function readBatteryPercent() as Number? {
        try {
            var stats = System.getSystemStats();
            if (stats != null && stats.battery != null) {
                var pct = Math.round(stats.battery).toNumber();
                var minP = mCfg.ti("battery", "minPercent");
                var maxP = mCfg.ti("battery", "maxPercent");
                if (pct < minP) { pct = minP; }
                if (pct > maxP) { pct = maxP; }
                return pct;
            }
        } catch (e instanceof Lang.Exception) {
            System.println(e.getErrorMessage());
        }
        return null;
    }

    private function readHeartRate() as Number? {
        var minHr = mCfg.ti("heartRate", "minValid");
        var maxHr = mCfg.ti("heartRate", "maxValid");

        try {
            if (Toybox has :Activity && Activity has :getActivityInfo) {
                var info = Activity.getActivityInfo();
                if (info != null && info.currentHeartRate != null) {
                    var hr = info.currentHeartRate as Number;
                    if (hr >= minHr && hr <= maxHr) {
                        return hr;
                    }
                }
            }
        } catch (e instanceof Lang.Exception) {
            System.println(e.getErrorMessage());
        }

        try {
            if (Toybox has :ActivityMonitor && ActivityMonitor has :getHeartRateHistory) {
                var iter = ActivityMonitor.getHeartRateHistory(mCfg.ti("heartRate",
                        "historySamples"), true);
                if (iter != null) {
                    var sample = iter.next();
                    if (sample != null && sample.heartRate != null
                            && sample.heartRate != ActivityMonitor.INVALID_HR_SAMPLE) {
                        var hr2 = sample.heartRate as Number;
                        if (hr2 >= minHr && hr2 <= maxHr) {
                            return hr2;
                        }
                    }
                }
            }
        } catch (e instanceof Lang.Exception) {
            System.println(e.getErrorMessage());
        }

        return null;
    }

    private function readWeatherInfo() as Dictionary {
        var result = {
            :temperature => null,
            :windSpeed   => null,
            :windBearing => null,
            :condition   => null
        } as Dictionary;

        try {
            if (Toybox has :Weather && Weather has :getCurrentConditions) {
                var cc = Weather.getCurrentConditions();
                if (cc != null) {
                    var ccTemp = cc.temperature;
                    if (ccTemp != null) {
                        result[:temperature] = ccTemp.toFloat();
                    }
                    var ccWind = cc.windSpeed;
                    if (ccWind != null) {
                        result[:windSpeed] = ccWind.toFloat();
                    }
                    if (cc.windBearing != null) {
                        var fullDeg = mCfg.ti("time", "degreesFullCircle");
                        var wb = (cc.windBearing as Number) % fullDeg;
                        if (wb < 0) { wb += fullDeg; }
                        result[:windBearing] = wb;
                    }
                    if (cc.condition != null) {
                        result[:condition] = cc.condition as Number;
                    }
                }
            }
        } catch (e instanceof Lang.Exception) {
            System.println(e.getErrorMessage());
        }

        return result;
    }

    private function readPressureInfo() as Dictionary {
        var samples = [] as Array<Float>;
        var currentMmHg = null as Float?;
        var delta = null as Float?;

        var paPerMmHg = mCfg.tf("pressure", "paPerMmHg");
        var minPa = mCfg.tf("pressure", "minValidPa");
        var maxPa = mCfg.tf("pressure", "maxValidPa");
        var hours = mCfg.ti("pressure", "historyHours");
        var maxPts = mCfg.ti("pressure", "maxSamples");

        try {
            if (Toybox has :SensorHistory && SensorHistory has :getPressureHistory) {
                var secPerMin = mCfg.ti("time", "secondsPerMinute");
                var iter = SensorHistory.getPressureHistory({
                    :period => new Time.Duration(hours * secPerMin * secPerMin),
                    :order  => SensorHistory.ORDER_OLDEST_FIRST
                });
                if (iter != null) {
                    var raw = [] as Array<Float>;
                    var s = iter.next();
                    while (s != null) {
                        var sData = s.data;
                        if (sData != null) {
                            var pa = sData.toFloat();
                            if (pa > minPa && pa < maxPa) {
                                raw.add(pa / paPerMmHg);
                            }
                        }
                        s = iter.next();
                    }

                    var rawCount = raw.size();
                    if (rawCount > 0) {
                        if (rawCount <= maxPts) {
                            samples = raw;
                        } else {
                            for (var i = 0; i < maxPts; i++) {
                                var idx = Math.round(
                                    i.toFloat() * (rawCount - 1) / (maxPts - 1)
                                ).toNumber();
                                samples.add(raw[idx]);
                            }
                        }

                        var latest = raw[rawCount - 1];
                        currentMmHg = latest;

                        if (rawCount >= 2) {
                            delta = latest - raw[0];
                        }
                    }
                }
            }
        } catch (e instanceof Lang.Exception) {
            System.println(e.getErrorMessage());
        }

        if (currentMmHg == null) {
            try {
                if (Toybox has :Activity && Activity has :getActivityInfo) {
                    var info = Activity.getActivityInfo();
                    var amb = (info != null) ? info.ambientPressure : null;
                    if (amb != null) {
                        var pa2 = amb.toFloat();
                        if (pa2 > minPa && pa2 < maxPa) {
                            currentMmHg = pa2 / paPerMmHg;
                        }
                    }
                }
            } catch (e instanceof Lang.Exception) {
                System.println(e.getErrorMessage());
            }
        }

        return {
            :currentMmHg => currentMmHg,
            :delta       => delta,
            :samples     => samples
        };
    }

    private function categorizeWeather(cond as Number) as String {
        if (cond == Weather.CONDITION_CLEAR || cond == Weather.CONDITION_FAIR) {
            return "clear";
        }
        if (cond == Weather.CONDITION_PARTLY_CLOUDY || cond == Weather.CONDITION_PARTLY_CLEAR
                || cond == Weather.CONDITION_MOSTLY_CLEAR) {
            return "partly";
        }
        if (cond == Weather.CONDITION_THUNDERSTORMS
                || cond == Weather.CONDITION_SCATTERED_THUNDERSTORMS
                || cond == Weather.CONDITION_CHANCE_OF_THUNDERSTORMS
                || cond == Weather.CONDITION_TORNADO || cond == Weather.CONDITION_HURRICANE
                || cond == Weather.CONDITION_TROPICAL_STORM || cond == Weather.CONDITION_SQUALL) {
            return "storm";
        }
        if (cond == Weather.CONDITION_SNOW || cond == Weather.CONDITION_LIGHT_SNOW
                || cond == Weather.CONDITION_HEAVY_SNOW || cond == Weather.CONDITION_WINTRY_MIX
                || cond == Weather.CONDITION_FLURRIES || cond == Weather.CONDITION_ICE
                || cond == Weather.CONDITION_SLEET || cond == Weather.CONDITION_FREEZING_RAIN
                || cond == Weather.CONDITION_HAIL || cond == Weather.CONDITION_CHANCE_OF_SNOW
                || cond == Weather.CONDITION_CHANCE_OF_RAIN_SNOW
                || cond == Weather.CONDITION_CLOUDY_CHANCE_OF_SNOW
                || cond == Weather.CONDITION_CLOUDY_CHANCE_OF_RAIN_SNOW
                || cond == Weather.CONDITION_LIGHT_RAIN_SNOW
                || cond == Weather.CONDITION_HEAVY_RAIN_SNOW
                || cond == Weather.CONDITION_RAIN_SNOW) {
            return "snow";
        }
        if (cond == Weather.CONDITION_RAIN || cond == Weather.CONDITION_LIGHT_RAIN
                || cond == Weather.CONDITION_HEAVY_RAIN || cond == Weather.CONDITION_SHOWERS
                || cond == Weather.CONDITION_LIGHT_SHOWERS
                || cond == Weather.CONDITION_HEAVY_SHOWERS
                || cond == Weather.CONDITION_SCATTERED_SHOWERS
                || cond == Weather.CONDITION_CHANCE_OF_SHOWERS
                || cond == Weather.CONDITION_CLOUDY_CHANCE_OF_RAIN
                || cond == Weather.CONDITION_DRIZZLE) {
            return "rain";
        }
        return "cloudy";
    }

    private function toPixelRect(arr as Array) as Array<Number> {
        return [posX(arr[0] as Numeric), posY(arr[1] as Numeric),
                px(arr[2] as Numeric), px(arr[3] as Numeric)] as Array<Number>;
    }

    private function periodText(hour24 as Number) as String {
        var halfDay = mCfg.ti("time", "hoursHalfDay");
        return (hour24 < halfDay) ? mCfg.str("am") : mCfg.str("pm");
    }

    private function formatHour(hour24 as Number) as String {
        var h = hour24;
        if (!mIs24Hour) {
            var halfDay = mCfg.ti("time", "hoursHalfDay");
            h = h % halfDay;
            if (h == 0) { h = halfDay; }
            return num(h);
        }
        return two(h);
    }
}
