*&---------------------------------------------------------------------*
*& Report Z_K_ODEV2
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_k_odev2.


SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
PARAMETERS: p_og_id  TYPE i OBLIGATORY,
            p_og_ad  TYPE char50 OBLIGATORY,
            p_og_sad TYPE char50 OBLIGATORY,
            p_vize1  TYPE p DECIMALS 2 OBLIGATORY,
            p_vize2  TYPE p DECIMALS 2 OBLIGATORY,
            p_final  TYPE p DECIMALS 2 OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  DATA: lv_ort TYPE p DECIMALS 2.

  lv_ort = ( p_vize1 * '0.20' ) + ( p_vize2 * '0.20' ) + ( p_final * '0.60' ).

  IF p_final >= 50 AND lv_ort >= 50.
    WRITE: / 'Öðrenci dönemi baþarýyla geçti.'.
    ULINE /1(100).

    WRITE: / 'No:', p_og_id,
             'Adý:', p_og_ad,
             'Soyadý:', p_og_sad,
             '1.Vize:', p_vize1,
             '2.Vize:', p_vize2,
             'Final:', p_final,
             'Ortalama:', lv_ort.

  ELSE.
    WRITE: / 'Öðrenci dönemi geçemedi.'.
    ULINE /1(100).

    WRITE: / 'No:', p_og_id,
             'Adý:', p_og_ad,
             'Soyadý:', p_og_sad,
             '1.Vize:', p_vize1,
             '2.Vize:', p_vize2,
             'Final:', p_final,
             'Ortalama:', lv_ort.
  ENDIF.