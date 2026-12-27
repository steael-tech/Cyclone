import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class EpixOceanApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new EpixOceanView();
        return [ view, new EpixOceanDelegate(view) ];
    }
}
