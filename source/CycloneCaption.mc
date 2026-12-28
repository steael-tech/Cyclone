import Toybox.Application.Properties;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

class CycloneCaption {
    private var mCfg as CycloneConfig;
    private var mSettings as Dictionary;
    private var mScreen as Number = 0;
    private var mText as String = "";
    private var mDefaultText as String;
    private var mPrevious as String = "";
    private var mHidden as Boolean = false;
    private var mDirty as Boolean = true;
    private var mFaces as Array<String>;
    private var mFonts as Dictionary<String, Graphics.FontType>;
    private var mWidths as Dictionary<String, Number>;
    private var mTexts as Dictionary<String, String>;

    function initialize(cfg as CycloneConfig) {
        mCfg = cfg;
        mSettings = cfg.layoutSection("caption");
        mFaces = [] as Array<String>;
        mFonts = {} as Dictionary<String, Graphics.FontType>;
        mWidths = {} as Dictionary<String, Number>;
        mTexts = {} as Dictionary<String, String>;
        mDefaultText = WatchUi.loadResource(Rez.Strings.DefaultCaption) as String;
        refresh();
    }

    function layout(screen as Number) as Void {
        mScreen = screen;
        invalidate();
    }

    private function invalidate() as Void {
        mDirty = true;
    }

    function refresh() as Void {
        var raw = Properties.getValue(mSettings["textProperty"] as String);
        var hide = Properties.getValue(mSettings["hideProperty"] as String);
        var value = "";
        if (raw instanceof String) {
            value = raw as String;
        }
        var isHidden = hide instanceof Boolean && (hide as Boolean);
        if (!mDirty && isHidden == mHidden && value.equals(mPrevious)) {
            return;
        }
        mPrevious = value;
        mHidden = isHidden;
        mDirty = false;
        mFonts = {} as Dictionary<String, Graphics.FontType>;
        mWidths = {} as Dictionary<String, Number>;
        mTexts = {} as Dictionary<String, String>;
        mText = normalize(value);
        if (mText.length() == 0) {
            mText = mDefaultText;
        }
        mFaces = selectFaces(mText);
    }

    private function isSpace(ch as String) as Boolean {
        return (mSettings["whitespace"] as String).find(ch) != null;
    }

    private function normalize(value as String) as String {
        var chars = value.toCharArray();
        var first = 0;
        var last = chars.size() - 1;
        while (first <= last && isSpace(chars[first].toString())) {
            first++;
        }
        while (last >= first && isSpace(chars[last].toString())) {
            last--;
        }
        var result = "";
        for (var i = first; i <= last; i++) {
            var ch = chars[i].toString();
            if (isSpace(ch)) {
                ch = mCfg.str("space");
            }
            result += ch;
        }
        return result;
    }

    private function selectFaces(value as String) as Array<String> {
        var range = mSettings["wideCharacterRange"] as Array<Number>;
        var chars = value.toCharArray();
        var useWide = true;
        for (var i = 0; i < chars.size(); i++) {
            var code = chars[i].toNumber();
            if (code < range[0] || code > range[1]) {
                useWide = false;
                break;
            }
        }
        var fallback = mSettings["fallbackFace"] as String;
        if (useWide) {
            return [mSettings["wideFace"] as String, fallback] as Array<String>;
        }
        return [fallback] as Array<String>;
    }

    private function createFont(fontSize as Number) as Graphics.VectorFont? {
        if (Graphics has :getVectorFont) {
            return Graphics.getVectorFont({:face => mFaces, :size => fontSize});
        }
        return null;
    }

    private function number(values as Dictionary, key as String) as Float {
        return (values[key] as Numeric).toFloat();
    }

    private function availableWidth(mode as Dictionary, fontSize as Number) as Number {
        var centerY = number(mode, "y") * mScreen;
        var halfHeight = fontSize * number(mSettings, "glyphHeightRatio") / 2;
        var radius = number(mode, "radius") * mScreen;
        var shift = number(mode, "shiftMargin") * mScreen;
        var dy = mScreen / 2.0 - (centerY - halfHeight) + shift;
        var available = 0;
        if (dy < radius) {
            available = (2 * Math.sqrt(radius * radius - dy * dy) - 2 * shift).toNumber();
        }
        var maximum = Math.round(number(mode, "maxWidth") * mScreen).toNumber();
        return available < maximum ? available : maximum;
    }

    private function fits(dc as Graphics.Dc, mode as Dictionary,
            candidate as Graphics.VectorFont, fontSize as Number, value as String) as Boolean {
        var maxHeight = number(mode, "maxHeight") * mScreen;
        var height = fontSize * number(mSettings, "glyphHeightRatio");
        var available = availableWidth(mode, fontSize);
        return available > 0 && height <= maxHeight
            && dc.getTextWidthInPixels(value, candidate) <= available;
    }

    private function prefix(length as Number, suffix as String) as String {
        var part = mText.substring(0, length);
        if (part == null) {
            return "";
        }
        var chars = (part as String).toCharArray();
        var last = chars.size() - 1;
        while (last >= 0 && isSpace(chars[last].toString())) {
            last--;
        }
        if (last < 0) {
            return "";
        }
        var trimmed = (part as String).substring(0, last + 1);
        if (trimmed == null) {
            return "";
        }
        return (trimmed as String) + suffix;
    }

    private function truncate(dc as Graphics.Dc, mode as Dictionary,
            candidate as Graphics.VectorFont, fontSize as Number) as String {
        var suffix = mSettings["ellipsis"] as String;
        var low = 1;
        var high = mText.length() - 1;
        var best = "";
        while (low <= high) {
            var middle = low + (high - low) / 2;
            var trial = prefix(middle, suffix);
            if (trial.length() > 0 && fits(dc, mode, candidate, fontSize, trial)) {
                best = trial;
                low = middle + 1;
            } else {
                high = middle - 1;
            }
        }
        if (best.length() == 0) {
            var first = prefix(1, "");
            if (first.length() > 0 && fits(dc, mode, candidate, fontSize, first)) {
                best = first;
            }
        }
        return best;
    }

    private function prepare(dc as Graphics.Dc, name as String) as Void {
        var mode = mSettings[name] as Dictionary;
        mTexts[name] = "";
        if (mText.equals(mDefaultText)) {
            var resource = Rez.Fonts.FontCaptionAod;
            if (name.equals(mSettings["mainMode"] as String)) {
                resource = Rez.Fonts.FontCaptionMain;
            }
            mFonts[name] = WatchUi.loadResource(resource) as Graphics.FontType;
            var defaultSize = Math.round(number(mode, "fontSize") * mScreen).toNumber();
            mWidths[name] = availableWidth(mode, defaultSize);
            mTexts[name] = mText;
            return;
        }
        var fontSize = Math.round(number(mode, "fontSize") * mScreen).toNumber();
        if (fontSize < 1) {
            fontSize = 1;
        }
        var candidate = createFont(fontSize);
        if (candidate == null) {
            System.println(WatchUi.loadResource(Rez.Strings.CaptionFontUnavailable) as String);
            return;
        }
        var displayed = mText;
        if (!fits(dc, mode, candidate, fontSize, mText)) {
            var low = 1;
            var high = fontSize - 1;
            var best = null as Graphics.VectorFont?;
            var bestSize = 1;
            while (low <= high) {
                var middle = low + (high - low) / 2;
                var trial = createFont(middle);
                if (trial != null && fits(dc, mode, trial, middle, mText)) {
                    best = trial;
                    bestSize = middle;
                    low = middle + 1;
                } else {
                    high = middle - 1;
                }
            }
            if (best != null) {
                candidate = best;
                fontSize = bestSize;
            } else {
                if (fontSize > 1) {
                    fontSize = 1;
                    candidate = createFont(fontSize);
                }
                if (candidate != null) {
                    displayed = truncate(dc, mode, candidate, fontSize);
                }
            }
        }
        if (candidate != null && displayed.length() > 0) {
            mFonts[name] = candidate;
            mWidths[name] = availableWidth(mode, fontSize);
            mTexts[name] = displayed;
        }
    }

    function draw(dc as Graphics.Dc, name as String, centerX as Number, offsetY as Number) as Void {
        if (mHidden || mScreen == 0) {
            return;
        }
        if (!mTexts.hasKey(name)) {
            prepare(dc, name);
        }
        var selected = mFonts[name];
        var available = mWidths[name];
        var displayed = mTexts[name];
        if (selected == null || available == null || available <= 0
                || displayed == null || displayed.length() == 0) {
            return;
        }
        var mode = mSettings[name] as Dictionary;
        var centerY = Math.round(number(mode, "y") * mScreen).toNumber() + offsetY;
        var maxHeight = Math.round(number(mode, "maxHeight") * mScreen).toNumber();
        dc.setColor(mCfg.color(mode["color"] as String), Graphics.COLOR_TRANSPARENT);
        dc.setClip(centerX - available / 2, centerY - maxHeight / 2, available, maxHeight);
        dc.drawText(centerX, centerY, selected, displayed,
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
        dc.clearClip();
    }
}
