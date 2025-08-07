CLASS zcl_fabap_jul2025_exer14_pcl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_fabap_jul2025_exer14_pcl IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA: lt_flights     TYPE TABLE OF /dmo/flight,
          lt_connections TYPE TABLE OF /dmo/connection.

    TYPES: BEGIN OF ty_dados_voo,
             carrier_id    TYPE /dmo/carrier_id,
             connection_id TYPE /dmo/connection_id,
             price         TYPE /dmo/flight_price,
             distance      TYPE /dmo/flight_distance,
           END OF ty_dados_voo.

    DATA t_dados_voo TYPE SORTED TABLE OF ty_dados_voo
     WITH NON-UNIQUE KEY carrier_id connection_id.

    SELECT f~carrier_id,
           f~connection_id,
           f~price,
           c~distance
      FROM /dmo/flight AS f
      INNER JOIN /dmo/connection AS c
      ON f~carrier_id = c~carrier_id
      AND f~connection_id = c~connection_id
      WHERE c~distance > 1000
        AND f~carrier_id = 'UA'
        AND f~connection_id IN ('0058', '0059', '1537')
      INTO TABLE @t_dados_voo.

    LOOP AT t_dados_voo ASSIGNING FIELD-SYMBOL(<ls_flight_with_connection>).
      <ls_flight_with_connection>-price *= '1.10'.
      out->write( |Preço atualizado para voo { <ls_flight_with_connection>-carrier_id }-{ <ls_flight_with_connection>-connection_id }| ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.

