import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class CycloneApp extends Application.AppBase {
    private var mView as CycloneView?;

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new CycloneView();
        mView = view;
        return [ view, new CycloneDelegate(view) ];
    }

    function onSettingsChanged() as Void {
        var view = mView;
        if (view != null) {
            view.settingsChanged();
            WatchUi.requestUpdate();
        }
    }
}
