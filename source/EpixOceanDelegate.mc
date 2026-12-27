import Toybox.Complications;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class EpixOceanDelegate extends WatchUi.WatchFaceDelegate {
    private var mView as EpixOceanView;

    function initialize(view as EpixOceanView) {
        WatchFaceDelegate.initialize();
        mView = view;
    }

    function onPress(clickEvent as WatchUi.ClickEvent) as Boolean {
        if (!(Toybox has :Complications) || !(Complications has :exitTo)) {
            System.println(mView.launchUnavailableMessage());
            return false;
        }

        var coords = clickEvent.getCoordinates();
        var candidates = mView.getComplicationTypesAt(coords[0], coords[1]);
        if (candidates == null || candidates.size() == 0) {
            return false;
        }

        for (var i = 0; i < candidates.size(); i++) {
            var compType = candidates[i];
            try {
                var compId = new Complications.Id(compType);
                // Verify that the system currently publishes this complication.
                Complications.getComplication(compId);
                Complications.exitTo(compId);
            } catch (e instanceof Lang.Exception) {
                System.println(e.getErrorMessage());
                continue;
            }
            if (compType == Complications.COMPLICATION_TYPE_NOTIFICATION_COUNT) {
                mView.acknowledgeNotifications();
            }
            return true;
        }
        return false;
    }
}
