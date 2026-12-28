import Toybox.Application.Properties;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;

class CycloneUnits {
    private var mCfg as CycloneConfig;
    private var mFahrenheit as Boolean = false;
    private var mMph as Boolean = false;
    private var mPressureMode as Number = 0;

    function initialize(cfg as CycloneConfig) {
        mCfg = cfg;
        mPressureMode = cfg.ti("units", "metric");
        refresh();
    }

    function refresh() as Void {
        var mode = mCfg.ti("units", "auto");
        var property = Properties.getValue(mCfg.ts("units", "property"));
        if (property instanceof Number) {
            mode = property as Number;
        }

        if (mode == mCfg.ti("units", "us")) {
            mFahrenheit = true;
            mMph = true;
            mPressureMode = mode;
            return;
        }
        if (mode == mCfg.ti("units", "uk")) {
            mFahrenheit = false;
            mMph = true;
            mPressureMode = mode;
            return;
        }
        if (mode == mCfg.ti("units", "metric")) {
            mFahrenheit = false;
            mMph = false;
            mPressureMode = mode;
            return;
        }

        mFahrenheit = false;
        mMph = false;
        mPressureMode = mCfg.ti("units", "metric");
        var settings = System.getDeviceSettings();

        if (settings has :temperatureUnits && settings.temperatureUnits != null) {
            mFahrenheit = settings.temperatureUnits == System.UNIT_STATUTE;
        }

        var statuteDistance = false;
        if (settings has :distanceUnits && settings.distanceUnits != null) {
            statuteDistance = settings.distanceUnits == System.UNIT_STATUTE;
        }
        mMph = statuteDistance;
        if (settings has :paceUnits && settings.paceUnits != null) {
            mMph = settings.paceUnits == System.UNIT_STATUTE;
        }

        // Connect IQ does not expose the watch's pressure-unit preference.
        if (statuteDistance || mMph) {
            mPressureMode = mFahrenheit
                ? mCfg.ti("units", "us") : mCfg.ti("units", "uk");
        }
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
            var value = metersPerSecond;
            if (mMph) {
                value *= mCfg.tf("units", "mphPerMs");
            }
            result = integer(Math.round(value).toNumber());
        }
        return result + mCfg.str("space") + mCfg.str(mMph ? "mph" : "ms");
    }

    function pressure(mmHg as Float) as String {
        return formatPressure(mmHg, false);
    }

    function pressureDelta(mmHg as Float) as String {
        return formatPressure(mmHg, true);
    }

    private function pressureScale() as Number {
        if (mPressureMode == mCfg.ti("units", "us")) {
            return mCfg.ti("units", "inHgScale");
        }
        return 1;
    }

    function roundedPressure(mmHg as Float) as Number {
        var value = mmHg;
        if (mPressureMode == mCfg.ti("units", "us")) {
            value = mmHg * mCfg.tf("pressure", "paPerMmHg") / mCfg.tf("units", "paPerInHg");
        } else if (mPressureMode == mCfg.ti("units", "uk")) {
            value = mmHg * mCfg.tf("pressure", "paPerMmHg") / mCfg.tf("units", "paPerHpa");
        }
        return Math.round(value * pressureScale()).toNumber();
    }

    function pressureState(delta as Float?) as Dictionary {
        if (delta == null) {
            return mCfg.resolvePressureState(null);
        }
        return mCfg.resolvePressureState(roundedPressure(delta));
    }

    private function formatPressure(mmHg as Float, signed as Boolean) as String {
        var scale = pressureScale();
        var scaled = roundedPressure(mmHg);
        var absolute = scaled.abs();
        var result = integer(absolute / scale);
        if (scale > 1) {
            result += mCfg.str("dot") + (absolute % scale).format(mCfg.ts("formats", "twoDigits"));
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
