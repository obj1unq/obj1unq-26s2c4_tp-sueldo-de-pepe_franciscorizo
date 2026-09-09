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
    var categoria = null 
        var tipoBonoResultados = null
  method sueldo(){
    return self.calcularSueldo() 
  }
  method calcularSueldo(){
    return (categoria.sueldoNeto() * 0.30 ) + self.bonoPorResultados(tipoBonoResultados)
  }
      method asignarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }
    method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(categoria.sueldoNeto())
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

object vendedor{
    var sueldoNeto = 16000
    var ventas = 0
    method sueldoNeto() =  sueldoNeto 
    method activarAumentoPorMuchasVentas(){
        sueldoNeto = sueldoNeto * 1.25
    }
        method desactivarAumentoPorMuchasVentas(){
        sueldoNeto = self.sueldoNeto()
    }
    method hayMuchasVentas() {
      if( ventas > 10){
        self.activarAumentoPorMuchasVentas()
      }else{
        self.desactivarAumentoPorMuchasVentas()
      }
    }
}

object medioTiempo {
    var categoria = null 
    method sueldoNeto() =  
  method categoriaBase(categoria) {
     return categoria.sueldoNeto() / 2 
  }
}

object roque {
 var categoria = null
 var sueldo = 0
      var tipoBonoResultados = null
 method sueldoNeto() {
   return  28000
 }
 method sueldo() = self.sueldoNeto() + self.bonoPorResultados(tipoBonoResultados) + 9000

    method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(categoria.sueldoNeto())
    }
        
    method asignarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }
}
object ernesto {
     var categoria = null
     var tipoBonoResultados = null
     var compañero = null 
     method sueldoNeto() {
   return  28000
 }
 method sueldo() = self.sueldoNeto() + self.bonoPorResultados(tipoBonoResultados)

     method bonoPorResultados(tipoDeBono) {
        return tipoDeBono.calcular(categoria.sueldoNeto())
    }
        
    method asignarCategoria(nuevaCategoria) {
       categoria = nuevaCategoria
    }
        method asignarCompañero(nuevoCompañero) {
       categoria = nuevoCompañero
    }
}