"""
1 
Una empresa necesita determinar si un trabajador recibirá un bono de desempeño
Datos:
- Sueldo: 3500
- Años en la empresa: 4
Condiciones:
- Si el trabajdor tiene 3 años o más en la empresa y su sueldo es menor a 4000 mostrar: Trabajador elegible para bono
- Caso contrario. Trabajador no elegible para bono.
Mostrar nombre y sueldo del trabajador
"""
# Solución con los datos simple
nombre = "John Doe"
sueldo = 3500
antiguedad = 4
if antiguedad >= 3 and sueldo < 4000:
    print("Trabajador elegible para bono")
else:
    print("Trabajador no elegible para bono")
print(f'Nombre: {nombre} - Sueldo: {sueldo}')

"""
# Con clases en caso de tener más de un trabajor
class Trabajador:
    def __init__(self, nombre, antiguedad,sueldo):
        self.nombre = nombre
        self.antiguedad = antiguedad
        self.sueldo = sueldo

    def es_elegible_bono(self) -> bool:
        return self.antiguedad >= 3 and self.sueldo < 4000

listado_trabajadores = [Trabajador("Jorge", 6, 4500), Trabajador("Alan", 4, 3500), Trabajador("José", 4, 4000)]

def validar_bono(trabajadores):
    for trabajador in trabajadores:
        if trabajador.es_elegible_bono():
            print("Trabajador elegible para bono")
        else:
            print("Trabajador no elegible para bono")
        print(f"    Nombre: {trabajador.nombre} - Sueldo: {trabajador.sueldo}")

validar_bono(listado_trabajadores)
"""


"""
Si tiene la siguiente colección de montos: ventas = [1200, 850, 2300, 600, 1750]
Desarrolle un programa que procese las ventas y muestre únicamente aquellas cuyo monto sea mayor a mil.
Debe mostrar la cantidad de ventas que cumplieron con dicha condición.
"""
ventas = [1200, 850, 2300, 600, 1750]
ventas_altas = []
contador = 0
for venta in ventas:
    if venta > 1000:
        contador += 1
        ventas_altas.append(venta)

print(f"Ventas cuyo valor superaron los 1000: {ventas_altas} - Cantidad de ventas: {contador}")
