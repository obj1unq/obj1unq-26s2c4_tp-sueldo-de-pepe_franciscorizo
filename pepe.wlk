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
    
    method bonoPresentismo(tipoDeBono) {
      return tipoDeBono.calcular(categoria.sueldoNeto(), faltas)
    }
    
    method asignarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }
    
    method asignarBonoResultados(tipo) {
       tipoBonoResultados = tipo
    }
    
    method asignarBonoPresentismo(tipo) {
       tipoBonoPresentismo = tipo
    }
    
    method asignarFaltas(cantidad) {
       faltas = cantidad
    }

}

object moria {
  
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

