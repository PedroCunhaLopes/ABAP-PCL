CLASS zcl_fabap_jul2025_exerxtra_pcl  DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXERXTRA_PCL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT * FROM zi_fabap_exer01_pcl
      INTO TABLE @DATA(t_table1).

    out->write( t_table1 ).

    SELECT * FROM zi_fabap_exer02_pcl
  INTO TABLE @DATA(t_table2).

    out->write( '===================================' ).
    out->write( t_table2 ).

    SELECT * FROM zi_fabap_exer03_pcl
  INTO TABLE @DATA(t_table3).

    out->write( '===================================' ).
    out->write( t_table3 ).
  ENDMETHOD.
ENDCLASS.
