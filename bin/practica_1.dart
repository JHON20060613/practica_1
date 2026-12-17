import 'dart:io';

void main() {
  while (true) {
    print('\n==================================================');
    print('   PRÁCTICA CALIFICADA N° 1 - FUNDAMENTOS EN DART');
    print('==================================================');
    print('1. Calculadora de Edad Futura');
    print('2. Conversor de Divisas (USD a PEN)');
    print('3. Registro y Evaluación Académica');
    print('4. Cálculo de Pago Semanal y Descuento');
    print('5. Conversor de Temperatura (Celsius a Fahrenheit)');
    print('6. Conversión de Horas a Minutos y Segundos');
    print('7. Generador de Correo Institucional');
    print('8. Reparto Proporcional de Cuenta en Restaurante');
    print('9. Venta de Productos con Descuento Directo (5%)');
    print('10. Registro de Usuario con Valor por Defecto (Null Safety)');
    print('0. Salir');
    stdout.write('Selecciona una opción (0-10): ');

    final opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '1':
        ejercicio1();
        break;
      case '2':
        ejercicio2();
        break;
      case '3':
        ejercicio3();
        break;
      case '4':
        ejercicio4();
        break;
      case '5':
        ejercicio5();
        break;
      case '6':
        ejercicio6();
        break;
      case '7':
        ejercicio7();
        break;
      case '8':
        ejercicio8();
        break;
      case '9':
        ejercicio9();
        break;
      case '10':
        ejercicio10();
        break;
      case '0':
        print('¡Hasta luego!');
        return;
      default:
        print('Opción no válida. Intenta nuevamente.');
    }
  }
}

/// Ejercicio 1: Calculadora de Edad Futura
void ejercicio1() {
  print('\n--- Ejercicio 1: Calculadora de Edad Futura ---');
  stdout.write('Ingresa tu nombre completo: ');
  final nombre = stdin.readLineSync() ?? '';

  stdout.write('Ingresa tu edad actual: ');
  final edadActual = int.parse(stdin.readLineSync() ?? '0');

  stdout.write('¿Cuántos años deseas proyectar?: ');
  final aniosProyectar = int.parse(stdin.readLineSync() ?? '0');

  final edadFutura = edadActual + aniosProyectar;
  print('Hola $nombre, en $aniosProyectar años tendrás $edadFutura años.');
}

/// Ejercicio 2: Conversor de Divisas con Constantes
void ejercicio2() {
  print('\n--- Ejercicio 2: Conversor de Divisas (USD a PEN) ---');
  const double tipoCambioUsdToPen = 3.75;

  stdout.write('Ingresa el monto en dólares (USD): ');
  final montoUsd = double.parse(stdin.readLineSync() ?? '0');

  final montoPen = montoUsd * tipoCambioUsdToPen;
  print(
    'USD ${montoUsd.toStringAsFixed(2)} equivalen a PEN ${montoPen.toStringAsFixed(2)} (TC: $tipoCambioUsdToPen).',
  );
}

/// Ejercicio 3: Registro y Evaluación Académica
void ejercicio3() {
  print('\n--- Ejercicio 3: Registro y Evaluación Académica ---');
  stdout.write('Ingresa el nombre del estudiante: ');
  final estudiante = stdin.readLineSync() ?? '';

  stdout.write('Nota parcial 1: ');
  final nota1 = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nota parcial 2: ');
  final nota2 = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Nota parcial 3: ');
  final nota3 = double.parse(stdin.readLineSync() ?? '0');

  final promedio = (nota1 + nota2 + nota3) / 3;
  print(
    'Estudiante: $estudiante | Promedio final: ${promedio.toStringAsFixed(2)}',
  );
}

/// Ejercicio 4: Cálculo de Pago Semanal y Descuento
void ejercicio4() {
  print('\n--- Ejercicio 4: Cálculo de Pago Semanal y Descuento ---');
  stdout.write('Horas trabajadas en la semana: ');
  final horas = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Costo por hora: ');
  final tarifaHora = double.parse(stdin.readLineSync() ?? '0');

  final salarioBruto = horas * tarifaHora;
  final descuentoSalud = salarioBruto * 0.10;
  final salarioNeto = salarioBruto - descuentoSalud;

  print('Salario bruto: ${salarioBruto.toStringAsFixed(2)}');
  print(
    'Descuento seguro de salud (10%): ${descuentoSalud.toStringAsFixed(2)}',
  );
  print('Salario neto a pagar: ${salarioNeto.toStringAsFixed(2)}');
}

/// Ejercicio 5: Conversor de Temperatura (Celsius a Fahrenheit)
void ejercicio5() {
  print('\n--- Ejercicio 5: Conversor de Temperatura (°C a °F) ---');
  stdout.write('Ingresa la temperatura en grados Celsius (°C): ');
  final celsius = double.parse(stdin.readLineSync() ?? '0');

  final fahrenheit = (celsius * 9 / 5) + 32;
  print(
    '${celsius.toStringAsFixed(2)} °C equivalen a ${fahrenheit.toStringAsFixed(2)} °F.',
  );
}

/// Ejercicio 6: Conversión de Horas a Minutos y Segundos
void ejercicio6() {
  print(
    '\n--- Ejercicio 6: Conversión de Tiempo (Horas a Minutos y Segundos) ---',
  );
  stdout.write('Ingresa la cantidad de horas trabajadas: ');
  final horas = double.parse(stdin.readLineSync() ?? '0');

  final minutos = horas * 60;
  final segundos = minutos * 60;

  print('Horas ingresadas: $horas h');
  print('Equivalente en minutos: ${minutos.toStringAsFixed(2)} min');
  print('Equivalente en segundos: ${segundos.toStringAsFixed(2)} s');
}

/// Ejercicio 7: Generador de Correo Institucional
void ejercicio7() {
  print('\n--- Ejercicio 7: Generador de Correo Institucional ---');
  stdout.write('Ingresa tu primer nombre: ');
  final primerNombre = (stdin.readLineSync() ?? '').trim();

  stdout.write('Ingresa tu primer apellido: ');
  final primerApellido = (stdin.readLineSync() ?? '').trim();

  final correo =
      '${primerNombre.toLowerCase()}.${primerApellido.toLowerCase()}@instituto.edu.pe';
  final nombreCompleto = '$primerNombre $primerApellido';
  final longitudCaracteres = nombreCompleto.length;

  print('Correo institucional generado: $correo');
  print(
    'Longitud total de caracteres del nombre completo ("$nombreCompleto"): $longitudCaracteres',
  );
}

/// Ejercicio 8: Reparto Proporcional de Cuenta en Restaurante
void ejercicio8() {
  print('\n--- Ejercicio 8: Reparto Proporcional de Cuenta ---');
  stdout.write('Consumo total de la mesa: ');
  final consumoTotal = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Porcentaje de propina (ej. 10 para 10%): ');
  final porcentajePropina = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Número de personas presentes: ');
  final numPersonas = int.parse(stdin.readLineSync() ?? '1');

  if (numPersonas <= 0) {
    print('El número de personas debe ser mayor que cero.');
    return;
  }

  final montoPropina = consumoTotal * (porcentajePropina / 100);
  final totalConPropina = consumoTotal + montoPropina;
  final pagoPorPersona = totalConPropina / numPersonas;

  print('Consumo base: ${consumoTotal.toStringAsFixed(2)}');
  print('Propina (${porcentajePropina}%): ${montoPropina.toStringAsFixed(2)}');
  print('Total acumulado con propina: ${totalConPropina.toStringAsFixed(2)}');
  print(
    'Pago por persona ($numPersonas integrantes): ${pagoPorPersona.toStringAsFixed(2)}',
  );
}

/// Ejercicio 9: Venta de Productos con Descuento Directo
void ejercicio9() {
  print('\n--- Ejercicio 9: Venta de Productos con Descuento (5%) ---');
  stdout.write('Nombre del producto: ');
  final producto = stdin.readLineSync() ?? '';

  stdout.write('Precio unitario: ');
  final precioUnitario = double.parse(stdin.readLineSync() ?? '0');

  stdout.write('Cantidad de unidades: ');
  final cantidad = int.parse(stdin.readLineSync() ?? '0');

  final subtotal = precioUnitario * cantidad;
  final descuento = subtotal * 0.05;
  final totalPagar = subtotal - descuento;

  print('\n========== BOLETA DE VENTA ==========');
  print('Producto:         $producto');
  print('Precio unitario:  ${precioUnitario.toStringAsFixed(2)}');
  print('Cantidad:         $cantidad');
  print('Subtotal:         ${subtotal.toStringAsFixed(2)}');
  print('Descuento (5%):  -${descuento.toStringAsFixed(2)}');
  print('Total a cobrar:   ${totalPagar.toStringAsFixed(2)}');
  print('=====================================');
}

/// Ejercicio 10: Registro de Usuario con Valor por Defecto (Null Safety)
void ejercicio10() {
  print('\n--- Ejercicio 10: Registro de Usuario (Null Safety) ---');
  stdout.write(
    'Ingresa tu nickname (o presiona Enter para usar por defecto): ',
  );
  String? entrada = stdin.readLineSync();

  // Si entrada es null o queda vacía tras quitar espacios, asigna "Invitado_01"
  String? nicknameNullable = (entrada == null || entrada.trim().isEmpty)
      ? null
      : entrada.trim();

  final String nicknameFinal = nicknameNullable ?? 'Invitado_01';
  print('¡Bienvenido a la plataforma, $nicknameFinal!');
}
