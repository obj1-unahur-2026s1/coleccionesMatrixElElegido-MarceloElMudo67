import pasajeros.*

object nave {
    const property pasajeros = [neo, morfeo, triniti]

    method subirALaNave(unPasajero) {
        if (pasajeros.contains(unPasajero)) {
            self.error ("El pasajero ya esta en la nave")
            
        }
        pasajeros.add(unPasajero)
    } 

    method bajarseDeLaNave(unPasajero) {
        if (!self.estaEnLaNave(unPasajero)) {
            self.error ("El pasajero no esta en la nave")
        }
        pasajeros.remove(unPasajero)
    }

    method estaEnLaNave(unPasajero) {
        return pasajeros.contains(unPasajero)
    }

    method cantidadDePasajeros(){
        return pasajeros.size()
    }

    method pasajeroDeMayorVitalidad() {
        return pasajeros.max({p=> p.vitalidad()})

    }

    method estaElElegido(){
        return pasajeros.any({p=> p.esElElegido()})

    }

    method chocar() {
        pasajeros.forEach({p=> p.saltar()
                            p.bajarseDeLaNave()})

    }

    method estaEquilibrada(){
        return self.pasajeroDeMayorVitalidad().vitalidad() <=
               self.pasajeroMenorVitalidad().vitalidad() * 2

    }

    method pasajeroMenorVitalidad(){
        return pasajeros.min({p=> p.vitalidad()})
    }

    method acelera(){
        // definir
    }

}
