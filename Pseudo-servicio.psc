Algoritmo GestionReservaTurnoTecnico
	
	// 1. Declaracion e inicializacion de variables
	Definir nombreCliente, telefonoCliente, zonaElegida, tecnicoAsignado, servicioNombre, fechaTurno, horaTurno, codigoCupon, respuestaMujer Como Caracter;
	Definir opcionZona, opcionServicio, precioBase, duracionMinutos, descuento, precioFinal, cupoDisponible, cupoTecnicaMujer Como Real;
	Definir esClienteVIP, turnoConfirmado, prefiereTecnicaMujer Como Logico;
	
	cupoDisponible <- 1;
	cupoTecnicaMujer <- 1;
	esClienteVIP <- Falso;
	turnoConfirmado <- Falso;
	descuento <- 0;
	precioFinal <- 0;
	
	// 2. Entrada de datos y seleccion de zona (CABA y Provincia de Buenos Aires)
	Escribir "Ingrese su nombre y apellido:";
	Leer nombreCliente;
	
	Escribir "Ingrese su telefono de contacto:";
	Leer telefonoCliente;
	
	Escribir "Seleccione su zona (1: CABA | 2: Zona Norte | 3: Zona Noroeste | 4: Zona Oeste | 5: Zona Sur):";
	Leer opcionZona;
	
	Si opcionZona = 1 Entonces
		zonaElegida <- "CABA (Capital)";
		Escribir "Tecnicos en CABA: Martin Acosta (Hombre) | Sofia Benitez (Tecnica Mujer)";
	Sino
		Si opcionZona = 2 Entonces
			zonaElegida <- "Zona Norte (PBA)";
			Escribir "Tecnicos en Zona Norte: Lucas Pereyra (Hombre) | Valeria Gomez (Tecnica Mujer)";
		Sino
			Si opcionZona = 3 Entonces
				zonaElegida <- "Zona Noroeste (PBA)";
				Escribir "Tecnicos en Zona Noroeste: Gabriel Sosa (Hombre) | Camila Mansilla (Tecnica Mujer)";
			Sino
				Si opcionZona = 4 Entonces
					zonaElegida <- "Zona Oeste (PBA)";
					Escribir "Tecnicos en Zona Oeste: Diego Morales (Hombre) | Florencia Vera (Tecnica Mujer)";
				Sino
					zonaElegida <- "Zona Sur (PBA)";
					Escribir "Tecnicos en Zona Sur: Nicolas Herrera (Hombre) | Luciana Paz (Tecnica Mujer)";
				FinSi
			FinSi
		FinSi
	FinSi
	
	Escribir "Seleccione el servicio (1: Electricidad y Plomeria | 2: Service Aire Acondicionado):";
	Leer opcionServicio;
	
	Escribir "Ingrese la fecha deseada (YYYY-MM-DD):";
	Leer fechaTurno;
	
	Escribir "Ingrese la hora deseada (HH:MM):";
	Leer horaTurno;
	
	Escribir "Desea solicitar una tecnica mujer? (S / N):";
	Leer respuestaMujer;
	
	Si respuestaMujer = "S" O respuestaMujer = "s" Entonces
		prefiereTecnicaMujer <- Verdadero;
	Sino
		prefiereTecnicaMujer <- Falso;
	FinSi
	
	Escribir "Ingrese su codigo de cupon (o deje vacio):";
	Leer codigoCupon;
	
	// 3. Verificacion de disponibilidad (general y de tecnica mujer si aplica)
	Si (cupoDisponible > 0) Y ((prefiereTecnicaMujer = Falso) O (cupoTecnicaMujer > 0)) Entonces
		
		// Asignacion de profesional segun zona y preferencia
		Si prefiereTecnicaMujer = Verdadero Entonces
			Si zonaElegida = "CABA (Capital)" Entonces
				tecnicoAsignado <- "Sofia Benitez (Tecnica Mujer)";
			Sino
				Si zonaElegida = "Zona Norte (PBA)" Entonces
					tecnicoAsignado <- "Valeria Gomez (Tecnica Mujer)";
				Sino
					Si zonaElegida = "Zona Noroeste (PBA)" Entonces
						tecnicoAsignado <- "Camila Mansilla (Tecnica Mujer";
					Sino
						Si zonaElegida = "Zona Oeste (PBA)" Entonces
							tecnicoAsignado <- "Florencia Vera (Tecnica Mujer)";
						Sino
							tecnicoAsignado <- "Luciana Paz (Tecnica Mujer)";
						FinSi
					FinSi
				FinSi
			FinSi
		Sino
			Si zonaElegida = "CABA (Capital)" Entonces
				tecnicoAsignado <- "Martin Acosta";
			Sino
				Si zonaElegida = "Zona Norte (PBA)" Entonces
					tecnicoAsignado <- "Lucas Pereyra";
				Sino
					Si zonaElegida = "Zona Noroeste (PBA)" Entonces
						tecnicoAsignado <- "Gabriel Sosa";
					Sino
						Si zonaElegida = "Zona Oeste (PBA)" Entonces
							tecnicoAsignado <- "Diego Morales";
						Sino
							tecnicoAsignado <- "Nicolas Herrera";
						FinSi
					FinSi
				FinSi
			FinSi
		FinSi
		
		// Asignacion de servicio, precio base y duracion
		Si opcionServicio = 2 Entonces
			servicioNombre <- "Service y Carga de Refrigerante de Aire Acondicionado";
			precioBase <- 28000;
			duracionMinutos <- 90;
		Sino
			servicioNombre <- "Diagnostico y Reparacion Electrica / Plomeria";
			precioBase <- 18000;
			duracionMinutos <- 60;
		FinSi
		
		// 4. Calculo de precio y descuentos
		Si (codigoCupon = "PROMO20") O (esClienteVIP = Verdadero) Entonces
			descuento <- precioBase * 0.20;
		Sino
			descuento <- 0;
		FinSi
		
		precioFinal <- precioBase - descuento;
		
		// 5. Confirmacion y almacenamiento
		turnoConfirmado <- Verdadero;
		Escribir "Reserva Confirmada para ", nombreCliente, ". Total a pagar: $", precioFinal;
		Escribir "Zona: ", zonaElegida, " | Tecnico asignado: ", tecnicoAsignado;
		Escribir "Servicio: ", servicioNombre, " (", duracionMinutos, " min)";
		
	Sino
		
		Escribir "Horario no disponible. Seleccione otra fecha";
		
	FinSi
	
FinAlgoritmo

