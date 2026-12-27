import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.System;

class EpixOceanNotifications {
    private var mKey as String;
    private var mCount as Number = 0;
    private var mVisible as Boolean = false;

    function initialize(cfg as EpixOceanConfig) {
        mKey = cfg.ts("notifications", "storageKey");
        var saved = Storage.getValue(mKey) as Array?;
        if (saved != null) {
            mCount = saved[0] as Number;
            mVisible = saved[1] as Boolean;
        }
        refresh();
    }

    function refresh() as Void {
        var settings = System.getDeviceSettings();
        if (settings != null && settings has :notificationCount
                && settings.notificationCount != null) {
            var count = settings.notificationCount as Number;
            if (count >= 0 && count != mCount) {
                var visible = mVisible;
                if (count == 0) {
                    visible = false;
                } else if (count > mCount) {
                    visible = true;
                }
                save(count, visible);
            }
        }
    }

    function acknowledge() as Void {
        refresh();
        if (mVisible) {
            save(mCount, false);
        }
    }

    function isVisible() as Boolean {
        return mVisible;
    }

    function count() as Number {
        return mCount;
    }

    private function save(count as Number, visible as Boolean) as Void {
        Storage.setValue(mKey, [count, visible]);
        mCount = count;
        mVisible = visible;
    }
}
