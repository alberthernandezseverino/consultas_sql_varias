

select --top 10

co.f285_id,
ct.f430_id_tipo_docto, 
ct.f430_consec_docto,
cl.f200_nit as nit,
cl.f200_razon_social as razonsocial,
co.f285_descripcion as agencia,
vd.f200_razon_social asesor,
--ct.f430_id_clase_docto,
ct.f430_ind_estado, 
ct.f430_fecha_ts_creacion,
ct.f430_fecha_ts_aprobacion,
ct.f430_ind_facturado,
ct.f430_ind_estado
from t430_cm_pv_docto ct 
inner join t285_co_centro_op co on ct.f430_id_co = co.f285_id and ct.f430_id_cia = co.f285_id_cia
inner join t200_mm_terceros cl on cl.f200_rowid = ct.f430_rowid_tercero_fact and cl.f200_id_cia = ct.f430_id_cia
inner join t200_mm_terceros vd on vd.f200_rowid = ct.f430_rowid_tercero_vendedor and vd.f200_id_cia = ct.f430_id_cia



where ct.f430_id_cia = 1
and  ct.f430_id_clase_docto = 501 --501 COT, 502 PV
--and ct.f430_fecha_ts_aprobacion > GETDATE() -3 and ct.f430_fecha_ts_aprobacion < GETDATE() -2
--and DATEDIFF(DAY, ct.f430_fecha_ts_aprobacion, GETDATE()) = 7 -- Solo los que tengan 7 días de diferencia
and ct.f430_fecha_ts_creacion >=  CAST('2024-07-01 00:00:00' AS DATE)
--and ct.f430_consec_docto = '42554'
--and ct.f430_ind_estado = 1 --estado: 0 elbaoracion, 1 aprobado,  2 pedido "Facturada", 5 perdida
--and cl.f200_nit <> '222222222222'
--and (select sum(ctm.f431_vlr_neto) from  t431_cm_pv_movto ctm where ctm.f431_rowid_pv_docto = ct.f430_rowid) >= 500000 -- mayores a 500.000 mil


