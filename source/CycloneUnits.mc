import Toybox.Application.Properties;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;

class CycloneUnits {
    private var mCfg as CycloneConfig;
    private var mFahrenheit as Boolean = false;
    private var mWindScale as Float = 1.0;
    private var mWindUnit as String = "";
    private var mPressurePa as Float = 1.0;
    private var mPressureScale as Number = 1;
    private var mMonthFirst as Boolean = false;
    private var mDateSeparator as String = "";

    function initialize(cfg as CycloneConfig) {
        mCfg = cfg;
        refresh();
    }

    function refresh() as Void {
        var mode = mCfg.ti("units", "auto");
        var property = Properties.getValue(mCfg.ts("units", "property"));
        if (property instanceof Number) {
            mode = property as Number;
        }

        var sets = mCfg.tdict("units", "sets");
        var modeKey = integer(mode);
        if (sets.hasKey(modeKey)) {
            applySet(sets[modeKey] as Dictionary);
            return;
        }

        var fahrenheit = false;
        var statuteDistance = false;
        var settings = System.getDeviceSettings();

        if (settings has :temperatureUnits && settings.temperatureUnits != null) {
            fahrenheit = settings.temperatureUnits == System.UNIT_STATUTE;
        }
        if (settings has :distanceUnits && settings.distanceUnits != null) {
            statuteDistance = settings.distanceUnits == System.UNIT_STATUTE;
        }
        var mph = statuteDistance;
        if (settings has :paceUnits && settings.paceUnits != null) {
            mph = settings.paceUnits == System.UNIT_STATUTE;
        }

        // Connect IQ does not expose pressure-unit or date-format preferences.
        var setKey = mCfg.str("defaultMetricUnits");
        if (statuteDistance || mph) {
            setKey = integer(fahrenheit
                    ? mCfg.ti("units", "us") : mCfg.ti("units", "uk"));
        }
        applySet(sets[setKey] as Dictionary);
        if (fahrenheit) {
            mFahrenheit = true;
        }
    }

    private function applySet(spec as Dictionary) as Void {
        mFahrenheit = spec["fahrenheit"] as Boolean;
        mWindScale = (spec["windScale"] as Numeric).toFloat();
        mWindUnit = mCfg.str(spec["windUnit"] as String);
        mPressurePa = (spec["pressurePa"] as Numeric).toFloat();
        mPressureScale = (spec["pressureScale"] as Numeric).toNumber();

        var fmtKey = mCfg.str("defaultDateFormat");
        if (spec.hasKey("dateFormat") && spec["dateFormat"] != null) {
            fmtKey = spec["dateFormat"] as String;
        }
        var formats = mCfg.tdict("units", "dateFormats");
        var fmt = formats[fmtKey] as Dictionary;
        mMonthFirst = fmt["monthFirst"] as Boolean;
        mDateSeparator = mCfg.str(fmt["separator"] as String);
    }

    function date(month as Number, day as Number) as String {
        var first = mMonthFirst ? month : day;
        var second = mMonthFirst ? day : month;
        var fmt = mCfg.ts("formats", "twoDigits");
        return first.format(fmt) + mDateSeparator + second.format(fmt);
    }

    function temperature(celsius as Float) as String {
        var value = celsius;
        if (mFahrenheit) {
            value = celsius * mCfg.tf("units", "fahrenheitScale")
                + mCfg.tf("units", "fahrenheitOffset");
        }
        var rounded = Math.round(value).toNumber();
        var prefix = (!mFahrenheit && rounded > 0) ? mCfg.str("plus") : "";
        return prefix + integer(rounded) + mCfg.str("deg");
    }

    function wind(metersPerSecond as Float?) as String {
        var result = mCfg.str("noData");
        if (metersPerSecond != null) {
            result = integer(Math.round(metersPerSecond * mWindScale).toNumber());
        }
        return result + mCfg.str("space") + mWindUnit;
    }

    function pressure(mmHg as Float) as String {
        return formatPressure(mmHg, false);
    }

    function pressureDelta(mmHg as Float) as String {
        return formatPressure(mmHg, true);
    }

    function roundedPressure(mmHg as Float) as Number {
        var value = mmHg * mCfg.tf("pressure", "paPerMmHg") / mPressurePa;
        return Math.round(value * mPressureScale).toNumber();
    }

    function pressureState(delta as Float?) as Dictionary {
        if (delta == null) {
            return mCfg.resolvePressureState(null);
        }
        return mCfg.resolvePressureState(roundedPressure(delta));
    }

    private function formatPressure(mmHg as Float, signed as Boolean) as String {
        var scaled = roundedPressure(mmHg);
        var absolute = scaled.abs();
        var result = integer(absolute / mPressureScale);
        if (mPressureScale > 1) {
            var frac = absolute % mPressureScale;
            result += mCfg.str("dot") + frac.format(mCfg.ts("formats", "twoDigits"));
        }
        if (scaled < 0) {
            return mCfg.str("minus") + result;
        }
        if (signed && scaled > 0) {
            return mCfg.str("plus") + result;
        }
        return result;
    }

    private function integer(value as Number) as String {
        return value.format(mCfg.ts("formats", "integer"));
    }
}
