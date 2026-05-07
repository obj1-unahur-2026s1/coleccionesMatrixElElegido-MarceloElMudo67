object neo {

    var energia = 100

    method esElElegido() = true

    method saltar(){
        energia = energia * 0.5
    }

    method vitalidad() {
        return energia * 0.1
    }
}

object morfeo {

    var vitalidad = 8

    var estaCansado = false

    method esElElegido() = false

    method saltar() {
        estaCansado = ! estaCansado
        vitalidad = 0.max(vitalidad - 1)

    }
}

object triniti {

    method vitalidad() = 0

    method esElElegido() = false

    method saltar() {}


}