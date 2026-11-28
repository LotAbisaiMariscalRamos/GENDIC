USE msdb
GO

/*
PROYECTO: P01R01_BD_LAMR
AUTOR: Lot Abisai Mariscal Ramos
FECHA: 20261127
DESCRIPCIÓN: Crear contingencia para los jobs

-- ACID */

IF EXISTS (SELECT 1 FROM dbo.sysjobs WHERE name = 'JExecSPGenDicv1')
	BEGIN
		EXEC dbo.sp_delete_job
		@job_name = N'JExecSPGenDicv1',
		@delete_unused_schedule = 1 --;
		--@force_delete =1;
		PRINT 'Job y sus recursos asociados eliminados';

		--borrar duplicados
		DECLARE @SCHEDULE_ID INT;
		DECLARE cur CURSOR FOR
		SELECT @SCHEDULE_ID FROM msdb.dbo.sysschedules WHERE name = N'ScheduleJExecSPGenDicv1';
		OPEN cur;
		FETCH NEXT FROM cur INTO @SCHEDULE_ID;
		WHILE @@FETCH_STATUS = 0
		BEGIN
			EXEC dbo.sp_delete_jobschedule @SCHEDULE_ID = @SCHEDULE_ID,
			@FORCE_DELETE = 1
			FETCH NEXT FROM cur INTO @SCHEDULE_ID;
			END
			CLOSE cur
				DEALLOCATE cur;
				PRINT 'Se borraron duplicates'
		END		
	GO