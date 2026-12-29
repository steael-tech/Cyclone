import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

class CycloneConfig {
    private var mColors as Dictionary<String, Number>;
    private var mLayout as Dictionary;
    private var mIcons as Dictionary;
    private var mThresholds as Dictionary;
    private var mStrings as Dictionary<String, String>;
    private var mBatteryGradient as Array<Number>;
    private var mTheme as Dictionary;
    private var mWeekdays as Array<String>;
    private var mDividerColors as Array<Number>;

    function initialize() {
        mColors = {} as Dictionary<String, Number>;
        mStrings = {} as Dictionary<String, String>;
        mWeekdays = [] as Array<String>;

        mThresholds = WatchUi.loadResource(Rez.JsonData.ThresholdsConfig) as Dictionary;
        mTheme = WatchUi.loadResource(Rez.JsonData.ThemeConfig) as Dictionary;
        var colorsRaw = mTheme["colors"] as Dictionary;
        var keys = colorsRaw.keys();
        for (var i = 0; i < keys.size(); i++) {
            var k = keys[i] as String;
            var hexStr = colorsRaw[k] as String;
            var parsed = hexStr.toNumberWithBase(ti("colorEncoding", "base"));
            if (parsed != null) {
                mColors[k] = parsed;
            }
        }

        mDividerColors = [] as Array<Number>;
        var dividers = mTheme["dividerColors"] as Array;
        var encodingBase = ti("colorEncoding", "base");
        for (var d = 0; d < dividers.size(); d++) {
            mDividerColors.add((dividers[d] as String).toNumberWithBase(encodingBase) as Number);
        }

        mLayout = WatchUi.loadResource(Rez.JsonData.LayoutConfig) as Dictionary;
        mIcons = WatchUi.loadResource(Rez.JsonData.IconsConfig) as Dictionary;

        mBatteryGradient = [] as Array<Number>;
        var gradient = mTheme["batteryGradient"] as Dictionary;
        var steps = (gradient["steps"] as Numeric).toNumber();
        var startColor = color(gradient["start"] as String);
        var endColor = color(gradient["end"] as String);
        for (var g = 0; g < steps; g++) {
            var t = (steps > 1) ? g.toFloat() / (steps - 1).toFloat() : 0.0;
            mBatteryGradient.add(blendColor(startColor, endColor, t));
        }

        mStrings["ms"] = WatchUi.loadResource(Rez.Strings.UnitMs) as String;
        mStrings["mph"] = WatchUi.loadResource(Rez.Strings.UnitMph) as String;
        mStrings["kmh"] = WatchUi.loadResource(Rez.Strings.UnitKmh) as String;
        mStrings["minus"] = WatchUi.loadResource(Rez.Strings.MinusSign) as String;
        mStrings["deg"] = WatchUi.loadResource(Rez.Strings.DegreeSign) as String;
        mStrings["pct"] = WatchUi.loadResource(Rez.Strings.PercentSign) as String;
        mStrings["noData"] = WatchUi.loadResource(Rez.Strings.NoData) as String;
        mStrings["trendPrefix"] = WatchUi.loadResource(Rez.Strings.TrendPrefix) as String;
        mStrings["N"] = WatchUi.loadResource(Rez.Strings.CardinalN) as String;
        mStrings["E"] = WatchUi.loadResource(Rez.Strings.CardinalE) as String;
        mStrings["S"] = WatchUi.loadResource(Rez.Strings.CardinalS) as String;
        mStrings["W"] = WatchUi.loadResource(Rez.Strings.CardinalW) as String;
        var aodDot = WatchUi.loadResource(Rez.Strings.AodSep) as String;
        var sp = WatchUi.loadResource(Rez.Strings.Space) as String;
        mStrings["aodDot"] = aodDot;
        mStrings["aodSep"] = sp + aodDot + sp;
        mStrings["am"] = WatchUi.loadResource(Rez.Strings.TimeAm) as String;
        mStrings["pm"] = WatchUi.loadResource(Rez.Strings.TimePm) as String;
        mStrings["plus"] = WatchUi.loadResource(Rez.Strings.PlusSign) as String;
        mStrings["space"] = WatchUi.loadResource(Rez.Strings.Space) as String;
        mStrings["colon"] = WatchUi.loadResource(Rez.Strings.Colon) as String;
        mStrings["dot"] = WatchUi.loadResource(Rez.Strings.Dot) as String;
        mStrings["slash"] = WatchUi.loadResource(Rez.Strings.Slash) as String;
        mStrings["defaultMetricUnits"] =
                WatchUi.loadResource(Rez.Strings.DefaultMetricUnits) as String;
        mStrings["defaultDateFormat"] =
                WatchUi.loadResource(Rez.Strings.DefaultDateFormat) as String;
        mStrings["launchUnavailable"] =
                WatchUi.loadResource(Rez.Strings.LaunchUnavailable) as String;
        mStrings["overflow"] = WatchUi.loadResource(Rez.Strings.Overflow) as String;

        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdaySunday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdayMonday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdayTuesday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdayWednesday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdayThursday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdayFriday) as String);
        mWeekdays.add(WatchUi.loadResource(Rez.Strings.WeekdaySaturday) as String);
    }

    function weekday(dayOfWeek as Number) as String {
        var index = dayOfWeek - li("weekday", "firstDay");
        if (index >= 0 && index < mWeekdays.size()) {
            return mWeekdays[index];
        }
        return str("noData");
    }

    function color(name as String) as Number {
        var c = mColors[name];
        if (c != null) {
            return c;
        }
        return 0;
    }

    function str(name as String) as String {
        var s = mStrings[name];
        if (s != null) {
            return s;
        }
        return "";
    }

    function themeSection(section as String) as Dictionary {
        return mTheme[section] as Dictionary;
    }

    function dividerColors() as Array<Number> {
        return mDividerColors;
    }

    function layoutSection(section as String) as Dictionary {
        return mLayout[section] as Dictionary;
    }

    function lf(section as String, key as String) as Float {
        var sec = mLayout[section] as Dictionary;
        return (sec[key] as Numeric).toFloat();
    }

    function li(section as String, key as String) as Number {
        var sec = mLayout[section] as Dictionary;
        return (sec[key] as Numeric).toNumber();
    }

    function icon(name as String) as Array {
        return mIcons[name] as Array;
    }

    function ls(section as String, key as String) as String {
        var sec = mLayout[section] as Dictionary;
        return sec[key] as String;
    }

    function larr(section as String, key as String) as Array {
        var sec = mLayout[section] as Dictionary;
        return sec[key] as Array;
    }

    function tf(section as String, key as String) as Float {
        var sec = mThresholds[section] as Dictionary;
        return (sec[key] as Numeric).toFloat();
    }

    function ti(section as String, key as String) as Number {
        var sec = mThresholds[section] as Dictionary;
        return (sec[key] as Numeric).toNumber();
    }

    function ts(section as String, key as String) as String {
        var sec = mThresholds[section] as Dictionary;
        return sec[key] as String;
    }

    function tdict(section as String, key as String) as Dictionary {
        var sec = mThresholds[section] as Dictionary;
        return sec[key] as Dictionary;
    }

    function resolveWindColor(windSpeed as Float?) as Number {
        var rules = mThresholds["wind"] as Array;
        if (windSpeed == null) {
            return color(mThresholds["windMissingColor"] as String);
        }
        for (var i = 0; i < rules.size(); i++) {
            var rule = rules[i] as Dictionary;
            var maxVal = (rule["max"] as Numeric).toFloat();
            if (windSpeed < maxVal) {
                return color(rule["color"] as String);
            }
        }
        return color(mThresholds["windStormColor"] as String);
    }

    function resolvePressureState(delta as Number?) as Dictionary {
        var pressure = mThresholds["pressure"] as Dictionary;
        var states = pressure["states"] as Dictionary;
        if (delta == null) {
            return states["unknown"] as Dictionary;
        }
        if (delta > 0) {
            return states["up"] as Dictionary;
        }
        if (delta < 0) {
            return states["down"] as Dictionary;
        }
        return states["flat"] as Dictionary;
    }

    private function batteryLevel(pct as Number) as Dictionary? {
        var battery = mThresholds["battery"] as Dictionary;
        var levels = battery["levels"] as Array;
        for (var i = 0; i < levels.size(); i++) {
            var level = levels[i] as Dictionary;
            if (pct <= (level["max"] as Numeric).toNumber()) {
                return level;
            }
        }
        return null;
    }

    function resolveBatteryColor(pct as Number?) as Number {
        if (pct != null) {
            var level = batteryLevel(pct);
            if (level != null) {
                return color(level["color"] as String);
            }
        }
        return color(ts("battery", "missingColor"));
    }

    function batteryUsesGradient(pct as Number) as Boolean {
        var level = batteryLevel(pct);
        return level != null && (level["gradient"] as Boolean);
    }

    function batteryGradient() as Array<Number> {
        return mBatteryGradient;
    }

    function windRimMinSpeed() as Float {
        return (mThresholds["windRimMinSpeed"] as Numeric).toFloat();
    }

    private function blendColor(c1 as Number, c2 as Number, t as Float) as Number {
        var redShift = ti("colorEncoding", "redShift");
        var greenShift = ti("colorEncoding", "greenShift");
        var mask = ti("colorEncoding", "mask");
        var r1 = (c1 >> redShift) & mask;
        var g1 = (c1 >> greenShift) & mask;
        var b1 = c1 & mask;
        var r2 = (c2 >> redShift) & mask;
        var g2 = (c2 >> greenShift) & mask;
        var b2 = c2 & mask;
        var r = Math.round(r1 + ((r2 - r1) * t)).toNumber();
        var g = Math.round(g1 + ((g2 - g1) * t)).toNumber();
        var b = Math.round(b1 + ((b2 - b1) * t)).toNumber();
        return (r << redShift) | (g << greenShift) | b;
    }
}
