CLASS zcl_fabap_jul2025_exer01_pcl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    METHODS constructor
      IMPORTING
        i_codigoP  TYPE string
        i_produtoN TYPE string
        i_preco    TYPE decfloat16.

    METHODS addStock
      IMPORTING i_stock TYPE i
      EXPORTING e_stock TYPE i.

    METHODS removeStock
      IMPORTING  i_stock TYPE i
      EXPORTING  e_stock TYPE i
      EXCEPTIONS ex_stock_error.

    METHODS totalStock
      RETURNING VALUE(r_total) TYPE decfloat16.


    METHODS get_nome
      RETURNING VALUE(r_nome) TYPE string.

    METHODS get_codigo
      RETURNING VALUE(r_codigo) TYPE string.

    METHODS get_preco
      RETURNING VALUE(r_preco) TYPE decfloat16.

    METHODS get_stock
      RETURNING VALUE(r_stock) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA gv_codigoP TYPE string.
    DATA gv_produtoN TYPE string.
    DATA gv_preco TYPE decfloat16.
    DATA gv_stock TYPE i.


ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_PCL IMPLEMENTATION.


  METHOD addStock.
    gv_stock += i_stock.
    IF e_stock IS SUPPLIED.
      e_stock = gv_stock.
    ENDIF.
  ENDMETHOD.


  METHOD constructor.
    gv_codigoP = i_codigoP.
    gv_produtoN = i_produtoN.
    gv_preco = i_preco.
    gv_stock = 0.
  ENDMETHOD.


  METHOD get_codigo.
    r_codigo = gv_codigop.
  ENDMETHOD.


  METHOD get_nome.
    r_nome = gv_produton.
  ENDMETHOD.


  METHOD get_preco.
    r_preco = gv_preco.
  ENDMETHOD.


  METHOD get_stock.
    r_stock = gv_stock.
  ENDMETHOD.


  METHOD removeStock.
    IF i_stock <= gv_stock.
      gv_stock -= i_stock.
      IF e_stock IS SUPPLIED.
        e_stock = gv_stock.
      ENDIF.
    ELSE.
      "Nao existe stock suficiente, stock existente &
      MESSAGE s001(zfabap_jul2025_pcl) WITH gv_stock
            DISPLAY LIKE 'E'
            RAISING ex_stock_error.
    ENDIF.
  ENDMETHOD.


  METHOD totalStock.
    " falta is supplied
    r_total = gv_stock * gv_preco.
  ENDMETHOD.
ENDCLASS.
