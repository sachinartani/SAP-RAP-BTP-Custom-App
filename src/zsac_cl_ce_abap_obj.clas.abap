CLASS zsac_cl_ce_abap_obj DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
ENDCLASS.

CLASS zsac_cl_ce_abap_obj IMPLEMENTATION.
  METHOD if_rap_query_provider~select.
    DATA lt_business_data TYPE TABLE OF zsac_ce_r_abap_obj.

    TRY.
        " 1. Handle Paging (Offset and Page Size)
        DATA(lv_offset)    = io_request->get_paging( )->get_offset( ).
        DATA(lv_page_size) = io_request->get_paging( )->get_page_size( ).

        " 2. Handle Filtering (Translate OData filter to SQL WHERE clause)
        DATA(lv_filter_cond) = io_request->get_filter( )->get_as_sql_string( ).

        " 3. Handle Sorting
        DATA(lt_sort) = io_request->get_sort_elements( ).
        DATA: lv_orderby TYPE string.

        " Loop through sort elements requested by the UI (Fiori)
        LOOP AT lt_sort INTO DATA(ls_sort).
          IF lv_orderby IS NOT INITIAL.
            lv_orderby = |{ lv_orderby }, |. " Add comma separator for multiple fields
          ENDIF.

          DATA(lv_direction) = COND string( WHEN ls_sort-descending = abap_true
                                            THEN 'DESCENDING'
                                            ELSE 'ASCENDING' ).

          " Use the element name directly WITHOUT extra single quotes
          lv_orderby = |{ lv_orderby }{ ls_sort-element_name } { lv_direction }|.
        ENDLOOP.

        " Default sort if user hasn't picked one in the UI
        IF lv_orderby IS INITIAL.
          lv_orderby = 'ABAPObject ASCENDING'.
        ENDIF.

        IF io_request->is_data_requested( ).
          " 4. Direct Select from your provided View
          SELECT FROM I_CustABAPObjDirectoryEntry
            FIELDS ABAPObjectCategory, ABAPObjectType, ABAPObject,
                   ABAPObjectResponsibleUser, ABAPObjectIsDeleted,
                   ABAPPackage, ABAPSoftwareComponent
            WHERE (lv_filter_cond)
            ORDER BY (lv_orderby) " Now contains: FIELD1 ASCENDING, FIELD2 DESCENDING
            INTO TABLE @lt_business_data
            OFFSET @lv_offset UP TO @lv_page_size ROWS.

          " 5. Set response data
          io_response->set_data( lt_business_data ).
        ENDIF.

        " 6. Handle Count (Total number of records for pagination)
        IF io_request->is_total_numb_of_rec_requested( ).
          SELECT COUNT(*) FROM I_CustABAPObjDirectoryEntry
            WHERE (lv_filter_cond)
            INTO @DATA(lv_total_count).
          io_response->set_total_number_of_records( lv_total_count ).
        ENDIF.

      CATCH cx_rap_query_filter_no_range INTO DATA(lx_filter).
        " Handle filter errors if necessary
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
