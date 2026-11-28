import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Timer;
import Toybox.Lang;
import Toybox.ActivityRecording;
import Toybox.Activity;
import Toybox.System;
import Toybox.FitContributor;


class Garmin_HyroxTrainingView extends WatchUi.View {

// les variables 

    var activitySession;
  //  var lapModeField;
    var currentStation = 0;
    var totalSeconds = 0;
    var stationSeconds = 0;
    var nomStation = "";
    var workouttimer;
    var stations as Array<String> = [
    "Running 1",
    "Ski Erg",
    "Running 2",
    "Sled Push",
    "Running 3",
    "Sled Pull",
    "Running 4",
    "Burpee's",
    "Running 5",
    "Rowing",
    "Running 6",
    "Farmer's Carry",
    "Running 7",
    "Sandbag Lunges",
    "Running 8",
    "Wall Balls"
];


    var enabledStations as Array<Boolean> = [];
    var workoutStations as Array<String> = [];
    var heartRate = 0;
    var stationTimes as Array<Number> = [];
    var roxzoneState = false;
    var roxzoneTimes as Array<Number> = [];
    var roxzonesecond = 0;

    // fin des variables

    
    // fonction qui initialise la vue et lance le timer
    function initialize() {
        View.initialize();       
        startWorkoutTimer();
        
    }

    // fonction qui démarre le timer
    function startWorkoutTimer() {
        if (workouttimer == null) {
            workouttimer = new Timer.Timer();
        }
       workouttimer.start(method(:onTimer), 1000, true);
    }

    // fonction qui s'execute a chaque tick du timer
    function onTimer() as Void {
    
            totalSeconds++;
            if(roxzoneState == false){
            stationSeconds++;

           }
            else{
                roxzonesecond++;
                
            }
            WatchUi.requestUpdate();
        
    }
    //fonction qui relance le timer apres la pause
    function onShow() as Void {
        

    if (workouttimer != null) {
        startWorkoutTimer();
    }
}

    //Fin de fontion qui relance le timer


// fonction qui retourne le temps écoulé formatté de la station actuelle
    function getStationTime() as Lang.String {

    var minutes = stationSeconds / 60;
    var seconds = stationSeconds % 60;

    if (seconds < 10) {
        return minutes + ":0" + seconds;
    }

    return minutes + ":" + seconds;
}
//Fonction qui ajoute le temps en roxzone
function getRoxzoneTime() as Lang.String {

    var minutes = roxzonesecond / 60;
    var seconds = roxzonesecond % 60;

    if (seconds < 10) {
        return minutes + ":0" + seconds;
    }

    return minutes + ":" + seconds;
}
// fonction qui retourne le temps total écoulé formatté
  function getTotalTime() as Lang.String {

    var minutes = totalSeconds / 60;
    var seconds = totalSeconds % 60;

    if (seconds < 10) {
        return minutes + ":0" + seconds;
    }

    return minutes + ":" + seconds;
}

    //fonction de creation d'activité et lancement de celle-ci
    function startActivity() as Void {
        activitySession = ActivityRecording.createSession({
        :name => "HYROX",
       //:sport => Activity.SPORT_GENERIC
        :sport => Activity.SPORT_HIIT,
        :subSport => Activity.SUB_SPORT_HIIT
        
    });

    //ajout du type de sport a l'activité exportée sur Garmin Connect
    //lapModeField = activitySession.createField(
    //"MODE",
   // 0,
   // FitContributor.DATA_TYPE_UINT8,
    //{
    //    :count => 1,
    //    :mesgType => FitContributor.MESG_TYPE_LAP,
    //    :units => "",
    //    :nativeNum => 0
   // }
//);
    //Fin de l'ajout du type de sport a l'activité exportée sur Garmin Connect

    //Demarrage de l'activité
    activitySession.start();
    }
    //find e la fonction de creatione t lancement d'activité

//Fonction qui séléctione les activité
function buildWorkoutStations() as Void {

    workoutStations = [];

    for (var i = 0; i < stations.size(); i++) {
        if (enabledStations[i]) {
            workoutStations.add(stations[i]);
        }
    }
}
//Fin de la fonction de selection

    function onUpdate(dc as Dc) as Void {
      dc.clear();         //Nettoyage de l'écran
        
        var bitmap = WatchUi.loadResource(Rez.Drawables.fondvide); //Chargement du fond d'écran
        dc.drawBitmap(0, 0, bitmap);            //Affichage du fond d'écran


        nomStation = workoutStations[currentStation];
        //Récuperation de la FC
        
        var info = Activity.getActivityInfo();

        if (info.currentHeartRate != null) {
        heartRate = info.currentHeartRate;

        // Fin de la récupération de la FC
        }
        
        
        var width = dc.getWidth();
        var height = dc.getHeight();

    
        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );
        dc.drawText(
            width / 2,
            height / 5 - 15,
            Graphics.FONT_TINY,
            "Temps total : "+ getTotalTime(),
              Graphics.TEXT_JUSTIFY_CENTER
        );
        if(roxzoneState == false){
        dc.drawText(
            width / 2,
            height * 2 / 5 - 15,
            Graphics.FONT_TINY,
            "Station: " + (currentStation + 1) +" / " + workoutStations.size() + " " + nomStation,              
            Graphics.TEXT_JUSTIFY_CENTER
        );

        
        dc.drawText(
            width / 2,
            height * 3 / 5 - 15,
            Graphics.FONT_TINY,
            "Temps Station : "+ getStationTime(),
              Graphics.TEXT_JUSTIFY_CENTER
        );
        }
        else{
            dc.drawText(
            width / 2,
            height * 2 / 5 - 15,
            Graphics.FONT_TINY,
            "Roxzone -> " + workoutStations[currentStation + 1],              
            Graphics.TEXT_JUSTIFY_CENTER
        );
            dc.drawText(
            width / 2,
            height * 3 / 5 - 15,
            Graphics.FONT_TINY,
            "Temps Roxzone : "+ getRoxzoneTime(),
              Graphics.TEXT_JUSTIFY_CENTER
        );
        }   

        //Affichage de la fréquence cardiaque
        dc.drawText( 
             width / 2,
            height * 4 / 5 - 15,
            Graphics.FONT_TINY,
            " ♥ " + heartRate + " BPM",
            Graphics.TEXT_JUSTIFY_CENTER
);
        // Affichage de la progression en arc en bas de l'écran
var totalStations = workoutStations.size();

var centerX = width / 2;
var centerY = height / 2;

var radius = width / 2 - 20;

// Arc inférieur : de 30° à 150° autour du bas
var startAngle = 30.0;
var endAngle = 150.0;

for (var i = 0; i < totalStations; i++) {

    var angle = endAngle - ((endAngle - startAngle) * i / (totalStations - 1));

    var radians = angle * Math.PI / 180;

    var x = centerX + radius * Math.cos(radians);
    var y = centerY + radius * Math.sin(radians);

    if (i <= currentStation) {

        dc.setColor(
            Graphics.COLOR_YELLOW,
            Graphics.COLOR_WHITE
        );

        dc.fillCircle(
            x,
            y,
            4
        );

    } else {

        dc.setColor(
            Graphics.COLOR_WHITE,
            Graphics.COLOR_TRANSPARENT
        );

        dc.drawCircle(
            x,
            y,
            3
        );
    }
}
// Fin affichage progression
        
 

    }
}