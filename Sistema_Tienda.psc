Algoritmo Sistema_Tienda
	
	Definir usuario, clave Como Cadena
	Definir intentos, opcionMenu, eleccion, i Como Entero
	Definir contadorClientes, contadorProductos, contadorVentas, opcionProductos Como Entero
	Definir opInventario, opVentas, posCliente, posProducto, cantidadCompra, clienteVenta Como Entero
	Definir nombre, identificacion, variablePausa, continuarComprando Como Cadena
	Definir valorVenta, totalVentas, subtotal, totalVentaActual Como Real
	Definir accesoConcedido Como Logico
	Definir nombresProductos Como Cadena
	Definir preciosProductos Como Real
	Definir cantidadesProductos Como Entero
	
	// Arreglos de almacenamiento (Dimensiones)
	Dimension nombresClientes[10]
	Dimension identificacionesClientes[10]
	Dimension nombresProductos[10]
	Dimension preciosProductos[10]
	Dimension cantidadesProductos[10]
	Dimension clienteVenta[20]
	Dimension totalVenta[20]
	
	// Inicialización de Contadores 
	intentos <- 0
	contadorClientes <- 1   
	contadorProductos <- 1  
	contadorVentas <- 1     
	totalVentas <- 0
	opcionMenu <- 0
	accesoConcedido <- Falso
	
	Mientras (intentos < 2) Y (accesoConcedido = Falso) Hacer
		Escribir "===== INICIO DE SESION ====="
		Escribir "Usuario:"
		Leer usuario
		Escribir "Contrasena:"
		Leer clave
		
		Si usuario = "admin" Y clave = "1234" Entonces
			accesoConcedido <- Verdadero
			Escribir "Inicio de sesion exitoso"
			Limpiar Pantalla
		Sino
			intentos <- intentos + 1
			Escribir "Usuario o contrasena incorrectos."
			Si intentos = 2 Entonces
				Escribir "Ha superado el numero maximo de intentos. Acceso denegado."
			FinSi
		FinSi
	FinMientras
	
	Si accesoConcedido = Verdadero Entonces
		Escribir "Bienvenido al sistema de cafeterias SENA-Yamboró"
		Escribir ""
		
		Mientras opcionMenu <> 5 Hacer
			Escribir "===== MENU PRINCIPAL ====="
			Escribir "1. Clientes"
			Escribir "2. Productos"
			Escribir "3. Inventario"
			Escribir "4. Ventas"
			Escribir "5. Salir"
			Escribir "Seleccione de 1 a 5 la opción que deseas realizar:"
			Leer opcionMenu
			
			// --- OPCIÓN 1: CLIENTES ---
			Si opcionMenu = 1 Entonces
				eleccion <- 0
				Mientras eleccion <> 3 Hacer
					Limpiar Pantalla
					Escribir "==== CLIENTE ===="
					Escribir "1. Registrar cliente"
					Escribir "2. Lista de clientes"
					Escribir "3. Regresar al menú principal"
					Escribir "Seleccione de 1 a 3 la opción que deseas realizar:"
					Leer eleccion
					
					Si eleccion = 1 Entonces
						Si contadorClientes <= 10 Entonces
							Escribir "---- REGISTRAR CLIENTE ----"
							Escribir "Ingresa el nombre completo del cliente:"
							Leer nombre
							Escribir "Ingresa el número de identificación:"
							Leer identificacion
							
							nombresClientes[contadorClientes] <- nombre
							identificacionesClientes[contadorClientes] <- identificacion
							contadorClientes <- contadorClientes + 1
							Escribir "¡Cliente registrado con éxito!"
						Sino
							Escribir "Error: El almacenamiento de clientes está lleno (Máximo 10)."
						FinSi
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
					
					Si eleccion = 2 Entonces
						Escribir "---- LISTA DE CLIENTES ----"
						Si contadorClientes = 1 Entonces
							Escribir "No hay clientes registrados en el sistema aún."
						Sino
							Para i <- 1 Hasta contadorClientes - 1 Hacer
								Escribir "Cliente #", i, " - Nombre: ", nombresClientes[i], " | ID: ", identificacionesClientes[i]
							FinPara
						FinSi
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
				FinMientras
			FinSi
			
			// --- OPCIÓN 2: PRODUCTOS ---
			Si opcionMenu = 2 Entonces
				opcionProductos <- 0
				Mientras opcionProductos <> 2 Hacer
					Limpiar Pantalla
					Escribir "==== PRODUCTOS ===="
					Escribir "1. Registrar producto"
					Escribir "2. Regresar al menú principal"
					Escribir "Seleccione la opción que deseas realizar:"
					Leer opcionProductos
					
					Si opcionProductos = 1 Entonces
						Si contadorProductos > 10 Entonces
							Escribir "No se pueden registrar más productos. Límite alcanzado (10)."
						Sino
							Escribir "---- REGISTRAR PRODUCTO ----"
							Escribir "Nombre del producto: "
							Leer nombresProductos[contadorProductos]
							
							Escribir "Precio del producto: "
							Leer preciosProductos[contadorProductos]
							Mientras preciosProductos[contadorProductos] < 0 Hacer
								Escribir "El precio no puede ser negativo. Ingrese de nuevo: "
								Leer preciosProductos[contadorProductos]
							FinMientras
							
							Escribir "Cantidad disponible en inventario: "
							Leer cantidadesProductos[contadorProductos]
							Mientras cantidadesProductos[contadorProductos] < 0 Hacer
								Escribir "La cantidad no puede ser negativa. Ingrese de nuevo: "
								Leer cantidadesProductos[contadorProductos]
							FinMientras
							
							contadorProductos <- contadorProductos + 1
							Escribir "Producto registrado con éxito."
						FinSi
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
				FinMientras
			FinSi
			
			// --- OPCIÓN 3: INVENTARIO ---
			Si opcionMenu = 3 Entonces
				opInventario <- 0
				
				Mientras opInventario <> 3 Hacer
					Limpiar Pantalla
					Escribir "==== INVENTARIO ===="
					Escribir "1. Ver inventario"
					Escribir "2. Productos con poco stock"
					Escribir "3. Regresar al menu principal"
					Escribir "Seleccione de 1 a 3 la opcion que deseas realizar:"
					Leer opInventario
					
					Si opInventario = 1 Entonces
						Si contadorProductos = 1 Entonces
							Escribir "No hay productos registrados."
						SiNo
							Escribir "===== INVENTARIO ====="
							Para i <- 1 Hasta contadorProductos - 1 Hacer
								Escribir "Producto: ", nombresProductos[i]
								Escribir "Precio: $", preciosProductos[i]
								Escribir "Cantidad: ", cantidadesProductos[i]
								Escribir "----------------------------"
							FinPara
						FinSi
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
					
					Si opInventario = 2 Entonces
						Si contadorProductos = 1 Entonces
							Escribir "No hay productos registrados."
						SiNo
							Escribir "===== ALERTAS ====="
							Para i <- 1 Hasta contadorProductos - 1 Hacer
								Si cantidadesProductos[i] <= 5 Entonces
									Escribir nombresProductos[i], " tiene poco inventario."
								FinSi
							FinPara
						FinSi
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
				FinMientras
			FinSi
			
			// --- OPCIÓN 4: VENTAS 
			Si opcionMenu = 4 Entonces
				opVentas <- 0
				
				Mientras opVentas <> 4 Hacer
					Limpiar Pantalla
					Escribir "==== VENTAS ===="
					Escribir "1. Registrar venta"
					Escribir "2. Ventas realizadas"
					Escribir "3. Total ventas $"
					Escribir "4. Regresar al menu principal"
					Escribir "Seleccione de 1 a 4 la opcion que deseas realizar:"
					Leer opVentas
					
					Si opVentas = 1 Entonces
						// Validaciones iniciales
						Si contadorClientes = 1 Entonces
							Escribir "Error: No hay clientes registrados en el sistema."
						SiNo
							Si contadorProductos = 1 Entonces
								Escribir "Error: No hay productos registrados en el inventario."
							SiNo
								Si contadorVentas > 20 Entonces
									Escribir "Error: Se ha alcanzado el límite máximo de 20 ventas."
								SiNo
									Escribir "---- SELECCIONAR CLIENTE ----"
									Para i <- 1 Hasta contadorClientes - 1 Hacer
										Escribir i, ". ", nombresClientes[i], " (ID: ", identificacionesClientes[i], ")"
									FinPara
									Escribir "Seleccione el número del cliente que realiza la compra:"
									Leer posCliente
									
									Si posCliente < 1 O posCliente >= contadorClientes Entonces
										Escribir "Cliente inválido."
										
									SiNo
										totalVentaActual <- 0
										continuarComprando <- "SI"
										
										// Ciclo para agregar productos
										Mientras continuarComprando = "SI" O continuarComprando = "si" Hacer
											Limpiar Pantalla
											Escribir "Cliente actual: ", nombresClientes[posCliente]
											Escribir "=== PRODUCTOS DISPONIBLES ==="
											Para i <- 1 Hasta contadorProductos - 1 Hacer
												Escribir i, ". ", nombresProductos[i], " - $", preciosProductos[i], " [Stock: ", cantidadesProductos[i], "]"
											FinPara
											
											Escribir "Seleccione el número del producto a comprar:"
											Leer posProducto
											
											Si posProducto < 1 O posProducto >= contadorProductos Entonces
												Escribir "Producto no válido."
											SiNo
												Escribir "Ingrese la cantidad a comprar:"
												Leer cantidadCompra
												
												// Validaciones de cantidad e inventario
												Si cantidadCompra <= 0 Entonces
													Escribir "¡Error! La cantidad debe ser mayor a cero."
													
												SiNo
													Si cantidadCompra > cantidadesProductos[posProducto] Entonces
														Escribir "¡Error! Stock insuficiente. Solo quedan ", cantidadesProductos[posProducto], " unidades."
														
													SiNo
														// Procesamiento y cálculo
														subtotal <- preciosProductos[posProducto] * cantidadCompra
														totalVentaActual <- totalVentaActual + subtotal
														
														// Descontar del inventario
														cantidadesProductos[posProducto] <- cantidadesProductos[posProducto] - cantidadCompra
														Escribir "¡Producto añadido exitosamente!. El subtotal actual es: $", totalVentaActual
													FinSi
												FinSi
											FinSi
											
											Escribir "¿Desea agregar otro producto a esta venta? (SI/NO):"
											Leer continuarComprando
										FinMientras
										
										// Guardar los datos de la venta en los arreglos
										clienteVenta[contadorVentas] <- posCliente
										totalVenta[contadorVentas] <- totalVentaActual
										
										// Acumular al dinero general de la caja
										totalVentas <- totalVentas + totalVentaActual
										contadorVentas <- contadorVentas + 1
										
										// Mensaje de venta
										Escribir "--------------------------------------"
										Escribir "¡Venta registrada con éxito!"
										Escribir "Total de la factura: $", totalVentaActual
										Escribir "--------------------------------------"
									FinSi
								FinSi
							FinSi
						FinSi
						
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
					
					Si opVentas = 2 Entonces
						Escribir "===== HISTORIAL DE VENTAS REALIZADAS ====="
						
						Si contadorVentas = 1 Entonces
							Escribir "No se han procesado ventas en el sistema todavía."
							
						SiNo
							Para i <- 1 Hasta contadorVentas - 1 Hacer
								posCliente <- clienteVenta[i]
								Escribir "Factura #", i
								Escribir "Cliente: ", nombresClientes[posCliente] 
								Escribir "Número de editentificación: ", identificacionesClientes[posCliente]
								Escribir "Total venta: $", totalVenta[i]
							FinPara
						FinSi
						
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
					
					Si opVentas = 3 Entonces
						Escribir "===== TOTAL DE VENTAS ====="
						Escribir "Dinero total en ventas realizadas: $", totalVentas
						Escribir "Cantidad de facturas emitidas: ", contadorVentas - 1
						Escribir "Presione Enter para continuar..."
						Leer variablePausa
					FinSi
					
				FinMientras
			FinSi
		FinMientras
	FinSi
FinAlgoritmo
