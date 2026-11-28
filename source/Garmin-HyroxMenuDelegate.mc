import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class Garmin_HyroxMenuDelegate extends WatchUi.BehaviorDelegate {
    
    var menuView as Garmin_HyroxMenuView;
    //var enabledStations;


    function initialize(view) {
        BehaviorDelegate.initialize();
        menuView = view;
    }

    function onTap(clickEvent as ClickEvent) as Boolean {

    var coordinates = clickEvent.getCoordinates();
    var station  = menuView.selectedStation ;
    var y = coordinates[1];
    var height = menuView.screenHeight;

    if (y < height / 5 + 15) {
    station = menuView.selectedStation;
} else if (y < height * 2 / 5 + 15) {
    station = menuView.selectedStation + 1;
} else if (y < height * 3 / 5 + 15){
    station = menuView.selectedStation + 2;
}
    else {
    station = menuView.selectedStation + 3;
}

    if (menuView.stationEnabled[station]) {
        menuView.stationEnabled[station] = false;
    } else {
        menuView.stationEnabled[station] = true;
    }

    WatchUi.requestUpdate();

    return true;
}

    function onNextPage() as Boolean {

    if (menuView.selectedStation < 12) {
        menuView.selectedStation++;
    }

    WatchUi.requestUpdate();

    return true;
}

function onPreviousPage() as Boolean {

    if (menuView.selectedStation > 0) {
        menuView.selectedStation--;
    }


    WatchUi.requestUpdate();

    return true;
}
function onKey(keyEvent as KeyEvent) as Boolean {
    
    var key = keyEvent.getKey();

    //Si on presse le bouton du haut on passe à l'écran suivant
    if (key == WatchUi.KEY_ENTER) {
    

    var trainingView = new Garmin_HyroxTrainingView();
    trainingView.enabledStations = menuView.stationEnabled;
    trainingView.buildWorkoutStations();
    if (trainingView.workoutStations.size() == 0) {
    return true; // on ne lance rien
}
    trainingView.startActivity();

    WatchUi.pushView(
        trainingView,
        new Garmin_HyroxTrainingDelegate(trainingView),
        WatchUi.SLIDE_UP
    );

    return true;
    
    }
    if (key == WatchUi.KEY_ESC) {
            return false;

    }
   return false;

}
}