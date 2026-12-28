import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.System;

class CycloneNotifications {
    private var mKey as String;
    private var mCount as Number = 0;
    private var mVisible as Boolean = false;

    function initialize(cfg as CycloneConfig) {
        mKey = cfg.ts("notifications", "storageKey");
        var saved = Storage.getValue(mKey);
        if (saved != null) {
            var valid = false;
            if (saved instanceof Array) {
                var values = saved as Array;
                if (values.size() == 2) {
                    var count = values[0];
                    var visible = values[1];
                    if (count instanceof Number && visible instanceof Boolean) {
                        var savedCount = count as Number;
                        var savedVisible = visible as Boolean;
                        if (savedCount >= 0 && (savedCount > 0 || !savedVisible)) {
                            mCount = savedCount;
                            mVisible = savedVisible;
                            valid = true;
                        }
                    }
                }
            }
            if (!valid) {
                Storage.deleteValue(mKey);
            }
        }
        refresh();
    }

    function refresh() as Void {
        update(System.getDeviceSettings());
    }

    function update(settings as System.DeviceSettings?) as Void {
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
