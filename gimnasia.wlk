class Ejercicio {
    var property tiempo 
    var property intensidad
    var property descanso 
    method quemaDeCalorias(){
        100 * (tiempo - descanso) * intensidad
    } 
    method descanso()

    method intensidad()
    method tiempo()
}

class Running inherits Ejercicio{
    override method descanso(){
        return if(self.tiempo()> 20){
               5
        }    
        else{ 
               2
               }     
    }
    override method intensidad(){
        return 1.2
    }
    override method tiempo(){
        return tiempo
    }
    override method quemaDeCalorias(){
        100 * (self.tiempo()-self.descanso())*self.intensidad()
    }
}

class Maraton inherits Running{
    override method intensidad(){
        return 1.5
    }
    override method quemaDeCalorias(){
        (100*(tiempo-descanso)*self.intensidad())*2
    }
}

class Remo inherits Ejercicio{
    override method intensidad(){
        return 1.3
    }
    override method descanso(){
        return self.tiempo()/5
    }
    override method tiempo(){
        return 100
    }
    
}

class RemoDeCompeticion inherits Remo{
    override method intensidad(){
        return 1.7
    }
    override method descanso(){
        return (Remo.descanso() -2).max(2) 
    }
    override method quemaDeCalorias(){
        100*(tiempo-self.descanso())*self.intensidad()
    }
}