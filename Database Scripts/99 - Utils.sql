--******************************************************************************************************
--******** PESQUISAS PRINCIPAIS
--******************************************************************************************************

SELECT  top 50* FROM WLH_REQUESTS_BANK_UPLOAD
where 1=1
--and STATUS = 'Awaits Execution'--'Awaits Execution'--'Not Conciliated'--
--and STATUS_MOTIVE like '%Recovery Time exceeded - Impossibility to conciliate movements%'
--and CAST(CREATION_DATE AS DATE) <  CAST(GETDATE()-10 AS DATE)--> '2025-02-17 00:00:00.000'
--and LAST_UPDATE ='2026-02-04 12:21:26.907'
--and LAST_USER='WLH'
ORDER BY LAST_UPDATE DESC



SELECT top 1000 *FROM WLH_REQUEST_DETAILS_BANK_UPLOAD
where 1=1-- and
--and ID_REQUEST='A3CB217A-7CC6-46A8-BE92-6B8FF97EB3B3'
--AND id ='20251223256754745227428824'
--and STATUS  IN ('Awaits Conciliation')--'Awaits Execution'--'Not Conciliated'--
 --and LAST_UPDATE > '2026-05-29 00:00:00.000' order by LAST_UPDATE DESC
 ORDER BY LAST_UPDATE DESC


 sqlQuery: exec sp_BankUpload_updateRequestDetailsByID '647d525f-9f66-416c-9fec-1042ad1f94e6','Completed Alert',' - The bank account number was not found in the data to be imported.','Bank Uploading'
--******************************************************************************************************
--******** ATUALIZAÇÃO DE REGISTOS
--******************************************************************************************************
--RECOVER MOVEMENTS
--COMMIT  
begin tran

update WLH_REQUESTS_BANK_UPLOAD
set REPORT_IND='TRUE'
where REPORT_IND='FALSE' and STATUS='Concluded'

UPDATE WLH_REQUEST_DETAILS_BANK_UPLOAD
SET
STATUS = 'Awaits Execution'
,STATUS_MOTIVE=''
--LAST_UPDATE = getdate()
WHERE 1=1
and ID='EF0B94E8-4601-4D65-BDA5-063E1B4D1615'
and STATUS = 'Not Conciliated'--'Awaits Conciliation'--'Awaits Execution'--
and STATUS_MOTIVE like '%Recovery Time exceeded - Impossibility to conciliate movements%'
and LAST_UPDATE > '2024-09-27 00:00:00.000'
--and ID IN(
--'20240920256331324326232809'
--'2024092025633137172139500',
--'202409202563313726242076'
And STATUS = 'Concluded Alert' --'Not Conciliated'

DELETE FROM WLH_REQUEST_DETAILS_BANK_UPLOAD
DELETE FROM WLH_REQUESTS_BANK_UPLOAD
rollback

--commit

--*********************************************** 
--******** EXECUÇÃO DE STRORED PROCEDURES




--******************************************************************************************************
--******** PESQUISAS UTEIS
--******************************************************************************************************

--******** LISTA DE ALERTAS
SELECT * FROM WLH_BOTS_ALERT_MESSAGES


--******** LISTA DE BOTS
SELECT * FROM WLH_BOTS



--******** OUTROS

--******************************************************************************************************
--******** Estatisticas
--******************************************************************************************************
--Total desde PRD
SELECT STATUS,COUNT(STATUS) AS 'QT'--, STATUS_MOTIVE 
FROM WLH_REQUEST_DETAILS_BANK_UPLOAD   -- WHERE ID_REQUEST='38A3B14B-7D71-4023-A299-C01A2E644427'
WHERE ID_REQUEST IN (SELECT ID FROM WLH_REQUESTS_BANK_UPLOAD WHERE
 CAST(LAST_UPDATE AS DATE)  > CAST('2024-08-18' AS DATE))
GROUP BY STATUS--,STATUS_MOTIVE
ORDER BY STATUS    

