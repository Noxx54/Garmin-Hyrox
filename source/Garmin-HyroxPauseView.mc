import Toybox.Graphics;
import Toybox.WatchUi;

class Garmin_HyroxPauseView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    function onUpdate(dc as Dc) as Void {
        //View.onUpdate(dc);
        dc.clear();         //Nettoyage de l'écran
        
        var bitmap = WatchUi.loadResource(Rez.Drawables.fondpause); //Chargement du fond d'écran
        dc.drawBitmap(0, 0, bitmap);            //Affichage du fond d'écran

     
    }
}