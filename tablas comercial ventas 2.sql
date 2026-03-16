
--DOCUMENTO
use UnoEE;
select 
doc.f350_rowid, --consecutivo auto
doc.f350_id_co, --agencia
doc.f350_id_tipo_docto, --FE, PF, NCE,NCC
doc.f350_consec_docto, --numero documento
doc.f350_fecha, 
doc.f350_rowid_tercero, --tercero
t.f200_nit,
t.f200_razon_social
from
dbo.t350_co_docto_contable as doc 
left join t200_mm_terceros as t on t.f200_rowid = doc.f350_rowid_tercero
where 
doc.f350_id_cia = 1 and
doc.f350_id_tipo_docto in ('FE') and
doc.f350_id_co = 006 and --Codigo agencia
doc.f350_consec_docto = 94830
--doc.f350_rowid = 37029
order by 1,2


--MOVIMIENTO DE VENTAS
use UnoEE;
select 
mov.f470_id_fecha,
doc.f350_fecha_ts_creacion,
doc.f350_fecha_ts_aprobacion,
doc.f350_id_co,
doc.f350_rowid,
doc.f350_consec_docto, --Doc factura
doc.f350_id_tipo_docto,
doc.f350_rowid_tercero 'cliente',
mov.f470_rowid_item_ext,
i.f120_referencia,
i.f120_descripcion,
mov.f470_rowid_bodega,
bg.f150_descripcion 'Bodega', 
mov.f470_id_unidad_medida,
mov.f470_cant_1,
MOV.f470_precio_uni,
MOV.f470_id_unidad_medida,
MOV.f470_vlr_bruto,
MOV.f470_vlr_dscto_linea,
FLOOR((MOV.f470_vlr_bruto - MOV.f470_vlr_dscto_linea)/ NULLIF(mov.f470_cant_1, 0)) precio_venta_uni,
(MOV.f470_vlr_bruto - MOV.f470_vlr_dscto_linea) precio_venta_total,
mov.f470_costo_prom_uni,
mov.f470_id_lista_precio,
descu.f471_tasa,
descu.f471_vlr_uni,
descu.f471_vlr_tot,
MOV.f470_vlr_neto,
MOV.f470_id_motivo,
mov.f470_rowid_tercero_vend
from
t470_cm_movto_invent as mov 
left join t120_mc_items as i on mov.f470_rowid_item_ext = i.f120_id and i.f120_id_cia = mov.f470_id_cia
left join t150_mc_bodegas as bg on mov.f470_rowid_bodega = bg.f150_rowid and bg.f150_id_cia = mov.f470_id_cia
left join t350_co_docto_contable as doc on mov.f470_rowid_docto_fact = doc.f350_rowid 
left join t471_cm_movto_invent_dscto as descu on descu.f471_rowid_movto_inv = mov.f470_rowid and descu.f471_id_cia = mov.f470_id_cia
where
doc.f350_id_cia = 1
AND doc.f350_id_tipo_docto in ('FE', 'NCE', 'PF', 'NCC') --tipo factura o nota: FE, PF, NCE, NCC
--doc.f350_id_co = 016 and --Codigo agencia
--doc.f350_consec_docto = 37029
--AND doc.f350_id_periodo between  '202306' and '202506'
AND mov.f470_id_fecha  = CAST('2024-07-11 00:00:00' AS DATE)



