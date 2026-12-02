Algoritmo MesaDePartesDigital
	Definir nums, total, opcion Como Entero
	Definir dnis, asuntos, estados Como Cadena
	Dimensionar nums(100), dnis(100), asuntos(100), estados(100)
	total <- 0
	cargar_expedientes(total)
	Repetir
		Escribir ''
		Escribir '=== MESA DE PARTES DIGITAL ==='
		Escribir '1. Registrar solicitud'
		Escribir '2. Validar solicitud'
		Escribir '3. Buscar expediente por codigo'
		Escribir '4. Ordenar expedientes por codigo'
		Escribir '5. Listar expedientes'
		Escribir '0. Guardar y salir'
		Leer opcion
		Según opcion Hacer
			1:
				registrar_expediente(nums,dnis,asuntos,estados,total)
			2:
				validar_expediente(nums,estados,total)
			3:
				buscar_expediente(nums,dnis,asuntos,estados,total)
			4:
				ordenar_por_codigo(nums,dnis,asuntos,estados,total)
			5:
				listar_expedientes(nums,dnis,asuntos,estados,total)
			0:
				guardar_expedientes(total)
				Escribir 'Hasta luego'
			De Otro Modo:
				Escribir 'ERROR: Opcion incorrecta.'
		FinSegún
	Hasta Que opcion=0
FinAlgoritmo

// ===================== ARCHIVOS (simulados) =====================
Función cargar_expedientes(total Por Referencia)
	// En Python: leer datos/expedientes.json
	total <- 0
FinFunción

Función guardar_expedientes(total)
	// En Python: escribir datos/expedientes.json
	Escribir 'Datos guardados en expedientes.json'
FinFunción

// ===================== VALIDACIONES =====================
Función ok <- solo_digitos(texto)
	Definir ok, encontrado Como Lógico
	Definir i, k Como Entero
	ok <- Longitud(texto)>0
	Para i<-1 Hasta Longitud(texto) Hacer
		encontrado <- Falso
		Para k<-1 Hasta 10 Hacer
			Si Subcadena(texto,i,i)=Subcadena('0123456789',k,k) Entonces
				encontrado <- Verdadero
			FinSi
		FinPara
		Si  NO encontrado Entonces
			ok <- Falso
		FinSi
	FinPara
FinFunción

Función numero <- numero_de_codigo(codigo)
	// "E-12" -> 12. Devuelve -1 si el formato es incorrecto.
	Definir numero Como Entero
	Definir resto Como Cadena
	numero <- -1
	Si Longitud(codigo)>=3 Y Longitud(codigo)<=8 Entonces
		Si Mayusculas(Subcadena(codigo,1,2))='E-' Entonces
			resto <- Subcadena(codigo,3,Longitud(codigo))
			Si solo_digitos(resto) Entonces
				Si ConvertirANumero(resto)>0 Entonces
					numero <- ConvertirANumero(resto)
				FinSi
			FinSi
		FinSi
	FinSi
FinFunción

// ===================== REGISTRAR =====================
Función registrar_expediente(nums,dnis,asuntos,estados,total Por Referencia)
	Definir dni, asunto Como Cadena
	Definir siguiente, i Como Entero
	Definir dni_ok Como Lógico
	Si total>=100 Entonces
		Escribir 'ERROR: No hay espacio para mas expedientes.'
	SiNo
		Repetir
			Escribir 'Ingrese DNI (8 digitos):'
			Leer dni
			dni_ok <- Longitud(dni)=8
			Si dni_ok Entonces
				dni_ok <- solo_digitos(dni)
			FinSi
			Si  NO dni_ok Entonces
				Escribir 'ERROR: El DNI debe tener exactamente 8 digitos numericos.'
			FinSi
		Hasta Que dni_ok
		Repetir
			Escribir 'Ingrese asunto de la solicitud:'
			Leer asunto
			Si Longitud(asunto)=0 Entonces
				Escribir 'ERROR: El asunto no puede estar vacio.'
			FinSi
		Hasta Que Longitud(asunto)>0
		// El nuevo numero es el mayor existente + 1
		siguiente <- 1
		Para i<-1 Hasta total Hacer
			Si nums[i]>=siguiente Entonces
				siguiente <- nums[i]+1
			FinSi
		FinPara
		total <- total+1
		nums[total] <- siguiente
		dnis[total] <- dni
		asuntos[total] <- asunto
		estados[total] <- 'PENDIENTE'
		Escribir 'Solicitud registrada con codigo E-', siguiente
	FinSi
FinFunción

// ===================== VALIDAR =====================
Función validar_expediente(nums,estados,total)
	Definir codigo Como Cadena
	Definir numero, pos, i Como Entero
	Si total=0 Entonces
		Escribir 'No hay expedientes registrados.'
	SiNo
		Escribir 'Ingrese codigo del expediente (ej. E-3):'
		Leer codigo
		numero <- numero_de_codigo(codigo)
		Si numero=-1 Entonces
			Escribir 'ERROR: Formato de codigo incorrecto.'
		SiNo
			pos <- 0
			Para i<-1 Hasta total Hacer
				Si nums[i]=numero Entonces
					pos <- i
				FinSi
			FinPara
			Si pos=0 Entonces
				Escribir 'ERROR: Expediente no encontrado.'
			SiNo
				Si estados[pos]='PENDIENTE' Entonces
					estados[pos] <- 'VALIDADO'
					Escribir 'Expediente E-', numero, ' validado correctamente.'
				SiNo
					Escribir 'El expediente ya estaba validado.'
				FinSi
			FinSi
		FinSi
	FinSi
FinFunción

// ===================== BUSCAR =====================
Función buscar_expediente(nums,dnis,asuntos,estados,total)
	Definir codigo Como Cadena
	Definir numero, pos, i Como Entero
	Escribir 'Ingrese codigo a buscar (ej. E-3):'
	Leer codigo
	numero <- numero_de_codigo(codigo)
	Si numero=-1 Entonces
		Escribir 'ERROR: Formato de codigo incorrecto.'
	SiNo
		pos <- 0
		Para i<-1 Hasta total Hacer
			Si nums[i]=numero Entonces
				pos <- i
			FinSi
		FinPara
		Si pos=0 Entonces
			Escribir 'Expediente no encontrado.'
		SiNo
			Escribir 'Codigo : E-', nums[pos]
			Escribir 'DNI    : ', dnis[pos]
			Escribir 'Asunto : ', asuntos[pos]
			Escribir 'Estado : ', estados[pos]
		FinSi
	FinSi
FinFunción

// ===================== ORDENAR (burbuja) =====================
Función ordenar_por_codigo(nums,dnis,asuntos,estados,total)
	Definir i, j, auxNum Como Entero
	Definir auxTexto Como Cadena
	Para i<-1 Hasta total-1 Hacer
		Para j<-1 Hasta total-i Hacer
			Si nums[j]>nums[j+1] Entonces
				auxNum <- nums[j]
				nums[j] <- nums[j+1]
				nums[j+1]<-auxNum
				auxTexto <- dnis[j]
				dnis[j] <- dnis[j+1]
				dnis[j+1]<-auxTexto
				auxTexto <- asuntos[j]
				asuntos[j] <- asuntos[j+1]
				asuntos[j+1]<-auxTexto
				auxTexto <- estados[j]
				estados[j] <- estados[j+1]
				estados[j+1]<-auxTexto
			FinSi
		FinPara
	FinPara
	Escribir 'Expedientes ordenados por codigo.'
FinFunción

// ===================== LISTAR =====================
Función listar_expedientes(nums,dnis,asuntos,estados,total)
	Definir i Como Entero
	Si total=0 Entonces
		Escribir 'No hay expedientes registrados.'
	SiNo
		Escribir '--- LISTA DE EXPEDIENTES (', total, ') ---'
		Para i<-1 Hasta total Hacer
			Escribir 'E-', nums[i], ' | DNI: ', dnis[i], ' | ', asuntos[i], ' | ', estados[i]
		FinPara
	FinSi
FinFunción
