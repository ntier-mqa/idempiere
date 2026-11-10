SELECT gl.documentno, gl.gl_journalbatch_id, gl.created, gl.totaldr, gl.totalcr, gl.docstatus
FROM gl_journal gl
WHERE gl.ad_client_id = (SELECT ad_client_id FROM ad_client WHERE value = 'MQA' OR name = 'MQA' LIMIT 1)
  AND gl.postingtype = 'B'
  AND gl.description = 'ZZ_GLImportDesc'
  AND gl.dateacct >= '2026-04-01' AND gl.dateacct < '2026-05-01'
ORDER BY gl.created;