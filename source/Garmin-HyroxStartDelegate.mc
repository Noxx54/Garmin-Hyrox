import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class Garmin_HyroxStartDelegate extends WatchUi.BehaviorDelegate {
    var hyroxMenu = new Garmin_HyroxMenuView();

    function initialize() {
        BehaviorDelegate.initialize();
    }
    //Fonction de click sur le boutons qui envcoie au prochain ecran 
    function onKey(keyEvent as KeyEvent) as Boolean {

    var key = keyEvent.getKey();
    
    //Si on presse le bouton du haut on passe à l'écran suivant
    if (key == WatchUi.KEY_ENTER) {
WatchUi.pushView(
    hyroxMenu,
    new Garmin_HyroxMenuDelegate(hyroxMenu),
    WatchUi.SLIDE_UP
);

    return true;
}
//Si on press le bouton du bas l'appli se quitte
if (key == WatchUi.KEY_ESC) {
        System.exit();
    }
return false;
//Fin de fonction
    }

function onTap(clickEvent as ClickEvent) as Boolean {
WatchUi.pushView(
    hyroxMenu,
    new Garmin_HyroxMenuDelegate(hyroxMenu),
    WatchUi.SLIDE_UP
);

    return true;
}

    
}