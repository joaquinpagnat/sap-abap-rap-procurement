# SAP ABAP RAP & Fiori Elements: Sistema de Órdenes de Compra (Procurement)

Aplicación web full-stack desarrollada en la nube de SAP utilizando el modelo de programación moderna **ABAP RAP (RESTful Application Programming Model)** y **SAP Fiori Elements (OData V4)**. Este proyecto implementa un flujo transaccional completo para la gestión de Órdenes de Compra y sus posiciones (ítems), integrando lógica de negocio en el backend y una interfaz de usuario moderna adaptativa.

---

## Características Principales

- **Modelo Transaccional RAP:** Implementación basada en objetos de negocio administrados (*Managed Scenario*).
- **Soporte de Borrador (Draft):** Permite crear, editar y guardar registros de forma segura mediante tablas temporales de borrador antes de su persistencia definitiva.
- **Validaciones de Backend:** Reglas de negocio estrictas integradas en el ciclo de vida (ej. validación de montos totales mayores a cero antes de guardar/activar).
- **Interfaz Fiori Elements (OData V4):** Pantallas de lista de reportes (*List Report*) y páginas de objetos (*Object Page*) generadas automáticamente a través de metadatos.
- **Jerarquía Cabecera-Ítems:** Relación compositiva robusta entre las órdenes de compra y sus artículos asociados.

---

##Estructura del Proyecto

El desarrollo sigue las mejores prácticas de estructuración en capas dentro de la arquitectura RAP:


sap-rap-procurement/
│
├── README.md                          <-- Documentación y presentación del proyecto
│
├── src/
    ├── cds/                           <-- Vistas Core Data Services (CDS Interfaces & Projections)
    │   ├── ZI_JP_INVOICE.asddls
    │   ├── ZC_JP_INVOICEE.asddls
    │   ├── ZI_JP_INV_ITEMS.asddls
    │   └── ZC_JP_INV_ITEMS.asddls
    │
    ├── behavior/                      <-- Behavior Definitions y Clases Manejadoras de Comportamiento
    │   ├── ZI_JP_INVOICE.bdef
    │   ├── ZC_JP_INVOICEE.bdef
    │   └── ZBP_I_JP_INVOICE.abap
    │
    └── metadata/                      <-- Metadata Extensions para el diseño visual en Fiori Elements
        ├── ZC_JP_INVOICEE.ddlx
        └── ZC_JP_INV_ITEMS.ddlx