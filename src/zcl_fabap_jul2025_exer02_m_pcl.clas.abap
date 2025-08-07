CLASS zcl_fabap_jul2025_exer02_m_pcl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER02_M_PCL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA t_funcionarios TYPE TABLE OF REF TO zcl_fabap_jul2025_exer02_pcl.
    DATA o_funcionario1 TYPE REF TO zcl_fabap_jul2025_exer02_i_pcl.
    DATA o_funcionario2 TYPE REF TO zcl_fabap_jul2025_exer02_h_pcl.

    o_funcionario1 = NEW #( i_nome = ' Pedro Lopes '
                            i_id = ' 001 '
                            i_salario = '2000'
                            i_bonus = 500 ).

    o_funcionario2 = NEW #( i_nome = ' Pedro Lopes '
                        i_id = ' 001 '
                        i_salario = '2000'
                        i_horas = 5 ).


    APPEND o_funcionario1 TO t_funcionarios.
    APPEND o_funcionario2 TO t_funcionarios.

        LOOP AT t_funcionarios INTO DATA(o_funcionario).
      out->write( o_funcionario->exibir_dados(  ) ).
      out->write( |Salário total: { o_funcionario->calcular_salario( ) }| ).
      out->write( '-----------------------------' ).
    ENDLOOP.



  ENDMETHOD.
ENDCLASS.
