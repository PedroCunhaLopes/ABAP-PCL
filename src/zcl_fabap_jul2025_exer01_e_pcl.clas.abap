CLASS zcl_fabap_jul2025_exer01_e_pcl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_E_PCL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Variaveis
    DATA o_produto1 TYPE REF TO zcl_fabap_jul2025_exer01_pcl.


    o_produto1 = NEW #( i_codigoP = '001'
                       i_produtoN = 'Licor Beirao'
                       i_preco = '13.54' ).

    out->write( 'Código do produto: ' ).
    out->write( o_produto1->get_codigo( ) ).
    out->write( 'Nome do produto: ' ).
    out->write( o_produto1->get_nome(  ) ).
    out->write( 'Preço do produto: ' ).
    out->write( o_produto1->get_preco(  ) ).
    out->write( 'Estoque do produto: ' ).
    out->write( o_produto1->get_stock(  ) ).

    CALL METHOD o_produto1->addStock
      EXPORTING
        i_stock = 20.

    out->write( 'Stock do produto: ' )
    ..
    out->write( o_produto1->get_stock(  ) ).

    out->write( 'Valor do produto: ' ).
    out->write( o_produto1->totalStock(  ) ).


    CALL METHOD o_produto1->removeStock
      EXPORTING
        i_stock = 1
        EXCEPTIONS
        ex_stock_error = 1
        others = 2.

            IF sy-subrc = 0.
      out->write( 'Removido com sucesso!' ).
    ELSE.
      out->write( 'Stock insuficiente!' ).
      RETURN.
    ENDIF.

    out->write( 'Stock do produto: ' ).
    out->write( o_produto1->get_stock(  ) ).

    out->write( 'Valor do produto: ' ).
    out->write( o_produto1->totalStock(  ) ).




  ENDMETHOD.
ENDCLASS.
