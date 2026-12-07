# hamburger_app_flutter_bootcamp

A new Flutter project.

#  hamburger_app_flutter_bootcamp

Aplicación móvil desarrollada en **Flutter** para el flujo completo de pedidos de comida a domicilio, estructurada bajo el patrón **MVVM (Model–View–ViewModel)**, gestión de estado reactivo con **MobX**, separación de fuentes de datos mediante el **Patrón Repositorio** y navegación centralizada a través de `AppRoutes`.

---

## Flujo de pantallas y navegación

El proyecto conecta las vistas de forma secuencial a través de `AppRoutes` definido en `lib/core/app_routes.dart` y registrado en `lib/main.dart`:

1. **Onboarding (`OnboardingView`)** — Recorrido inicial con `PageView`, indicadores de página y accesos a registro, login o saltar (`Skip`).
2. **Registro (`RegisterView`)** — Formulario de creación de cuenta con validación, inicio de sesión con Google y enlace a login.
3. **Inicio de sesión (`LoginView`)** — Autenticación por correo y contraseña, acceso con Google, recuperación de contraseña y limpieza de historial hacia el inicio.
4. **Recuperar contraseña (`ForgotPasswordView`)** — Solicitud de enlace de restablecimiento y retorno a la vista anterior.
5. **Inicio (`HomeView`)** — Ubicación de entrega, selector horizontal de categorías, listado de restaurantes/platillos populares, acceso al menú lateral, detalle del producto y carrito.
6. **Detalle de producto (`ProductDetailsView`)** — Selector de cantidad, valoración, calorías, tiempo de preparación, descripción expandible, selección de toppings y botón para añadir al carrito.
7. **Carrito (`CartView`)** — Listado de ítems, ajuste de cantidades, eliminación/acciones por ítem, cálculo reactivo del total y avance al pago.
8. **Menú lateral (`SlideMenuView`)** — Información de usuario, accesos rápidos a órdenes o métodos de pago y cierre de sesión.
9. **Órdenes (`OrdersView`)** — Pestañas para alternar entre órdenes completadas y pendientes, y acción para pedir de nuevo.
10. **Método de entrega y pago (`PaymentView`)** — Dirección, teléfono, selección de pasarela/método de pago (tarjeta o pago contra entrega) y desglose de envío, subtotal y total.
11. **Pago con tarjeta (`PaymentCardView`)** — Captura de número de tarjeta, fecha de expiración y CVV con estado de procesamiento.
12. **Confirmación de pedido (`OrderSuccessView`)** — Pantalla de éxito de compra y retorno al inicio limpiando la pila de navegación.

---
## Capturas de pantalla
![Captura04.png](Captura04.png)
![Captura03.png](Captura03.png)
![Captura02.png](Captura02.png)
![Captura01.png](Captura01.png)
![Captura01.png](yacorriendo.png)
![Captura01.png](yacorriendo02.png)

