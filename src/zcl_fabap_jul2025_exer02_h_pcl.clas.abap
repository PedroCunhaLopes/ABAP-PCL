CLASS zcl_fabap_jul2025_exer02_h_pcl DEFINITION
INHERITING FROM zcl_fabap_jul2025_exer02_pcl
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_nome    TYPE string
        i_id      TYPE string
        i_salario TYPE decfloat16
        i_horas   TYPE i.


    METHODS calcular_salario REDEFINITION.


  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA gv_horas TYPE i.

ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_H_PCL IMPLEMENTATION.


  METHOD calcular_salario.
    r_salario = gv_salario * gv_horas.
  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_nome = i_nome
                       i_id = i_id
                       i_salario = i_salario ).

    gv_horas = i_horas.

  ENDMETHOD.
ENDCLASS.
