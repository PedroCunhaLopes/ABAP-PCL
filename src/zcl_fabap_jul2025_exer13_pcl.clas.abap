CLASS zcl_fabap_jul2025_exer13_pcl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_fabap_jul2025_exer13_pcl IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA(v_carrid_new) = 'AA'.
    out->write( |New Version - Carrier ID: { v_carrid_new }| ).

    TYPES: BEGIN OF ty_flight_new,
             carrid      TYPE /dmo/carrier_id,
             connid      TYPE /dmo/connection_id,
             flight_date TYPE /dmo/flight_date,
           END OF ty_flight_new.
    TYPES ty_flight_new_tt TYPE STANDARD TABLE OF ty_flight_new WITH EMPTY KEY.

    DATA(t_flights_new) = VALUE ty_flight_new_tt( ( carrid = 'LH' connid = '0400' flight_date = '20250725' ) ).
    LOOP AT t_flights_new INTO DATA(s_flight_new).
      out->write( |New Version - Flight: { s_flight_new-carrid }-{ s_flight_new-connid }| ).
    ENDLOOP.

    SELECT * FROM /dmo/flight INTO TABLE @DATA(t_flights_select_new) UP TO 2 ROWS.
    out->write( |New Version - Flights found (SELECT): { lines( t_flights_select_new ) }| ).

    TRY.
        DATA(s_flight_expr_new) = t_flights_new[ 1 ].
        out->write( |New Version - First Flight: { s_flight_expr_new-carrid }-{ s_flight_expr_new-connid }| ).
      CATCH cx_sy_itab_line_not_found.
        out->write( |New Version - No first flight found.| ).
    ENDTRY.

    TRY.
        DATA(s_flight_key_new) = t_flights_new[ carrid = 'LH' connid = '0400' ].
        out->write( |New Version - Flight LH-0400: { s_flight_key_new-carrid }-{ s_flight_key_new-connid }| ).
      CATCH cx_sy_itab_line_not_found.
        out->write( |New Version - Flight LH-0400 not found.| ).
    ENDTRY.

    DATA(v_char_new) = '12345'.
    DATA(v_int_new) = CONV i( v_char_new ).
    out->write( |New Version - Converted to INT: { v_int_new }| ).

    DATA(s_connection_value) = VALUE /dmo/connection(
      airport_from_id = 'FRA'
      airport_to_id   = 'JFK'
    ).
    out->write( |New Version - Connection: { s_connection_value-airport_from_id }-{ s_connection_value-airport_to_id }| ).

    DATA(t_flights_value_new) = VALUE ty_flight_new_tt(
      ( carrid = 'UA' connid = '0001' flight_date = '20250725' )
      ( carrid = 'DL' connid = '0002' flight_date = '20250726' )
    ).
    out->write( |New Version - Flights count (VALUE): { lines( t_flights_value_new ) }| ).

    DATA(t_flights_for_new) = VALUE ty_flight_new_tt( FOR s_flight_new2 IN t_flights_value_new WHERE ( carrid = 'UA' )
                                       ( carrid = s_flight_new2-carrid connid = s_flight_new2-connid flight_date = s_flight_new2-flight_date ) ).
    out->write( |New Version - Flights for UA (FOR): { lines( t_flights_for_new ) }| ).

    TYPES ty_number TYPE STANDARD TABLE OF i WITH EMPTY KEY.

    DATA(t_numbers_reduce) = VALUE ty_number( ( 1 ) ( 2 ) ( 3 ) ).
    DATA(v_sum_new) = REDUCE i( INIT s = 0 FOR n IN t_numbers_reduce NEXT s = s + n ).
    out->write( |New Version - Sum: { v_sum_new }| ).

    DATA(v_code_cond) = 1.
    DATA(v_status_cond) = COND string(
      WHEN v_code_cond = 1 THEN 'Success'
      WHEN v_code_cond = 2 THEN 'Warning'
      ELSE 'Error'
    ).
    out->write( |New Version - Status (COND): { v_status_cond }| ).

    DATA(v_code_switch) = 2.
    DATA(v_status_switch) = SWITCH string( v_code_switch
      WHEN 1 THEN 'Success'
      WHEN 2 THEN 'Warning'
      ELSE 'Error'
    ).
    out->write( |New Version - Status (SWITCH): { v_status_switch }| ).

    TYPES: BEGIN OF ty_s1_new,
             field1 TYPE string,
             field2 TYPE string,
           END OF ty_s1_new.

    TYPES: BEGIN OF ty_s2_new,
             field1 TYPE string,
             field3 TYPE string,
           END OF ty_s2_new.

    DATA(s_s1_corr_new) = VALUE ty_s1_new( field1 = 'Value1' field2 = 'Value2' ).
    DATA(s_s2_corr_new) = CORRESPONDING ty_s2_new( s_s1_corr_new ).
    out->write( |New Version - S2 Field1 (CORRESPONDING): { s_s2_corr_new-field1 }| ).


    DATA(v_var1_str_new) = 'Hello'.
    DATA(v_var2_str_new) = 'World'.
    DATA(v_result_str_new) = v_var1_str_new && ' ' && v_var2_str_new.
    out->write( |New Version - Chaining Operator (Strings): { v_result_str_new }| ).

    DATA(v_name_str) = 'ABAP'.
    DATA(v_version_str) = '7.40'.
    DATA(v_template_string) = |Welcome to { v_name_str } { v_version_str }!|.
    out->write( |New Version - String Template (Strings): { v_template_string }| ).

    DATA(v_delivery_number) = '0080003371'.
    DATA(v_formatted_delivery) = |{ v_delivery_number ALPHA = OUT }|.
    out->write( |New Version - Embedded Expression (ALPHA) (Strings): { v_formatted_delivery }| ).

    TYPES: BEGIN OF ty_flight_group_new,
             carrid TYPE /dmo/carrier_id,
             connid TYPE /dmo/connection_id,
             price  TYPE /dmo/flight_price,
           END OF ty_flight_group_new.

    TYPES ty_flight_group_new_tt TYPE STANDARD TABLE OF ty_flight_group_new WITH EMPTY KEY.

    DATA(t_flights_group_new) = VALUE ty_flight_group_new_tt(
      ( carrid = 'LH' connid = '0400' price = '100' )
      ( carrid = 'LH' connid = '0401' price = '150' )
      ( carrid = 'UA' connid = '0001' price = '200' )
    ).

    LOOP AT t_flights_group_new INTO DATA(s_flight_group_new) GROUP BY s_flight_group_new-carrid.
      DATA(v_total_price_group) = REDUCE /dmo/flight_price( INIT s = 0 FOR member IN GROUP s_flight_group_new NEXT s = s + member-price ).
      out->write( |New Version - Carrier { s_flight_group_new-carrid } Total Price (Group By): { v_total_price_group }| ).
    ENDLOOP.

    TYPES ty_flight_new_sorted_tt TYPE SORTED TABLE OF ty_flight_new WITH UNIQUE KEY carrid connid.

    DATA(t_flights_new2) = VALUE ty_flight_new_sorted_tt(
      ( carrid = 'UA' connid = '0001' flight_date = '20250725' )
      ( carrid = 'DL' connid = '0002' flight_date = '20250726' )
    ).
    DATA(t_flights_filter_new) = FILTER #( t_flights_new2 WHERE carrid = CONV #( 'LH' ) ).
    out->write( |New Version - Filtered flights (LH): { lines( t_flights_filter_new ) }| ).

  ENDMETHOD.
ENDCLASS.

