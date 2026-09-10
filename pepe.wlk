object pepe {
	var categoria = null
    var faltas = 0
    var tipoBonoResultados = null
    var tipoBonoPresentismo = null
    
    method sueldo() {
        return self.calcularSueldo()
    } 
    
    method calcularSueldo() {
      return categoria.sueldoNeto() + self.bonoPorResultados(tipoBonoResultados) + self.bonoPresentismo(tipoBonoPresentismo)
    }
    
    method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(categoria.sueldoNeto())
    }
    
    method asignarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }
    
    method asignarBonoResultados(tipo) {
       tipoBonoResultados = tipo
    }
    method bonoPresentismo(tipoDeBono) {
      return tipoDeBono.calcular(categoria.sueldoNeto(), faltas)
    }
    
    
    method asignarBonoPresentismo(tipo) {
       tipoBonoPresentismo = tipo
    }
    
    method asignarFaltas(cantidad) {
       faltas = cantidad
    }

}

object moria {
    var categoria = null
    var tipoBonoResultados = null

    method neto() = categoria.sueldoNeto() * 1.3

    method calcularSueldo() {
        return self.neto() + self.bonoPorResultados(tipoBonoResultados)
    }

    method asignarCategoria(nuevaCategoria) {
        categoria = nuevaCategoria
    }

    method asignarBonoResultados(tipo) {
        tipoBonoResultados = tipo
    }

    method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(self.neto())
    }
}
// Bonos por resultados
object porcentaje {
    method calcular(sueldoNeto) = sueldoNeto * 0.10
}

object montoFijo {
    method calcular(sueldoNeto) = 800
}

object nulo {
    method calcular(sueldoNeto) = 0
}

// Bonos por presentismo
object normal {
    method calcular(sueldoNeto, faltas) {
        return if (faltas == 0) 2000
               else if (faltas == 1) 1000
               else 0
    }
}

object ajuste {
    method calcular(sueldoNeto, faltas) = if (faltas == 0) 100 else 0
}

object demagogico {
    method calcular(sueldoNeto, faltas) = if (sueldoNeto < 18000) 500 else 300
}

object nuloPresentismo {
    method calcular(sueldoNeto, faltas) = 0
}

object gerente {
    var sueldoNeto = 15000 
    method sueldoNeto() =  sueldoNeto
}

object cadete {
    var sueldoNeto = 20000
    method sueldoNeto() =  sueldoNeto 
}

object vendedor {
    var base = 16000
    var aumentoActivo = false

    method sueldoNeto() {
        return if (aumentoActivo) base * 1.25 else base
    }

    method activarAumentoPorMuchasVentas() {
        aumentoActivo = true
    }

    method desactivarAumentoPorMuchasVentas() {
        aumentoActivo = false
    }
}

object medioTiempo {
    var categoria = cadete

    method sueldoNeto() = categoria.sueldoNeto() / 2
    
    method categoriaBase(_categoria) {
        categoria = _categoria
  }

}

object roque {
    var neto = 28000
    var tipoBonoResultados = null

    method sueldoNeto() = neto

    method asignarBonoResultados(tipo) {
        tipoBonoResultados = tipo
    }

    method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(self.sueldoNeto())
    }

    method calcularSueldo() {
        return self.sueldoNeto() + self.bonoPorResultados(tipoBonoResultados) + 9000
    }
}
object ernesto {

     var tipoBonoPresentismo = null
     var compañero = null 
     var faltas = 0

     method sueldoNeto() {
   return  compañero.sueldoNeto()
 }
 method calcularSueldo() = self.sueldoNeto() + self.bonoPresentismo(tipoBonoPresentismo) 

    method bonoPresentismo(tipoDeBono) {
      return tipoDeBono.calcular(self.sueldoNeto(), faltas)
    }
    
    
    method asignarBonoPresentismo(tipo) {
       tipoBonoPresentismo = tipo
    }
        
        method asignarCompañero(nuevoCompañero) {
       compañero = nuevoCompañero
    }
        method asignarFaltas(cantidad) {
       faltas = cantidad
    }
}