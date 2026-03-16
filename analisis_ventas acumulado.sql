--Ventas acumuladas del mes
SELECT 
--v470_id_instalacion,
v470_id_co_movto 'CO',
f285_descripcion 'Agencia',
format(sum(v470_costo_prom_tot),'#,###.##') 'Costo',
format(sum(v470_vlr_subtotal),'#,###.##') 'Sub_total',
format(sum(v470_vlr_neto),'#,###.##') 'Neto',
format(sum(v470_utilidad_prom),'#,###.##') 'Utilidad_pro',
case sum(v470_vlr_subtotal) 
	when 0 then ' ' else
	format((sum(v470_utilidad_prom) / sum(v470_vlr_subtotal)) * 100 ,'#,###.##') 
end 'Rentabilidad %' -- se emplea el case para evitar la division entre 0.
  FROM v470_ventas left join t285_co_centro_op on v470_id_co_movto = f285_id
  where 
  v470_id_cia = 1 and
  t285_co_centro_op.f285_id_cia = 1 and
  v470_id_concepto in(501, 502) and
  v470_ind_estado_cm = 5 and
  CAST(v470_id_fecha AS DATE) = CAST('2024-06-04 00:00:00' AS DATE)
  --CAST(v470_id_fecha AS DATE) = CAST(GETDATE() AS DATE) 
  --YEAR(v470_id_fecha) = YEAR(GETDATE()) AND MONTH(v470_id_fecha) = MONTH(GETDATE())
  --v470_id_periodo = 202405
  group by v470_id_co_movto, f285_descripcion
  order by v470_id_co_movto

  --TOTALES AGENCIAS
  SELECT 
' ',
--v470_id_cia,
'Total Agencias',
format(sum(v470_costo_prom_tot),'#,###.##') 'Costo',
format(sum(v470_vlr_subtotal),'#,###.##') 'Sub_total',
format(sum(v470_vlr_neto),'#,###.##') 'Neto',
format(sum(v470_utilidad_prom),'#,###.##') 'Uilidad_pro',
format((sum(v470_utilidad_prom) / sum(v470_vlr_subtotal)) * 100 ,'#,###.##') 'Rentabilidad %'
  FROM v470_ventas
  where 
  v470_id_cia = 1 and
  v470_id_concepto in(501, 502) and
  v470_ind_estado_cm = 5 and
 -- CAST(v470_id_fecha AS DATE) = CAST('2021-04-05 00:00:00' AS DATE) 
  --CAST(v470_id_fecha AS DATE) = CAST(GETDATE() AS DATE)
  --  YEAR(v470_id_fecha) = YEAR(GETDATE()) AND MONTH(v470_id_fecha) = MONTH(GETDATE())
  CAST(v470_id_fecha AS DATE) BETWEEN CAST('2024-06-04 00:00:00' AS DATE) AND CAST('2024-06-04 00:00:00' AS DATE)
  --v470_id_periodo = 202405
  group by v470_id_cia
  order by v470_id_cia

