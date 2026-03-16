         --juan.fernandez@dispapeles.com                                           
use UnoEE;
--delete
--select * 
from fel_respuestaenvio                        
where 
fel_respuestaenvio.estadoproceso = 0 and
--and cufe IS NULL
 fel_respuestaenvio.idfel_respuestaenvio >=  10161401-- 10099648 --10018580
--AND tipodocumento =2
AND prefijo = 'FEP'
 AND consecutivo = 33442
 ORDER BY 4,5


 select * 
from fel_respuestaenvio                        
where prefijo = 'FEAM'
AND consecutivo = 126506




--AND prefijo = 'NCS' 
order by fel_respuestaenvio.mensajerespuesta, fel_respuestaenvio.prefijo desc
--AND consecutivo = 38782
--and mensajerespuesta like '%contingencia%'

SELECT * FROM fel_respuestaenvio WHERE Rowid_350=3755109

SELECT * FROM t350_co_docto_contable WHERE f350_consec_docto=61459

select 
    top 1000
  dc.f350_rowid, 
  dc.f350_consec_docto, 
  dc.f350_id_tipo_docto,
  dc.f350_id_cia, 
  dc.f350_id_co,dc.f350_fecha, dc.f350_ind_estado 
from dbo.t350_co_docto_contable dc
where CAST(f350_fecha_ts_aprobacion/*dc.f350_fecha */AS DATE) >= CAST(/*GETDATE()*/'2022-09-09 00:00:00' AS 
DATE) and dc.f350_id_tipo_docto in ('FE', 'FC', 'NCE') and dc.f350_ind_estado = 1
--and dc.f350_rowid in (3101607)
and dc.f350_consec_docto not in(select consecutivo from fel_respuestaenvio r 
                                                    where r.estadoproceso in (1,3,0)
          and  r.consecutivo = dc.f350_consec_docto 
and r.prefijo = (select  top 1 c.f022_prefijo 
from t022_mm_consecutivos c
where c.f022_id_co = dc.f350_id_co
and c.f022_id_tipo_docto = dc.f350_id_tipo_docto))



-- ELIMINAR DOC CONCRETO

use UnoEE;

select * 
--delete
from fel_respuestaenvio
where 
--fel_respuestaenvio.estadoproceso = 0 
fel_respuestaenvio.idfel_respuestaenvio >= 9344496 AND
--order by fel_respuestaenvio.idfel_respuestaenvio desc
--prefijo = 'FEG'--'NCR' FES19057 
mensajerespuesta like '%Validado en Dispapeles%'
--AND consecutivo in(50389)





--ELIMINAR DOCUMENTOS SIN SELLO DE VALIDACION

select * 
-- delete
from fel_respuestaenvio                        
where 
--fel_respuestaenvio.estadoproceso = 3
--and cufe IS NULL
--and fel_respuestaenvio.idfel_respuestaenvio >= 9344496 

--order by fel_respuestaenvio.idfel_respuestaenvio desc
 prefijo = 'FES' 
 AND consecutivo = 29384

--and mensajerespuesta like '%contingencia%'



--mensajerespuesta like '%contingencia%'

use UnoEE;
--delete
--select * 
from fel_respuestaenvio
where 
ISNULL(sellodevalidacion, '') = ''
--AND fel_respuestaenvio.estadoproceso = 3 
and fel_respuestaenvio.idfel_respuestaenvio >= 9779160 --9342410 --9319188
--order by fel_respuestaenvio.idfel_respuestaenvio desc
--prefijo = 'FET' 
--and mensajerespuesta like '%Validado en Dispapeles%'
--AND consecutivo = 11751
and mensajerespuesta like '%contingencia%'

--insert into fel_respuestaenvio(tipodocumento, prefijo, consecutivo, estadoproceso,sellodevalidacion)
 values (1,'FEC',56450,3,3);


 --Insertar errores en tabla envios, para permitir el procesado de otros documentos, ya que el conectoR solo
 -- procesa 10 documentos,y si etos documentos el conector no les almacena el error debemos hacerlo manual 6305-6317

-- INSERT INTO fel_respuestaenvio (tipodocumento, prefijo, consecutivo, estadoproceso) --6318-6321
VALUES ('1', 'FEAS', 3296, 3);


-------------------------------------------------------------------------------------------------------

--delete
select * 
from fel_respuestaenvio
where 
prefijo = 'FEG'
and consecutivo between 77799 and 77799