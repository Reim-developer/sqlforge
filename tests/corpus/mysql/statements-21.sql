-- MySQL regression corpus shard.
-- Statements extracted from the MySQL 9.7.4.1
-- mysql-test suite by tools/extract_mysql_test.py.
-- GPL; see the mysql-server source distribution
-- for the license text.
-- Every statement here agrees with the MySQL
-- 9.7.4.1 oracle verdict (both accept with
-- round-trip, or both reject). Known gaps live in
-- full_harvest.sql and tools/mysql_known_gaps.txt.
--#
-- source: suite/collations/t/vietnamese.test:18
insert into unicode values (0x100011,'Ngh','Vietnamese Ngh','Lt');
--#
-- source: suite/collations/t/vietnamese.test:19
insert into unicode values (0x100012,'ngh','Vietnamese ngh','Ll');
--#
-- source: suite/collations/t/vietnamese.test:20
insert into unicode values (0x100013,'PH','Vietnamese PH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:21
insert into unicode values (0x100014,'Ph','Vietnamese Ph','Lt');
--#
-- source: suite/collations/t/vietnamese.test:22
insert into unicode values (0x100015,'ph','Vietnamese ph','Ll');
--#
-- source: suite/collations/t/vietnamese.test:23
insert into unicode values (0x100016,'QU','Vietnamese QU','Lu');
--#
-- source: suite/collations/t/vietnamese.test:24
insert into unicode values (0x100017,'Qu','Vietnamese Qu','Lt');
--#
-- source: suite/collations/t/vietnamese.test:25
insert into unicode values (0x100018,'qu','Vietnamese qu','Ll');
--#
-- source: suite/collations/t/vietnamese.test:26
insert into unicode values (0x100019,'TH','Vietnamese TH','Lu');
--#
-- source: suite/collations/t/vietnamese.test:27
insert into unicode values (0x10001A,'Th','Vietnamese Th','Lt');
--#
-- source: suite/collations/t/vietnamese.test:28
insert into unicode values (0x10001B,'th','Vietnamese th','Ll');
--#
-- source: suite/collations/t/vietnamese.test:29
insert into unicode values (0x10001C,'TR','Vietnamese TR','Lu');
--#
-- source: suite/collations/t/vietnamese.test:30
insert into unicode values (0x10001D,'Tr','Vietnamese Tr','Lt');
--#
-- source: suite/collations/t/vietnamese.test:31
insert into unicode values (0x10001E,'tr','Vietnamese tr','Ll');
--#
-- source: suite/component_connection_control/t/connection_control_long_hostname.test:39
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '\'u1\'@\'host_%';
--#
-- source: suite/component_connection_control/t/connection_delay_invalid_users.test:112
SELECT * FROM performance_schema.connection_control_failed_login_attempts;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:21
SELECT * FROM performance_schema.setup_instruments
  WHERE NAME LIKE "%/conn_delay/%" OR NAME LIKE "%/connection_control/%"
  ORDER BY NAME;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:114
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST = '\'u1\'@\'localhost\'';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:118
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '%u2%';
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:122
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 4;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:126
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 5;
--#
-- source: suite/component_connection_control/t/connection_delay_perf_schema_view.test:130
SELECT * FROM performance_schema.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS < 5;
--#
-- source: suite/component_connection_control/t/system_variables.test:20
SELECT @saved_value;
--#
-- source: suite/component_connection_control/t/system_variables.test:27
SELECT @@global.component_connection_control.failed_connections_threshold;
--#
-- source: suite/component_connection_control/t/system_variables.test:101
SELECT @@global.component_connection_control.min_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:191
SELECT @@global.component_connection_control.max_connection_delay;
--#
-- source: suite/component_connection_control/t/system_variables.test:273
SELECT @@global.component_connection_control.exempt_unknown_users;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:28
SELECT "Resource / secret provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:44
SELECT "Resource provider missing" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:51
SELECT "Resource provider loading" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:61
SELECT "Resource provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:63
SELECT "Secret provider missing" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:70
SELECT "Secret provider loading" as message;
--#
-- source: suite/component_telemetry/t/dummy_all_provider.test:80
SELECT "Secret provider loaded" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:35
SELECT "Secret provider loaded for traces" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:46
SELECT "Secret provider loaded for metrics" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:57
SELECT "Secret provider loaded for logs" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:70
SELECT "Secret provider loaded for all" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:79
SELECT "Secret provider loading for broken secret" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:89
SELECT "Secret provider loaded for broken secret" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:113
SELECT "Secret provider loading for traces" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:177
SELECT "Secret provider loading for metrics" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:209
SELECT "Secret provider loading for logs" as message;
--#
-- source: suite/component_telemetry/t/dummy_secret_provider.test:243
SELECT "Secret provider loading for all" as message;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:19
SELECT NAME, ENABLED FROM performance_schema.setup_meters
  ORDER BY NAME;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:25
SELECT "Discovery found meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:30
UPDATE performance_schema.setup_meters
  SET ENABLED = 'NO';
--#
-- source: suite/component_telemetry/t/dynamic_config.test:36
SELECT "Discovery found disabled meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:41
UPDATE performance_schema.setup_meters
  SET ENABLED = 'YES';
--#
-- source: suite/component_telemetry/t/dynamic_config.test:47
SELECT "Discovery found enabled meters" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:56
SELECT "No discovery" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:72
SELECT "Detected meters are disabled" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:77
SELECT "Detected meters are enabled" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:79
UPDATE performance_schema.setup_meters
  SET FREQUENCY = FREQUENCY + 1000;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:82
SELECT "Detected meters frequency changed" as status;
--#
-- source: suite/component_telemetry/t/dynamic_config.test:84
UPDATE performance_schema.setup_meters
  SET FREQUENCY = FREQUENCY - 1000;
--#
-- source: suite/component_telemetry/t/restart.test:21
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.global_variables
  WHERE VARIABLE_NAME LIKE 'telemetry%'
  ORDER BY VARIABLE_NAME;
--#
-- source: suite/component_telemetry/t/restart.test:30
SELECT "In connection con1";
--#
-- source: suite/component_telemetry/t/restart.test:36
SELECT "In connection con2";
--#
-- source: suite/component_telemetry/t/restart.test:39
SELECT NAME, TYPE, PROCESSLIST_USER
  FROM performance_schema.threads where TELEMETRY_ACTIVE='YES'
  ORDER BY NAME, TYPE, PROCESSLIST_USER;
--#
-- source: suite/component_telemetry/t/restart.test:50
SELECT component_urn FROM mysql.component
  WHERE component_urn = "file://component_telemetry";
--#
-- source: suite/component_telemetry/t/status_variables.test:18
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.global_status
  WHERE VARIABLE_NAME LIKE 'telemetry%'
  ORDER BY VARIABLE_NAME;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:15
SELECT @@global.telemetry.log_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:18
SELECT @@session.telemetry.log_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_log_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.log_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:15
SELECT @@global.telemetry.metrics_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:18
SELECT @@session.telemetry.metrics_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:15
SELECT @@global.telemetry.metrics_reader_frequency_1;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:18
SELECT @@session.telemetry.metrics_reader_frequency_1;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_1.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_1';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:15
SELECT @@global.telemetry.metrics_reader_frequency_2;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:18
SELECT @@session.telemetry.metrics_reader_frequency_2;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_2.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_2';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:15
SELECT @@global.telemetry.metrics_reader_frequency_3;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:18
SELECT @@session.telemetry.metrics_reader_frequency_3;
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_metrics_reader_frequency_3.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.metrics_reader_frequency_3';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:15
SELECT @@global.telemetry.otel_blrp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:18
SELECT @@session.telemetry.otel_blrp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_export_batch_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:15
SELECT @@global.telemetry.otel_blrp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:18
SELECT @@session.telemetry.otel_blrp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_max_queue_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:15
SELECT @@global.telemetry.otel_blrp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:18
SELECT @@session.telemetry.otel_blrp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_blrp_schedule_delay.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_blrp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:15
SELECT @@global.telemetry.otel_bsp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:18
SELECT @@session.telemetry.otel_bsp_max_export_batch_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_export_batch_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_max_export_batch_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:15
SELECT @@global.telemetry.otel_bsp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:18
SELECT @@session.telemetry.otel_bsp_max_queue_size;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_max_queue_size.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_max_queue_size';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:15
SELECT @@global.telemetry.otel_bsp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:18
SELECT @@session.telemetry.otel_bsp_schedule_delay;
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_bsp_schedule_delay.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_bsp_schedule_delay';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_logs_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_logs_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_logs_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_logs_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_logs_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_logs_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_logs_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_logs_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:15
SELECT @@global.telemetry.otel_exporter_otlp_logs_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:18
SELECT @@session.telemetry.otel_exporter_otlp_logs_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_logs_timeout.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_logs_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_metrics_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_metrics_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_metrics_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_metrics_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_metrics_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_metrics_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_metrics_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_metrics_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_metrics_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_metrics_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_metrics_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_timeout;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_metrics_timeout.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_timeout';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:18
SELECT @@global.telemetry.otel_exporter_otlp_traces_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:21
SELECT @@session.telemetry.otel_exporter_otlp_traces_cipher;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:18
SELECT @@global.telemetry.otel_exporter_otlp_traces_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:21
SELECT @@session.telemetry.otel_exporter_otlp_traces_cipher_suite;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:27
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_cipher_suite.test:30
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_cipher_suite';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_client_certificates;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_certificates.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_certificates';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_client_key;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_client_key.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_client_key';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_compression;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_compression.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_compression';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_endpoint;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_endpoint.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_endpoint';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_headers.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_max_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_max_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_max_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_min_tls;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_min_tls.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_min_tls';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:16
SELECT @@global.telemetry.otel_exporter_otlp_traces_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:19
SELECT @@session.telemetry.otel_exporter_otlp_traces_network_namespace;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_network_namespace.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_network_namespace';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:15
SELECT @@global.telemetry.otel_exporter_otlp_traces_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:18
SELECT @@session.telemetry.otel_exporter_otlp_traces_protocol;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_protocol.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_protocol';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:16
SELECT @@global.telemetry.otel_exporter_otlp_traces_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:19
SELECT @@session.telemetry.otel_exporter_otlp_traces_secret_headers;
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_exporter_otlp_traces_secret_headers.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_exporter_otlp_traces_secret_headers';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:15
SELECT @@global.telemetry.otel_log_level;
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:18
SELECT @@session.telemetry.otel_log_level;
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_log_level.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_log_level';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:15
SELECT @@global.telemetry.otel_resource_attributes;
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:18
SELECT @@session.telemetry.otel_resource_attributes;
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_otel_resource_attributes.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.otel_resource_attributes';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:15
SELECT @@global.telemetry.query_text_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:18
SELECT @@session.telemetry.query_text_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_query_text_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.query_text_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:17
SELECT @@global.telemetry.resource_provider;
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:20
SELECT @@session.telemetry.resource_provider;
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:26
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_resource_provider.test:29
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.resource_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:16
SELECT @@global.telemetry.secret_provider;
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:19
SELECT @@session.telemetry.secret_provider;
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:25
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_secret_provider.test:28
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.secret_provider';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:15
SELECT @@global.telemetry.trace_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:18
SELECT @@session.telemetry.trace_enabled;
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:24
SELECT * FROM performance_schema.global_variables
  WHERE variable_name='telemetry.trace_enabled';
--#
-- source: suite/component_telemetry/t/sysvar_trace_enabled.test:27
SELECT * FROM performance_schema.session_variables
  WHERE variable_name='telemetry.trace_enabled';
--#
-- source: suite/connection_control/t/connection_control_long_hostname.test:39
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '\'u1\'@\'host_%';
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:21
SELECT * FROM performance_schema.setup_instruments
  WHERE NAME LIKE "%/conn_delay/%"
  ORDER BY NAME;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:57
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:114
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST = '\'u1\'@\'localhost\'';
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:118
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE USERHOST LIKE '%u2%';
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:122
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 4;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:126
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS > 5;
--#
-- source: suite/connection_control/t/connection_delay_info_schema_view.test:130
SELECT * FROM INFORMATION_SCHEMA.connection_control_failed_login_attempts
  WHERE FAILED_ATTEMPTS < 5;
--#
-- source: suite/connection_control/t/performance_schema.test:36
SELECT FLOOR((TIMER_WAIT/100000000000 - @@connection_control_min_connection_delay/100)) from performance_schema.events_stages_history_long WHERE EVENT_NAME LIKE 'stage/conn_delay/Waiting in connection_control plugin';
--#
-- source: suite/connection_control/t/performance_schema_processlist.test:27
select * from performance_schema.processlist where user='unauthenticated_user';
--#
-- source: suite/connection_control/t/system_variables.test:27
SELECT @@global.connection_control_failed_connections_threshold;
--#
-- source: suite/connection_control/t/system_variables.test:101
SELECT @@global.connection_control_min_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:191
SELECT @@global.connection_control_max_connection_delay;
--#
-- source: suite/connection_control/t/system_variables.test:272
SELECT @@global.connection_control_exempt_unknown_users;
--#
-- source: suite/encryption/t/engine.test:15
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:17
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:19
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='w';
--#
-- source: suite/encryption/t/engine.test:26
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='N';
--#
-- source: suite/encryption/t/engine.test:32
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=HEAP ENCRYPTION='n';
--#
-- source: suite/encryption/t/engine.test:38
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=MyISAM ENCRYPTION='';
--#
-- source: suite/encryption/t/engine.test:48
CREATE TABLE t1 (f1 INT NOT NULL) ENGINE=InnoDB ENCRYPTION='y';
--#
-- source: suite/encryption/t/engine.test:86
CREATE TABLE t1 (f1 INT NOT NULL) TABLESPACE=ts1 ENCRYPTION='y';
--#
-- source: suite/encryption/t/upgrade.test:64
SELECT schema_id, t.name, t.options, t.tablespace_id
  FROM mysql.tables t JOIN mysql.schemata sch
       ON t.schema_id = sch.id WHERE sch.name LIKE 'db1' ORDER BY t.name;
--#
-- source: suite/encryption/t/upgrade.test:67
SELECT id, name, options FROM mysql.tablespaces
  WHERE name LIKE 'ts%' OR name LIKE '%db1%';
--#
-- source: suite/federated/t/federated.test:18
DROP TABLE IF EXISTS federated.t1;
--#
-- source: suite/federated/t/federated.test:19
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` int NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:32
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` inT NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:@/too/many/items/federated/t1';
--#
-- source: suite/federated/t/federated.test:44
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `group` int NOT NULL default 0,
    `a\\b` iNt NOT NULL default 0,
    `a\\` int NOT NULL default 0,
    `name` varchar(32) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1';
--#
-- source: suite/federated/t/federated.test:66
SELECT * FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:67
DROP TABLE federated.t1;
--#
-- source: suite/federated/t/federated.test:96
INSERT INTO federated.t1 (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:97
INSERT INTO federated.t1 (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:98
INSERT INTO federated.t1 (id, `group`) VALUES (3, 42);
--#
-- source: suite/federated/t/federated.test:99
INSERT INTO federated.t1 (id, `a\\b`) VALUES (4, 23);
--#
-- source: suite/federated/t/federated.test:100
INSERT INTO federated.t1 (id, `a\\`) VALUES (5, 1);
--#
-- source: suite/federated/t/federated.test:104
DELETE FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:108
DROP TABLE IF EXISTS federated.t2;
--#
-- source: suite/federated/t/federated.test:120
INSERT INTO federated.t2 (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:121
INSERT INTO federated.t2 (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:123
SELECT * FROM federated.t2 ORDER BY id, name;
--#
-- source: suite/federated/t/federated.test:124
DROP TABLE federated.t2;
--#
-- source: suite/federated/t/federated.test:129
DROP TABLE IF EXISTS federated.`t1%`;
--#
-- source: suite/federated/t/federated.test:130
CREATE TABLE federated.`t1%` (
    `id` int(20) NOT NULL,
    `name` varchar(32) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:150
SELECT * FROM federated.t1 ORDER BY id,name;
--#
-- source: suite/federated/t/federated.test:162
INSERT INTO federated.`t1%` (id, name) VALUES (1, 'foo');
--#
-- source: suite/federated/t/federated.test:163
INSERT INTO federated.`t1%` (id, name) VALUES (2, 'fee');
--#
-- source: suite/federated/t/federated.test:165
SELECT * FROM federated.`t1%` ORDER BY id, name;
--#
-- source: suite/federated/t/federated.test:166
DELETE FROM federated.`t1%`;
--#
-- source: suite/federated/t/federated.test:174
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL default '',
    `other` int(20) NOT NULL default '0',
    `created` datetime default '2004-04-04 04:04:04',
    PRIMARY KEY  (`id`))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:193
INSERT INTO federated.t1 (name, other) VALUES ('First Name', 11111);
--#
-- source: suite/federated/t/federated.test:194
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', 22222);
--#
-- source: suite/federated/t/federated.test:195
INSERT INTO federated.t1 (name, other) VALUES ('Third Name', 33333);
--#
-- source: suite/federated/t/federated.test:196
INSERT INTO federated.t1 (name, other) VALUES ('Fourth Name', 44444);
--#
-- source: suite/federated/t/federated.test:197
INSERT INTO federated.t1 (name, other) VALUES ('Fifth Name', 55555);
--#
-- source: suite/federated/t/federated.test:198
INSERT INTO federated.t1 (name, other) VALUES ('Sixth Name', 66666);
--#
-- source: suite/federated/t/federated.test:199
INSERT INTO federated.t1 (name, other) VALUES ('Seventh Name', 77777);
--#
-- source: suite/federated/t/federated.test:200
INSERT INTO federated.t1 (name, other) VALUES ('Eigth Name', 88888);
--#
-- source: suite/federated/t/federated.test:201
INSERT INTO federated.t1 (name, other) VALUES ('Ninth Name', 99999);
--#
-- source: suite/federated/t/federated.test:202
INSERT INTO federated.t1 (name, other) VALUES ('Tenth Name', 101010);
--#
-- source: suite/federated/t/federated.test:208
SELECT * FROM federated.t1 WHERE id = 5;
--#
-- source: suite/federated/t/federated.test:209
SELECT * FROM federated.t1 WHERE name = 'Sixth Name';
--#
-- source: suite/federated/t/federated.test:210
SELECT * FROM federated.t1 WHERE id = 6 and name = 'Sixth Name';
--#
-- source: suite/federated/t/federated.test:211
SELECT * FROM federated.t1 WHERE name = 'Sixth Name' AND other = 44444;
--#
-- source: suite/federated/t/federated.test:213
SELECT * FROM federated.t1 WHERE name like '%th%';
--#
-- source: suite/federated/t/federated.test:214
UPDATE federated.t1 SET name = '3rd name' WHERE id = 3;
--#
-- source: suite/federated/t/federated.test:215
SELECT * FROM federated.t1 WHERE name = '3rd name';
--#
-- source: suite/federated/t/federated.test:216
UPDATE federated.t1 SET name = 'Third name' WHERE name = '3rd name';
--#
-- source: suite/federated/t/federated.test:217
SELECT * FROM federated.t1 WHERE name = 'Third name';
--#
-- source: suite/federated/t/federated.test:219
SELECT * FROM federated.t1 ORDER BY id DESC;
--#
-- source: suite/federated/t/federated.test:220
SELECT * FROM federated.t1 ORDER BY name;
--#
-- source: suite/federated/t/federated.test:221
SELECT * FROM federated.t1 ORDER BY name DESC;
--#
-- source: suite/federated/t/federated.test:222
SELECT * FROM federated.t1 ORDER BY name ASC;
--#
-- source: suite/federated/t/federated.test:224
SELECT * FROM federated.t1 GROUP BY other;
--#
-- source: suite/federated/t/federated.test:228
DELETE FROM federated.t1 WHERE id = 5;
--#
-- source: suite/federated/t/federated.test:238
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL default '',
    `other` int(20) NOT NULL default '0',
    `created` datetime NOT NULL,
    PRIMARY KEY  (`id`),
    key name(`name`),
    key other(`other`),
    key created(`created`))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:264
INSERT INTO federated.t1 (name, other, created)
  VALUES ('First Name', 11111, '2004-01-01 01:01:01');
--#
-- source: suite/federated/t/federated.test:266
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Second Name', 22222, '2004-01-23 02:43:00');
--#
-- source: suite/federated/t/federated.test:268
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Third Name', 33333, '2004-02-14 02:14:00');
--#
-- source: suite/federated/t/federated.test:270
INSERT INTO federated.t1 (name, other, created)
  VALUES ('Fourth Name', 44444, '2003-04-05 00:00:00');
--#
-- source: suite/federated/t/federated.test:272
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Fifth Name', 55555, '2001-02-02 02:02:02');
--#
-- source: suite/federated/t/federated.test:274
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Sixth Name', 66666, '2005-06-06 15:30:00');
--#
-- source: suite/federated/t/federated.test:276
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Seventh Name', 77777, '2003-12-12 18:32:00');
--#
-- source: suite/federated/t/federated.test:278
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Eigth Name', 88888, '2005-03-12 11:00:00');
--#
-- source: suite/federated/t/federated.test:280
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Ninth Name', 99999, '2005-03-12 11:00:01');
--#
-- source: suite/federated/t/federated.test:282
INSERT INTO federated.t1 (name, other, created) 
  VALUES ('Tenth Name', 101010, '2005-03-12 12:00:01');
--#
-- source: suite/federated/t/federated.test:294
SELECT * FROM federated.t1 WHERE other = 44444;
--#
-- source: suite/federated/t/federated.test:321
CREATE TABLE federated.t1 ( 
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32),
    `other` varchar(20),
    PRIMARY KEY  (`id`) );
--#
-- source: suite/federated/t/federated.test:340
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', NULL);
--#
-- source: suite/federated/t/federated.test:342
INSERT INTO federated.t1 (name, other) VALUES (NULL, NULL);
--#
-- source: suite/federated/t/federated.test:345
INSERT INTO federated.t1 (name) VALUES ('Seventh Name');
--#
-- source: suite/federated/t/federated.test:348
INSERT INTO federated.t1 (other) VALUES ('fee fie foe fum');
--#
-- source: suite/federated/t/federated.test:351
SELECT * FROM federated.t1 WHERE other IS NULL;
--#
-- source: suite/federated/t/federated.test:353
SELECT * FROM federated.t1 WHERE name IS NULL;
--#
-- source: suite/federated/t/federated.test:354
SELECT * FROM federated.t1 WHERE name IS NULL and other IS NULL;
--#
-- source: suite/federated/t/federated.test:356
SELECT * FROM federated.t1 WHERE name IS NULL or other IS NULL;
--#
-- source: suite/federated/t/federated.test:358
UPDATE federated.t1
SET name = 'Fourth Name', other = 'four four four'
WHERE name IS NULL AND other IS NULL;
--#
-- source: suite/federated/t/federated.test:362
UPDATE federated.t1 SET other = 'two two two two' WHERE name = 'Second Name';
--#
-- source: suite/federated/t/federated.test:363
UPDATE federated.t1 SET other = 'seven seven' WHERE name like 'Sev%';
--#
-- source: suite/federated/t/federated.test:364
UPDATE federated.t1 SET name = 'Tenth Name' WHERE other like 'fee fie%';
--#
-- source: suite/federated/t/federated.test:365
SELECT * FROM federated.t1 WHERE name IS NULL OR other IS NULL ;
--#
-- source: suite/federated/t/federated.test:372
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `name` varchar(32) NOT NULL DEFAULT '',
    `other` varchar(20) NOT NULL DEFAULT '',
    PRIMARY KEY  (`id`),
    KEY nameoth (name, other) );
--#
-- source: suite/federated/t/federated.test:392
INSERT INTO federated.t1 (name, other) VALUES ('First Name', '1111');
--#
-- source: suite/federated/t/federated.test:393
INSERT INTO federated.t1 (name, other) VALUES ('Second Name', '2222');
--#
-- source: suite/federated/t/federated.test:394
INSERT INTO federated.t1 (name, other) VALUES ('Third Name', '3333');
--#
-- source: suite/federated/t/federated.test:395
SELECT * FROM federated.t1 WHERE name = 'Second Name';
--#
-- source: suite/federated/t/federated.test:396
SELECT * FROM federated.t1 WHERE other = '2222';
--#
-- source: suite/federated/t/federated.test:397
SELECT * FROM federated.t1 WHERE name = 'Third Name';
--#
-- source: suite/federated/t/federated.test:398
SELECT * FROM federated.t1 WHERE name = 'Third Name' AND other = '3333';
--#
-- source: suite/federated/t/federated.test:402
CREATE TABLE federated.t1 (
    `id` int NOT NULL auto_increment,
    `name` char(32) NOT NULL DEFAULT '',
    `bincol` binary(1) NOT NULL,
    `floatval` decimal(5,2) NOT NULL DEFAULT 0.0,
    `other` int NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    KEY nameoth(name, other),
    KEY bincol(bincol),
    KEY floatval(floatval));
--#
-- source: suite/federated/t/federated.test:431
INSERT INTO federated.t1 (name, bincol, floatval, other) 
  VALUES ('first', 0x65, 11.11, 1111);
--#
-- source: suite/federated/t/federated.test:433
INSERT INTO federated.t1 (name, bincol, floatval, other)
  VALUES ('second', 0x66, 22.22, 2222);
--#
-- source: suite/federated/t/federated.test:435
INSERT INTO federated.t1 (name, bincol, floatval, other)
  VALUES ('third', 'g', 22.22, 2222);
--#
-- source: suite/federated/t/federated.test:439
SELECT * FROM federated.t1 WHERE name = 'second';
--#
-- source: suite/federated/t/federated.test:440
SELECT * FROM federated.t1 WHERE bincol= 'f';
--#
-- source: suite/federated/t/federated.test:441
SELECT * FROM federated.t1 WHERE bincol= 0x66;
--#
-- source: suite/federated/t/federated.test:442
SELECT * FROM federated.t1 WHERE bincol= 0x67;
--#
-- source: suite/federated/t/federated.test:443
SELECT * FROM federated.t1 WHERE bincol= 'g';
--#
-- source: suite/federated/t/federated.test:444
SELECT * FROM federated.t1 WHERE floatval=11.11;
--#
-- source: suite/federated/t/federated.test:445
SELECT * FROM federated.t1 WHERE name='third';
--#
-- source: suite/federated/t/federated.test:447
SELECT * FROM federated.t1 WHERE other=2222;
--#
-- source: suite/federated/t/federated.test:448
SELECT * FROM federated.t1 WHERE name='third' and other=2222;
--#
-- source: suite/federated/t/federated.test:453
CREATE TABLE federated.t1 (
  `id` int NOT NULL auto_increment,
  `col1` int(10) NOT NULL DEFAULT 0,
  `col2` varchar(64) NOT NULL DEFAULT '',
  `col3` int(20) NOT NULL,
  `col4` int(40) NOT NULL,
  primary key (`id`, `col1`, `col2`, `col3`, `col4`),
  key col1(col1),
  key col2(col2),
  key col3(col3),
  key col4(col4));
--#
-- source: suite/federated/t/federated.test:482
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (1, 'one One', 11, 1111);
--#
-- source: suite/federated/t/federated.test:484
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (2, 'Two two', 22, 2222);
--#
-- source: suite/federated/t/federated.test:486
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (3, 'three Three', 33, 33333);
--#
-- source: suite/federated/t/federated.test:488
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (4, 'fourfourfour', 444, 4444444);
--#
-- source: suite/federated/t/federated.test:490
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (5, 'five 5 five five 5', 5, 55555);
--#
-- source: suite/federated/t/federated.test:492
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (6, 'six six Sixsix', 6666, 6);
--#
-- source: suite/federated/t/federated.test:494
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (7, 'seven Sevenseven', 77777, 7777);
--#
-- source: suite/federated/t/federated.test:496
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (8, 'eight eight eight', 88888, 88);
--#
-- source: suite/federated/t/federated.test:498
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (9, 'nine Nine', 999999, 999999);
--#
-- source: suite/federated/t/federated.test:500
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES (10, 'Tenth ten TEN', 1010101, 1010);
--#
-- source: suite/federated/t/federated.test:503
SELECT * FROM federated.t1 WHERE col2 = 'two two';
--#
-- source: suite/federated/t/federated.test:504
SELECT * FROM federated.t1 WHERE col2 = 'two Two';
--#
-- source: suite/federated/t/federated.test:505
SELECT * FROM federated.t1 WHERE id = 3;
--#
-- source: suite/federated/t/federated.test:506
SELECT * FROM federated.t1 WHERE id = 3 AND col1 = 3;
--#
-- source: suite/federated/t/federated.test:507
SELECT * FROM federated.t1 WHERE id = 4 AND col1 = 4 AND col2 = 'Two two';
--#
-- source: suite/federated/t/federated.test:508
SELECT * FROM federated.t1 WHERE id = 4 AND col1 = 4 AND col2 = 'fourfourfour';
--#
-- source: suite/federated/t/federated.test:510
SELECT * FROM federated.t1 WHERE id = 5 AND col2 = 'five 5 five five 5' 
  AND col3 = 5;
--#
-- source: suite/federated/t/federated.test:513
SELECT * FROM federated.t1 WHERE id = 5 AND col2 = 'five 5 five five 5' 
  AND col3 = 5
  AND col4 = 55555;
--#
-- source: suite/federated/t/federated.test:516
SELECT * FROM federated.t1 WHERE id = 5 
  AND col2 = 'Two two' AND col3 = 22
  AND col4 = 33;
--#
-- source: suite/federated/t/federated.test:524
SELECT * FROM federated.t1 WHERE (id = 5 AND col2 = 'five 5 five five 5')
  OR (col2 = 'three Three' AND col3 = 33);
--#
-- source: suite/federated/t/federated.test:529
SELECT * FROM federated.t1 WHERE (id = 5 AND col2 = 'Two two')
  OR (col2 = 444 AND col3 = 4444444);
--#
-- source: suite/federated/t/federated.test:533
SELECT * FROM federated.t1 WHERE id = 1 
  OR col1 = 10
  OR col2 = 'Two two' 
  OR col3 = 33
  OR col4 = 4444444;
--#
-- source: suite/federated/t/federated.test:539
SELECT * FROM federated.t1 WHERE id > 5;
--#
-- source: suite/federated/t/federated.test:541
SELECT * FROM federated.t1 WHERE id >= 5;
--#
-- source: suite/federated/t/federated.test:543
SELECT * FROM federated.t1 WHERE id < 5;
--#
-- source: suite/federated/t/federated.test:545
SELECT * FROM federated.t1 WHERE id <= 5;
--#
-- source: suite/federated/t/federated.test:547
SELECT * FROM federated.t1 WHERE id != 5;
--#
-- source: suite/federated/t/federated.test:549
SELECT * FROM federated.t1 WHERE id > 3 AND id < 7;
--#
-- source: suite/federated/t/federated.test:551
SELECT * FROM federated.t1 WHERE id > 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:553
SELECT * FROM federated.t1 WHERE id >= 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:554
SELECT * FROM federated.t1 WHERE id < 3 AND id <= 7;
--#
-- source: suite/federated/t/federated.test:555
SELECT * FROM federated.t1 WHERE id < 3 AND id > 7;
--#
-- source: suite/federated/t/federated.test:557
SELECT * FROM federated.t1 WHERE id < 3 OR id > 7;
--#
-- source: suite/federated/t/federated.test:558
SELECT * FROM federated.t1 WHERE col2 = 'three Three';
--#
-- source: suite/federated/t/federated.test:560
SELECT * FROM federated.t1 WHERE col2 > 'one';
--#
-- source: suite/federated/t/federated.test:562
SELECT * FROM federated.t1 WHERE col2 LIKE 's%';
--#
-- source: suite/federated/t/federated.test:563
SELECT * FROM federated.t1 WHERE col2 LIKE 'si%';
--#
-- source: suite/federated/t/federated.test:564
SELECT * FROM federated.t1 WHERE col2 LIKE 'se%';
--#
-- source: suite/federated/t/federated.test:566
SELECT * FROM federated.t1 WHERE col2 NOT LIKE 'e%';
--#
-- source: suite/federated/t/federated.test:568
SELECT * FROM federated.t1 WHERE col2 <> 'one One';
--#
-- source: suite/federated/t/federated.test:573
CREATE TABLE federated.t1 (
  `col1` varchar(8) NOT NULL DEFAULT '',
  `col2` varchar(128) NOT NULL DEFAULT '',
  `col3` varchar(20) NOT NULL DEFAULT '',
  `col4` varchar(40) NOT NULL DEFAULT '',
  primary key (`col1`, `col2`, `col3`, `col4`),
  key 3key(`col2`,`col3`,`col4`),
  key 2key (`col3`,`col4`),
  key col4(col4));
--#
-- source: suite/federated/t/federated.test:598
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('aaaa', 'aaaaaaaaaaaaaaaaaaa', 'ababababab', 'acacacacacacacac');
--#
-- source: suite/federated/t/federated.test:600
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('bbbb', 'bbbbbbbbbbbbbbbbbbb', 'bababababa', 'bcbcbcbcbcbcbcbc');
--#
-- source: suite/federated/t/federated.test:602
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('cccc', 'ccccccccccccccccccc', 'cacacacaca', 'cbcbcbcbcbcbcbcb');
--#
-- source: suite/federated/t/federated.test:604
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('dddd', 'ddddddddddddddddddd', 'dadadadada', 'dcdcdcdcdcdcdcdc');
--#
-- source: suite/federated/t/federated.test:606
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('eeee', 'eeeeeeeeeeeeeeeeeee', 'eaeaeaeaea', 'ecececececececec');
--#
-- source: suite/federated/t/federated.test:608
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('ffff', 'fffffffffffffffffff', 'fafafafafa', 'fcfcfcfcfcfcfcfc');
--#
-- source: suite/federated/t/federated.test:610
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('gggg', 'ggggggggggggggggggg', 'gagagagaga', 'gcgcgcgcgcgcgcgc');
--#
-- source: suite/federated/t/federated.test:612
INSERT INTO federated.t1 (col1, col2, col3, col4) 
  VALUES ('hhhh', 'hhhhhhhhhhhhhhhhhhh', 'hahahahaha', 'hchchchchchchchc');
--#
-- source: suite/federated/t/federated.test:615
SELECT * FROM federated.t1 WHERE col1 = 'cccc';
--#
-- source: suite/federated/t/federated.test:616
SELECT * FROM federated.t1 WHERE col2 = 'eeeeeeeeeeeeeeeeeee';
--#
-- source: suite/federated/t/federated.test:617
SELECT * FROM federated.t1 WHERE col3 = 'bababababa';
--#
-- source: suite/federated/t/federated.test:618
SELECT * FROM federated.t1 WHERE col1 =  'gggg' AND col2 = 'ggggggggggggggggggg';
--#
-- source: suite/federated/t/federated.test:619
SELECT * FROM federated.t1 WHERE col1 =  'gggg' AND col3 = 'gagagagaga';
--#
-- source: suite/federated/t/federated.test:620
SELECT * FROM federated.t1 WHERE col1 =  'ffff' AND col4 = 'fcfcfcfcfcfcfcfc';
--#
-- source: suite/federated/t/federated.test:622
SELECT * FROM federated.t1 WHERE col1 >  'bbbb';
--#
-- source: suite/federated/t/federated.test:624
SELECT * FROM federated.t1 WHERE col1 >=  'bbbb';
--#
-- source: suite/federated/t/federated.test:625
SELECT * FROM federated.t1 WHERE col1 <  'bbbb';
--#
-- source: suite/federated/t/federated.test:627
SELECT * FROM federated.t1 WHERE col1 <=  'bbbb';
--#
-- source: suite/federated/t/federated.test:629
SELECT * FROM federated.t1 WHERE col1 <>  'bbbb';
--#
-- source: suite/federated/t/federated.test:630
SELECT * FROM federated.t1 WHERE col1 LIKE  'b%';
--#
-- source: suite/federated/t/federated.test:632
SELECT * FROM federated.t1 WHERE col4 LIKE  '%b%';
--#
-- source: suite/federated/t/federated.test:634
SELECT * FROM federated.t1 WHERE col1 NOT LIKE  'c%';
--#
-- source: suite/federated/t/federated.test:635
SELECT * FROM federated.t1 WHERE col4 NOT LIKE  '%c%';
--#
-- source: suite/federated/t/federated.test:638
CREATE TABLE federated.t1 (
  `col1` varchar(8) NOT NULL DEFAULT '',
  `col2` int(8) NOT NULL DEFAULT 0,
  `col3` varchar(8) NOT NULL DEFAULT '',
  primary key (`col1`, `col2`, `col3`));
--#
-- source: suite/federated/t/federated.test:656
INSERT INTO federated.t1 VALUES ('a00', '110', 'cc0');
--#
-- source: suite/federated/t/federated.test:657
INSERT INTO federated.t1 VALUES ('aaa', '111', 'ccc');
--#
-- source: suite/federated/t/federated.test:658
INSERT INTO federated.t1 VALUES ('bbb', '222', 'yyy');
--#
-- source: suite/federated/t/federated.test:659
INSERT INTO federated.t1 VALUES ('ccc', '111', 'zzz');
--#
-- source: suite/federated/t/federated.test:660
INSERT INTO federated.t1 VALUES ('ccd', '112', 'zzzz');
--#
-- source: suite/federated/t/federated.test:665
SELECT col3 FROM federated.t1 WHERE  (
(col1 = 'aaa' AND col2 >= '111') OR col1 > 'aaa') AND 
(col1 < 'ccc' OR ( col1 = 'ccc' AND col2 <= '111'));
--#
-- source: suite/federated/t/federated.test:678
CREATE TABLE federated.t1 (
    `id` int,
    `name` varchar(32),
    `floatval` float,
    `other` int)
DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:698
INSERT INTO federated.t1 values (NULL, NULL, NULL, NULL);
--#
-- source: suite/federated/t/federated.test:700
INSERT INTO federated.t1 (id) VALUES (1);
--#
-- source: suite/federated/t/federated.test:701
INSERT INTO federated.t1 (name, floatval, other)
  VALUES ('foo', 33.33333332, NULL);
--#
-- source: suite/federated/t/federated.test:703
INSERT INTO federated.t1 (name, floatval, other)
  VALUES (0, 00.3333, NULL);
--#
-- source: suite/federated/t/federated.test:707
SELECT count(*) FROM federated.t1 
WHERE id IS NULL 
AND name IS NULL 
AND floatval IS NULL
AND other IS NULL;
--#
-- source: suite/federated/t/federated.test:716
CREATE TABLE federated.t1 (
    `blurb_id` int NOT NULL DEFAULT 0,
    `blurb` text default '',
    PRIMARY KEY (blurb_id))
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:734
INSERT INTO federated.t1 VALUES (1, " MySQL supports a number of column types in several categories: numeric types, date and time types, and string (character) types.  This chapter first gives an overview of these column types, and then provides a more detailed description of the properties of the types in each category, and a summary of the column type storage requirements.  The overview is intentionally brief.  The more detailed descriptions should be consulted for additional information about particular column types, such as the allowable formats in which you can specify values.");
--#
-- source: suite/federated/t/federated.test:735
INSERT INTO federated.t1 VALUES (2, "All arithmetic is done using signed BIGINT or DOUBLE values, so you should not use unsigned big integers larger than 9223372036854775807 (63 bits) except with bit functions! If you do that, some of the last digits in the result may be wrong because of rounding errors when converting a BIGINT value to a DOUBLE.");
--#
-- source: suite/federated/t/federated.test:736
INSERT INTO federated.t1 VALUES (3, " A floating-point number.  p represents the precision. It can be from 0 to 24 for a single-precision floating-point number and from 25 to 53 for a double-precision floating-point number. These types are like the FLOAT and DOUBLE types described immediately following.  FLOAT(p) has the same range as the corresponding FLOAT and DOUBLE types, but the display size and number of decimals are undefined.  ");
--#
-- source: suite/federated/t/federated.test:743
CREATE TABLE federated.t1 (
    `a` int NOT NULL,
    `b` int NOT NULL,
    `c` int NOT NULL,
    PRIMARY KEY (a),key(b));
--#
-- source: suite/federated/t/federated.test:762
INSERT INTO federated.t1 VALUES (3,3,3),(1,1,1),(2,2,2),(4,4,4);
--#
-- source: suite/federated/t/federated.test:767
CREATE TABLE federated.t1 (i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, i17
int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b varchar(256)) 
row_format=dynamic;
--#
-- source: suite/federated/t/federated.test:899
(i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, 
i17 int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b varchar(256))
row_format=dynamic
ENGINE="FEDERATED"
DEFAULT CHARSET=latin1
CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1029
INSERT INTO federated.t1
values (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, "PatrickG");
--#
-- source: suite/federated/t/federated.test:1069
UPDATE federated.t1 SET b=repeat('a',256);
--#
-- source: suite/federated/t/federated.test:1070
UPDATE federated.t1 SET i1=0, i2=0, i3=0, i4=0, i5=0, i6=0, i7=0, i8=0, i9=0, i10=0;
--#
-- source: suite/federated/t/federated.test:1071
SELECT * FROM federated.t1 WHERE i9=0 and i10=0;
--#
-- source: suite/federated/t/federated.test:1072
UPDATE federated.t1 SET i50=20;
--#
-- source: suite/federated/t/federated.test:1074
DELETE FROM federated.t1 WHERE i51=20;
--#
-- source: suite/federated/t/federated.test:1076
DELETE FROM federated.t1 WHERE i50=20;
--#
-- source: suite/federated/t/federated.test:1081
CREATE TABLE federated.t1 (id int NOT NULL auto_increment, code char(20) NOT NULL, fileguts blob NOT NULL, creation_date datetime, entered_time datetime default '2004-04-04 04:04:04', PRIMARY KEY(id), index(code), index(fileguts(10))) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1087
id int NOT NULL auto_increment,
    code char(20) NOT NULL,
    fileguts blob NOT NULL,
    creation_date datetime,
    entered_time datetime default '2004-04-04 04:04:04',
    PRIMARY KEY(id),
    index(code),
    index(fileguts(10)))
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1097
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('ASDFWERQWETWETAWETA', '*()w*09*$()*#)(*09*^90*d)(*s()d8g)(s*ned)(*)(s*d)(*hn(d*)(*sbn)D((#$*(#*%%&#&^$#&#&#&#&^&#*&*#$*&^*(&#(&Q*&&(*!&!(*&*(#&*(%&#<S-F8>*<S-F8><S-F8><S-F8>#<S-F8>#<S-F8>#<S-F8>[[', '2003-03-03 03:03:03');
--#
-- source: suite/federated/t/federated.test:1098
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('DEUEUEUEUEUEUEUEUEU', '*()w*09*$()*#)(*09*^90*d)(*s()d8g)(s*ned)(*)(s*d)(*hn(d*)(*sbn)D((#$*(#*%%&#&^$#&#&#&#&^&#*&*#$*&^*(&#(&Q*&&(*!&!(*&*(#&*(%&#<S-F8>*<S-F8><S-F8><S-F8>#<S-F8>#<S-F8>#<S-F8>[[', '2004-04-04 04:04:04');
--#
-- source: suite/federated/t/federated.test:1099
INSERT INTO federated.t1 (code, fileguts, creation_date) VALUES ('DEUEUEUEUEUEUEUEUEU', 'jimbob', '2004-04-04 04:04:04');
--#
-- source: suite/federated/t/federated.test:1103
SELECT * FROM federated.t1 WHERE fileguts = 'jimbob';
--#
-- source: suite/federated/t/federated.test:1108
CREATE TABLE federated.t1 (`a` BLOB);
--#
-- source: suite/federated/t/federated.test:1118
INSERT INTO federated.t1 VALUES (0x00);
--#
-- source: suite/federated/t/federated.test:1119
INSERT INTO federated.t1 VALUES (0x0001);
--#
-- source: suite/federated/t/federated.test:1120
INSERT INTO federated.t1 VALUES (0x0100);
--#
-- source: suite/federated/t/federated.test:1122
SELECT HEX(a) FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:1161
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    `country_id` int(20) NOT NULL DEFAULT 0,
    `name` varchar(32),
    `other` varchar(20),
    PRIMARY KEY  (`id`),
    key (country_id));
--#
-- source: suite/federated/t/federated.test:1170
DROP TABLE IF EXISTS federated.countries;
--#
-- source: suite/federated/t/federated.test:1171
CREATE TABLE federated.countries (
    `id` int(20) NOT NULL auto_increment,
    `country` varchar(32),
    PRIMARY KEY (id));
--#
-- source: suite/federated/t/federated.test:1175
INSERT INTO federated.countries (country) VALUES ('India');
--#
-- source: suite/federated/t/federated.test:1176
INSERT INTO federated.countries (country) VALUES ('Germany');
--#
-- source: suite/federated/t/federated.test:1177
INSERT INTO federated.countries (country) VALUES ('Italy');
--#
-- source: suite/federated/t/federated.test:1178
INSERT INTO federated.countries (country) VALUES ('Finland');
--#
-- source: suite/federated/t/federated.test:1179
INSERT INTO federated.countries (country) VALUES ('Ukraine');
--#
-- source: suite/federated/t/federated.test:1193
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Kumar', 1, 11111);
--#
-- source: suite/federated/t/federated.test:1194
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Lenz', 2, 22222);
--#
-- source: suite/federated/t/federated.test:1195
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Marizio', 3, 33333);
--#
-- source: suite/federated/t/federated.test:1196
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Monty', 4, 33333);
--#
-- source: suite/federated/t/federated.test:1197
INSERT INTO federated.t1 (name, country_id, other) VALUES ('Sanja', 5, 33333);
--#
-- source: suite/federated/t/federated.test:1201
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country 
FROM federated.t1, federated.countries WHERE
federated.t1.country_id = federated.countries.id;
--#
-- source: suite/federated/t/federated.test:1206
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country
FROM federated.t1 INNER JOIN federated.countries ON
federated.t1.country_id = federated.countries.id;
--#
-- source: suite/federated/t/federated.test:1211
SELECT federated.t1.name AS name, federated.t1.country_id AS country_id,
federated.t1.other AS other, federated.countries.country AS country
FROM federated.t1 INNER JOIN federated.countries ON
federated.t1.country_id = federated.countries.id
WHERE federated.t1.name = 'Monty';
--#
-- source: suite/federated/t/federated.test:1234
DROP TABLE federated.countries;
--#
-- source: suite/federated/t/federated.test:1248
DROP TABLE IF EXISTS federated.normal_table;
--#
-- source: suite/federated/t/federated.test:1251
CREATE TABLE federated.normal_table (
  `id` int(4) NOT NULL,
  `name` varchar(10) default NULL
  ) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1258
DROP TABLE IF EXISTS federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1269
INSERT INTO federated.alter_me (id, name) VALUES (1, 'Monty');
--#
-- source: suite/federated/t/federated.test:1270
INSERT INTO federated.alter_me (id, name) VALUES (2, 'David');
--#
-- source: suite/federated/t/federated.test:1272
SELECT * FROM federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1279
DROP TABLE federated.alter_me;
--#
-- source: suite/federated/t/federated.test:1281
DROP TABLE federated.normal_table;
--#
-- source: suite/federated/t/federated.test:1291
CREATE TABLE federated.t1 (
  `bitty` bit(3)
) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1307
INSERT INTO federated.t1 VALUES (b'001');
--#
-- source: suite/federated/t/federated.test:1308
INSERT INTO federated.t1 VALUES (b'010');
--#
-- source: suite/federated/t/federated.test:1309
INSERT INTO federated.t1 VALUES (b'011');
--#
-- source: suite/federated/t/federated.test:1310
INSERT INTO federated.t1 VALUES (b'100');
--#
-- source: suite/federated/t/federated.test:1311
INSERT INTO federated.t1 VALUES (b'101');
--#
-- source: suite/federated/t/federated.test:1312
INSERT INTO federated.t1 VALUES (b'110');
--#
-- source: suite/federated/t/federated.test:1313
INSERT INTO federated.t1 VALUES (b'111');
--#
-- source: suite/federated/t/federated.test:1314
select * FROM federated.t1;
--#
-- source: suite/federated/t/federated.test:1315
drop table federated.t1;
--#
-- source: suite/federated/t/federated.test:1325
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL auto_increment,
    PRIMARY KEY  (`id`));
--#
-- source: suite/federated/t/federated.test:1363
DROP TABLE IF EXISTS federated.bug_17377_table;
--#
-- source: suite/federated/t/federated.test:1366
CREATE TABLE federated.bug_17377_table (
`fld_cid` bigint(20) NOT NULL auto_increment,
`fld_name` varchar(255) NOT NULL default '',
`fld_parentid` bigint(20) NOT NULL default '0',
`fld_delt` int(1) NOT NULL default '0',
PRIMARY KEY (`fld_cid`),
KEY `fld_parentid` (`fld_parentid`),
KEY `fld_delt` (`fld_delt`),
KEY `fld_cid` (`fld_cid`)
) ENGINE=MyISAM;
--#
-- source: suite/federated/t/federated.test:1378
insert into federated.bug_17377_table( fld_name )
values
("Mats"), ("Sivert"), ("Sigvard"), ("Torgny"), ("Torkel");
--#
-- source: suite/federated/t/federated.test:1401
select * from federated.t1 where fld_parentid=0 and fld_delt=0
order by fld_name;
--#
-- source: suite/federated/t/federated.test:1405
select * from federated.t1 where fld_parentid=0 and fld_delt=0;
--#
-- source: suite/federated/t/federated.test:1409
DROP TABLE federated.bug_17377_table;
--#
-- source: suite/federated/t/federated.test:1418
create table federated.t1 (i1 int, i2 int, i3 int);
--#
-- source: suite/federated/t/federated.test:1419
create table federated.t2 (id int, c1 varchar(20), c2 varchar(20));
--#
-- source: suite/federated/t/federated.test:1423
insert into federated.t1 values (1,5,10),(3,7,12),(4,5,2),(9,10,15),(2,2,2);
--#
-- source: suite/federated/t/federated.test:1424
insert into federated.t2 values (9,"abc","def"),(5,"opq","lmn"),(2,"test t","t test");
--#
-- source: suite/federated/t/federated.test:1425
select * from federated.t1 order by i1;
--#
-- source: suite/federated/t/federated.test:1426
select * from federated.t2;
--#
-- source: suite/federated/t/federated.test:1427
update federated.t1,federated.t2 set t1.i2=15, t2.c2="ppc" where t1.i1=t2.id;
--#
-- source: suite/federated/t/federated.test:1429
select * from federated.t2 order by id;
--#
-- source: suite/federated/t/federated.test:1433
drop table federated.t1, federated.t2;
--#
-- source: suite/federated/t/federated.test:1441
create table federated.t1 (i1 int, i2 int, i3 int, primary key (i1));
--#
-- source: suite/federated/t/federated.test:1442
create table federated.t2 (id int, c1 varchar(20), c2 varchar(20), primary key (id));
--#
-- source: suite/federated/t/federated.test:1467
DROP TABLE IF EXISTS federated.test;
--#
-- source: suite/federated/t/federated.test:1469
CREATE TABLE federated.test (
    `id` int(11) NOT NULL,
    `val1` varchar(255) NOT NULL,
    `val2` varchar(255) NOT NULL,
    PRIMARY KEY  (`id`)
    ) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1478
DROP TABLE IF EXISTS federated.test_local;
--#
-- source: suite/federated/t/federated.test:1479
DROP TABLE IF EXISTS federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1481
CREATE TABLE federated.test_local (
  `id` int(11) NOT NULL,
  `val1` varchar(255) NOT NULL,
  `val2` varchar(255) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1488
INSERT INTO federated.test_local VALUES (1, 'foo', 'bar'),
(2, 'bar', 'foo');
--#
-- source: suite/federated/t/federated.test:1500
insert into federated.test_remote select * from federated.test_local;
--#
-- source: suite/federated/t/federated.test:1502
select * from federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1504
delete from federated.test_remote where id in (1,2);
--#
-- source: suite/federated/t/federated.test:1510
DROP TABLE federated.test_local;
--#
-- source: suite/federated/t/federated.test:1511
DROP TABLE federated.test_remote;
--#
-- source: suite/federated/t/federated.test:1515
DROP TABLE federated.test;
--#
-- source: suite/federated/t/federated.test:1531
drop table if exists federated.t1;
--#
-- source: suite/federated/t/federated.test:1533
create table federated.t1 (a int, b int, c int);
--#
-- source: suite/federated/t/federated.test:1537
drop table if exists federated.t2;
--#
-- source: suite/federated/t/federated.test:1542
create table federated.t2 (a int, b int);
--#
-- source: suite/federated/t/federated.test:1543
insert into federated.t2 values (13, 17), (19, 23);
--#
-- source: suite/federated/t/federated.test:1546
insert into federated.t1 (a, b) values (1, 2), (3, 5), (7, 11);
--#
-- source: suite/federated/t/federated.test:1547
select * from federated.t1 order by a;
--#
-- source: suite/federated/t/federated.test:1548
delete from federated.t1;
--#
-- source: suite/federated/t/federated.test:1550
insert into federated.t1 (a, b) select * from federated.t2;
--#
-- source: suite/federated/t/federated.test:1616
create table t1 (id int not null auto_increment primary key, val int);
--#
-- source: suite/federated/t/federated.test:1620
(id int not null auto_increment primary key, val int) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1622
insert into t1 values (1,0),(2,0);
--#
-- source: suite/federated/t/federated.test:1623
update t1 set val = NULL where id = 1;
--#
-- source: suite/federated/t/federated.test:1635
create table t1 (a longblob not null);
--#
-- source: suite/federated/t/federated.test:1639
(a longblob not null) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1641
insert into t1 values (repeat('a',5000));
--#
-- source: suite/federated/t/federated.test:1656
CREATE TABLE federated.test (
  `i` int(11) NOT NULL,
  `j` int(11) NOT NULL,
  `c` varchar(30) default NULL,
  PRIMARY KEY  (`i`,`j`),
  UNIQUE KEY `i` (`i`,`c`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1667
DROP TABLE IF EXISTS federated.test1;
--#
-- source: suite/federated/t/federated.test:1668
DROP TABLE IF EXISTS federated.test2;
--#
-- source: suite/federated/t/federated.test:1673
i int not null,
        j int not null,
        c varchar(30),
        primary key (i,j),
        unique key (i, c))
engine = federated
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/test';
--#
-- source: suite/federated/t/federated.test:1683
i int default null,
        j int not null,
        c varchar(30),
        key (i))
engine = federated
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/test';
--#
-- source: suite/federated/t/federated.test:1689
drop table federated.test1, federated.test2;
--#
-- source: suite/federated/t/federated.test:1692
drop table federated.test;
--#
-- source: suite/federated/t/federated.test:1699
create table federated.t1 (a varchar(64)) DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1701
insert into federated.t1 values (0x6DC3A56E6164);
--#
-- source: suite/federated/t/federated.test:1702
select hex(a) from federated.t1;
--#
-- source: suite/federated/t/federated.test:1707
ENGINE=FEDERATED 
connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1'
DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1712
insert into federated.t1 values (0xC3A4C3B6C3BCC39F);
--#
-- source: suite/federated/t/federated.test:1713
insert into federated.t1 values (0xD18DD184D184D0B5D0BAD182D0B8D0B2D0BDD183D18E);
--#
-- source: suite/federated/t/federated.test:1730
CREATE TABLE federated.t1 (
    categoryId int(11) NOT NULL AUTO_INCREMENT,
    domainId varchar(745) NOT NULL DEFAULT '',
    categoryName varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (categoryId),
    UNIQUE KEY idx_unique_category_categoryName (domainId, categoryName),
    KEY idx_category_domainId (domainId)
  ) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated.test:1742
categoryId int(11) NOT NULL AUTO_INCREMENT,
    domainId varchar(745) NOT NULL DEFAULT '',
    categoryName varchar(255) NOT NULL DEFAULT '',
    PRIMARY KEY (categoryId),
    UNIQUE KEY idx_unique_category_categoryName (domainId, categoryName),
    KEY idx_category_domainId (domainId)
  ) ENGINE=FEDERATED DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1752
insert into federated.t1 (domainId, categoryName) values ( '1231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231231  300', '1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345  250');
--#
-- source: suite/federated/t/federated.test:1753
insert into federated.t1 (domainId, categoryName) values ( '12312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312312  301', '12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456  250');
--#
-- source: suite/federated/t/federated.test:1754
insert into federated.t1 (domainId, categoryName) values ('a', 'b');
--#
-- source: suite/federated/t/federated.test:1756
select categoryId from federated.t1 order by domainId, categoryName;
--#
-- source: suite/federated/t/federated.test:1757
select categoryId from federated.t1 where domainId='a' and categoryName='b' order by categoryId;
--#
-- source: suite/federated/t/federated.test:1759
select categoryId from federated.t1 where domainId<>'a' and categoryName<>'b' order by categoryId;
--#
-- source: suite/federated/t/federated.test:1770
create table federated.t1 (a int primary key, b varchar(64))
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1779
insert ignore into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated.test:1780
select * from federated.t1;
--#
-- source: suite/federated/t/federated.test:1783
replace into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated.test:1786
update ignore federated.t1 set a=a+1;
--#
-- source: suite/federated/t/federated.test:1810
insert into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe")
on duplicate key update a=a+100;
--#
-- source: suite/federated/t/federated.test:1824
create table federated.t1 (a int primary key);
--#
-- source: suite/federated/t/federated.test:1827
ENGINE=FEDERATED
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated.test:1829
insert into federated.t1 (a) values (1);
--#
-- source: suite/federated/t/federated.test:1837
CREATE TABLE federated.t1 (a INT PRIMARY KEY) DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1841
ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1'
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:1845
SELECT transactions FROM information_schema.engines WHERE engine="FEDERATED";
--#
-- source: suite/federated/t/federated.test:1846
INSERT INTO federated.t1 VALUES (1);
--#
-- source: suite/federated/t/federated.test:1848
INSERT INTO federated.t1 VALUES (2);
--#
-- source: suite/federated/t/federated.test:1861
create table t1 (a varchar(256));
--#
-- source: suite/federated/t/federated.test:1870
insert into t1 values (repeat('a',200));
--#
-- source: suite/federated/t/federated.test:1878
(a varchar(256)) engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/v1';
--#
-- source: suite/federated/t/federated.test:1881
select 1 from t1 order by a;
--#
-- source: suite/federated/t/federated.test:1892
CREATE TABLE t1 (a INT, b INT, KEY(a,b));
--#
-- source: suite/federated/t/federated.test:1893
INSERT INTO t1 VALUES(NULL,1),(1,NULL),(NULL,NULL),(1,1),(2,2);
--#
-- source: suite/federated/t/federated.test:1903
SELECT * FROM t1 WHERE a IS NOT NULL;
--#
-- source: suite/federated/t/federated.test:1905
SELECT * FROM t1 WHERE a=1 AND b=1;
--#
-- source: suite/federated/t/federated.test:1908
SELECT * FROM t1 WHERE a IS NULL AND b=1;
--#
-- source: suite/federated/t/federated.test:1910
SELECT * FROM t1 WHERE a IS NOT NULL AND b=1;
--#
-- source: suite/federated/t/federated.test:1925
CREATE TABLE t1 (a INT) ENGINE=federated CONNECTION='mysql://@:://';
--#
-- source: suite/federated/t/federated.test:1934
CREATE TABLE t1 (a LONGBLOB, b LONGBLOB);
--#
-- source: suite/federated/t/federated.test:1935
INSERT INTO t1 VALUES ('aaaaaaaaaaaaaaaaaaaaaaaaaaaa', NULL);
--#
-- source: suite/federated/t/federated.test:1939
(a LONGBLOB, b LONGBLOB) ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1953
CREATE TABLE t1 (a TEXT, b TEXT, KEY(b(1)));
--#
-- source: suite/federated/t/federated.test:1954
INSERT INTO t1 VALUES (NULL, NULL), (NULL, NULL), (NULL, NULL), (NULL, NULL);
--#
-- source: suite/federated/t/federated.test:1958
(a TEXT, b TEXT, KEY(b(1))) ENGINE=FEDERATED
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/test/t1';
--#
-- source: suite/federated/t/federated.test:1960
SELECT t1.a FROM t1, t1 as t2 WHERE t2.b NOT LIKE t1.b;
--#
-- source: suite/federated/t/federated.test:1971
CREATE TABLE t1(id VARCHAR(20) NOT NULL, PRIMARY KEY(id));
--#
-- source: suite/federated/t/federated.test:1972
INSERT INTO  t1 VALUES ('text1'),('text2'),('text3'),('text4');
--#
-- source: suite/federated/t/federated.test:2001
CREATE TABLE federated.t1(a TEXT);
--#
-- source: suite/federated/t/federated.test:2002
INSERT INTO federated.t1 VALUES('abc'), ('gh'), ('f'), ('ijk'), ('de');
--#
-- source: suite/federated/t/federated.test:2008
SELECT * FROM federated.t1 ORDER BY A;
--#
-- source: suite/federated/t/federated.test:2009
SELECT * FROM federated.t1 ORDER BY A DESC;
--#
-- source: suite/federated/t/federated.test:2025
CREATE TABLE federated.t1 (a INT PRIMARY KEY, b varchar(64)) ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2029
ENGINE=FEDERATED
  connection='mysql://root@127.0.0.1:$MASTER_MYPORT/federated/t1'
  DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/federated/t/federated.test:2033
INSERT INTO federated.t1 VALUES (1,"Larry"), (2,"Curly"), (3,"Moe");
--#
-- source: suite/federated/t/federated.test:2034
CREATE TABLE federated.t1_child(a int);
--#
-- source: suite/federated/t/federated.test:2036
INSERT INTO federated.t1_child VALUES (1), (3);
--#
-- source: suite/federated/t/federated.test:2038
SELECT * FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2041
DELETE FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2045
DELETE IGNORE FROM federated.t2;
--#
-- source: suite/federated/t/federated.test:2047
DELETE IGNORE FROM federated.t2 where a>1;
--#
-- source: suite/federated/t/federated.test:2049
INSERT INTO federated.t2 VALUES (2,"Curly"),(6,"James");
--#
-- source: suite/federated/t/federated.test:2055
DROP TABLE federated.t1_child;
--#
-- source: suite/federated/t/federated.test:2066
CREATE TABLE federated.parent(a INT, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2067
CREATE TABLE federated.child(a INT, b INT, PRIMARY KEY(b),FOREIGN KEY(a) REFERENCES federated.parent(a))ENGINE=InnoDB;
--#
-- source: suite/federated/t/federated.test:2068
INSERT federated.parent VALUES (1);
--#
-- source: suite/federated/t/federated.test:2069
INSERT federated.child VALUES (1,1);
--#
-- source: suite/federated/t/federated.test:2075
FOREIGN KEY(a) REFERENCES federated.parent(a))
     ENGINE=FEDERATED
     CONNECTION='mysql://root@127.0.0.1:$MASTER_MYPORT/federated/child';
--#
-- source: suite/federated/t/federated.test:2079
SELECT * FROM federated.child;
--#
-- source: suite/federated/t/federated_archive.test:7
DROP TABLE IF EXISTS federated.archive_table;
--#
-- source: suite/federated/t/federated_archive.test:10
CREATE TABLE federated.archive_table (
  `id` int(4) NOT NULL,
  `name` varchar(54) default NULL
  ) ENGINE=ARCHIVE DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_archive.test:31
INSERT INTO federated.t1 (id, name) VALUES (2, 'bar');
--#
-- source: suite/federated/t/federated_archive.test:36
DELETE FROM federated.t1 WHERE id = 1;
--#
-- source: suite/federated/t/federated_archive.test:42
UPDATE federated.t1 SET name='baz' WHERE id = 1;
--#
-- source: suite/federated/t/federated_archive.test:54
DROP TABLE federated.archive_table;
--#
-- source: suite/federated/t/federated_bug_13118.test:5
DROP TABLE IF EXISTS federated.bug_13118_table;
--#
-- source: suite/federated/t/federated_bug_13118.test:8
CREATE TABLE federated.bug_13118_table (
  `foo` integer,
  `bar` integer
  );
--#
-- source: suite/federated/t/federated_bug_13118.test:26
SELECT * from federated.t1;
--#
-- source: suite/federated/t/federated_bug_13118.test:28
INSERT INTO federated.t1 VALUES (1,1);
--#
-- source: suite/federated/t/federated_bug_13118.test:37
DROP TABLE federated.bug_13118_table;
--#
-- source: suite/federated/t/federated_bug_25714.test:23
CREATE TABLE federated.t1 (
    `id` int auto_increment primary key, 
	`value` int
    ) ENGINE=MyISAM;
--#
-- source: suite/federated/t/federated_bug_25714.test:27
INSERT INTO federated.t1 SET value=1;
--#
-- source: suite/federated/t/federated_bug_25714.test:28
INSERT INTO federated.t1 SET value=2;
--#
-- source: suite/federated/t/federated_bug_25714.test:45
INSERT INTO federated.t1 SET value=4;
--#
-- source: suite/federated/t/federated_bug_33500956.test:17
CREATE TABLE federated.t1 (
  a int
  );
--#
-- source: suite/federated/t/federated_bug_33500956.test:30
a int
    ) ENGINE="FEDERATED"
    CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_bug_33962357.test:19
INSERT INTO federated.t1 (a) VALUES (42);
--#
-- source: suite/federated/t/federated_bug_33962357.test:46
a int
    ) ENGINE="FEDERATED"
    CONNECTION='fedlink/t1';
--#
-- source: suite/federated/t/federated_bug_35333.test:17
DROP TABLE IF EXISTS realdb.t0;
--#
-- source: suite/federated/t/federated_bug_35333.test:18
DROP TABLE IF EXISTS federated.t0;
--#
-- source: suite/federated/t/federated_bug_35333.test:24
CREATE TABLE realdb.t0 (a text, b text) ENGINE=MYISAM;
--#
-- source: suite/federated/t/federated_bug_35333.test:29
CREATE TABLE federated.t0 (a text, b text) ENGINE=FEDERATED
    CONNECTION='mysql://root@127.0.0.1:63333/realdb/t0';
--#
-- source: suite/federated/t/federated_bug_35333.test:40
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, TABLE_ROWS, DATA_LENGTH, TABLE_COMMENT
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_SCHEMA = 'realdb' OR TABLE_SCHEMA = 'federated'
  ORDER BY TABLE_SCHEMA, TABLE_NAME;
--#
-- source: suite/federated/t/federated_bug_35333.test:64
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE, ENGINE, ROW_FORMAT, TABLE_ROWS, DATA_LENGTH, TABLE_COMMENT
       FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1';
--#
-- source: suite/federated/t/federated_connection_attrs.test:9
CREATE TABLE federated.t1 (a int, b int) DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_connection_attrs.test:10
INSERT INTO federated.t1 VALUES (1,1),(2,2);
--#
-- source: suite/federated/t/federated_connection_attrs.test:15
ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_connection_attrs.test:18
SELECT * FROM federated.t1 ORDER BY a;
--#
-- source: suite/federated/t/federated_connection_attrs.test:22
SELECT COUNT(*) FROM performance_schema.session_account_connect_attrs
   WHERE ATTR_NAME='program_name' AND ATTR_VALUE='mysqld';
--#
-- source: suite/federated/t/federated_get_table_share.test:30
CREATE TABLE federated.ta (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:31
CREATE TABLE federated.tb (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:32
CREATE TABLE new_federated.ta (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:33
CREATE TABLE new_federated.tb (pk integer primary key);
--#
-- source: suite/federated/t/federated_get_table_share.test:41
CREATE TABLE federated.ta (pk integer primary key)
  ENGINE= FEDERATED CONNECTION= 's';
--#
-- source: suite/federated/t/federated_get_table_share.test:43
CREATE TABLE federated.tb (pk integer primary key)
  ENGINE= FEDERATED CONNECTION= 's';
--#
-- source: suite/federated/t/federated_get_table_share.test:50
SELECT * from mysql.servers;
--#
-- source: suite/federated/t/federated_get_table_share.test:51
INSERT INTO federated.ta VALUES(0);
--#
-- source: suite/federated/t/federated_get_table_share.test:52
SELECT * from federated.ta;
--#
-- source: suite/federated/t/federated_get_table_share.test:89
SELECT * from federated.tb;
--#
-- source: suite/federated/t/federated_get_table_share.test:143
DROP TABLE federated.ta, federated.tb;
--#
-- source: suite/federated/t/federated_get_table_share.test:144
DROP TABLE new_federated.ta, new_federated.tb;
--#
-- source: suite/federated/t/federated_innodb.test:10
create table federated.t1 (a int primary key, b varchar(64))
  engine=myisam;
--#
-- source: suite/federated/t/federated_innodb.test:15
engine=federated
  connection='mysql://root@127.0.0.1:$SLAVE_MYPORT/federated/t1';
--#
-- source: suite/federated/t/federated_innodb.test:19
insert into federated.t1 values (1,"Larry"), (2,"Curly"), (1,"Moe");
--#
-- source: suite/federated/t/federated_plugin.test:13
CREATE TABLE t1(a int) ENGINE=FEDERATED
  CONNECTION='mysql://root@localhost:$MASTER_MYPORT/test/t2';
--#
-- source: suite/federated/t/federated_server.test:13
DROP TABLE IF EXISTS first_db.t1;
--#
-- source: suite/federated/t/federated_server.test:14
CREATE TABLE first_db.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:20
DROP TABLE IF EXISTS first_db.t2;
--#
-- source: suite/federated/t/federated_server.test:21
CREATE TABLE first_db.t2 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:28
DROP TABLE IF EXISTS second_db.t1;
--#
-- source: suite/federated/t/federated_server.test:29
CREATE TABLE second_db.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:35
DROP TABLE IF EXISTS second_db.t2;
--#
-- source: suite/federated/t/federated_server.test:36
CREATE TABLE second_db.t2 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  DEFAULT CHARSET=latin1;
--#
-- source: suite/federated/t/federated_server.test:69
DROP TABLE IF EXISTS federated.old;
--#
-- source: suite/federated/t/federated_server.test:78
INSERT INTO federated.old (id, name) values (1, 'federated.old-> first_db.t1, url format');
--#
-- source: suite/federated/t/federated_server.test:80
SELECT * FROM federated.old;
--#
-- source: suite/federated/t/federated_server.test:82
DROP TABLE IF EXISTS federated.old2;
--#
-- source: suite/federated/t/federated_server.test:91
INSERT INTO federated.old2 (id, name) values (1, 'federated.old2-> first_db.t2, url format');
--#
-- source: suite/federated/t/federated_server.test:92
SELECT * FROM federated.old2;
--#
-- source: suite/federated/t/federated_server.test:94
DROP TABLE IF EXISTS federated.urldb2t1;
--#
-- source: suite/federated/t/federated_server.test:102
INSERT INTO federated.urldb2t1 (id, name) values (1, 'federated.urldb2t1 -> second_db.t1, url format');
--#
-- source: suite/federated/t/federated_server.test:103
SELECT * FROM federated.urldb2t1;
--#
-- source: suite/federated/t/federated_server.test:105
DROP TABLE IF EXISTS federated.urldb2t2;
--#
-- source: suite/federated/t/federated_server.test:113
INSERT INTO federated.urldb2t2 (id, name) values (1, 'federated.urldb2t2 -> second_db.t2, url format');
--#
-- source: suite/federated/t/federated_server.test:114
SELECT * FROM federated.urldb2t2;
--#
-- source: suite/federated/t/federated_server.test:117
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='server_one';
--#
-- source: suite/federated/t/federated_server.test:124
INSERT INTO federated.t1 (id, name) values (1, 'server_one, new scheme, first_db.t1');
--#
-- source: suite/federated/t/federated_server.test:128
DROP TABLE IF EXISTS federated.whatever;
--#
-- source: suite/federated/t/federated_server.test:129
CREATE TABLE federated.whatever (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ENGINE="FEDERATED" DEFAULT CHARSET=latin1
  CONNECTION='server_one/t1';
--#
-- source: suite/federated/t/federated_server.test:135
INSERT INTO federated.whatever (id, name) values (1, 'server_one, new scheme, whatever, first_db.t1');
--#
-- source: suite/federated/t/federated_server.test:136
SELECT * FROM federated.whatever;
--#
-- source: suite/federated/t/federated_server.test:142
INSERT INTO federated.t1 (id, name) values (1, 'server_two, new scheme, second_db.t1');
--#
-- source: suite/federated/t/federated_server.test:145
INSERT INTO federated.whatever (id, name) values (1, 'server_two, new scheme, whatever, second_db.t1');
--#
-- source: suite/federated/t/federated_server.test:152
select * from mysql.servers order by Server_name;
--#
-- source: suite/federated/t/federated_server.test:155
drop table first_db.t1;
--#
-- source: suite/federated/t/federated_server.test:156
drop table second_db.t1;
--#
-- source: suite/federated/t/federated_server.test:170
CREATE TABLE db_legitimate.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    );
--#
-- source: suite/federated/t/federated_server.test:174
INSERT INTO db_legitimate.t1 VALUES ('1','this is legitimate');
--#
-- source: suite/federated/t/federated_server.test:177
CREATE TABLE db_bogus.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    )
  ;
--#
-- source: suite/federated/t/federated_server.test:182
INSERT INTO db_bogus.t1 VALUES ('2','this is bogus');
--#
-- source: suite/federated/t/federated_server.test:204
CREATE TABLE federated.t1 (
    `id` int(20) NOT NULL,
    `name` varchar(64) NOT NULL default ''
    ) ENGINE = FEDERATED CONNECTION = 's1';
--#
-- source: suite/federated/t/percona_bug1739734.test:24
CREATE TABLE remote_table (
  a INT,
  b INT,
  KEY ab (a,b),
  KEY ba (b,a)
);
--#
-- source: suite/federated/t/percona_bug1739734.test:32
CREATE TABLE local_table (
  a INT,
  b INT,
  KEY ab (a,b),
  KEY ba (b,a)
) ENGINE=federated CONNECTION='local_server/remote_table';
--#
-- source: suite/federated/t/percona_bug1739734.test:39
SELECT * FROM local_table;
--#
-- source: suite/federated/t/percona_bug1739734.test:41
SELECT * FROM local_table USE INDEX (ab)
WHERE a<1 AND b=0;
--#
-- source: suite/federated/t/percona_bug1739734.test:44
SELECT * FROM local_table USE INDEX (ba)
WHERE a<1 AND b=0;
--#
-- source: suite/federated/t/telemetry_traces_server.test:38
SELECT variable_value FROM performance_schema.global_status WHERE variable_name="test_server_telemetry_traces.live_sessions";
--#
-- source: suite/funcs_1/t/charset_collation.test:79
(collation_name LIKE CONCAT(character_set_name,'_general_ci')
    OR
    collation_name LIKE CONCAT(character_set_name,'_bin'));
--#
-- source: suite/funcs_1/t/innodb_views.test:24
DROP TABLE test.tb2;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:130
SELECT * FROM information_schema.tables;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:135
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:139
SELECT LENGTH(table_name) FROM information_schema.tables
WHERE table_schema = 'db_datadict' ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:143
SELECT count(table_name) FROM information_schema.tables
WHERE table_schema LIKE 'db_datadic%';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:148
SELECT CAST((LENGTH(table_schema) + LENGTH(table_name)) AS DECIMAL(15,1))
FROM information_schema.tables
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:153
SELECT table_name FROM information_schema.tables
WHERE table_name IN ('t1_first','t1_second') ORDER BY table_name LIMIT 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:155
SELECT table_name FROM information_schema.tables
WHERE table_name IN ('t1_first','t1_second') ORDER BY table_name LIMIT 1,1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:159
SELECT table_name,table_schema AS my_col FROM information_schema.tables
WHERE table_name = 't1_first' AND table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:164
SELECT HIGH_PRIORITY table_name AS my_col FROM information_schema.tables
WHERE table_name = 't1_first' OR table_name = 't1_second';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:168
SELECT 1 AS my_col FROM information_schema.tables
WHERE table_name = 't1_third';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:172
SELECT table_name,table_schema INTO @table_name,@table_schema
FROM information_schema.tables
WHERE table_schema = 'db_datadict' ORDER BY table_name LIMIT 1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:175
SELECT @table_name,@table_schema;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:193
SELECT table_name FROM information_schema.tables
WHERE table_name = 't1_first'
UNION ALL
SELECT table_name FROM information_schema.tables
WHERE table_name = 't1_second';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:201
SELECT DISTINCT table_schema FROM information_schema.tables
WHERE table_name IN (SELECT table_name FROM information_schema.tables
                     WHERE table_schema = 'db_datadict')
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:208
SELECT table_name FROM information_schema.tables t1
LEFT JOIN information_schema.tables t2 USING(table_name,table_schema)
WHERE t2.table_schema = 'db_datadict'
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:217
SELECT * FROM tables;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:241
SELECT * FROM db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:266
SELECT table_schema,table_name FROM information_schema.tables
WHERE table_schema = 'information_schema' AND table_name = 'TABLES';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:270
SELECT * FROM information_schema.table_privileges
WHERE table_schema = 'information_schema';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:272
SELECT * FROM information_schema.schema_privileges
WHERE table_schema = 'information_schema';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:282
CREATE VIEW db_datadict.v2 AS
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM information_schema.tables WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:285
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM db_datadict.v2;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:287
SELECT TABLE_SCHEMA,TABLE_NAME,TABLE_TYPE
FROM information_schema.tables WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:423
CREATE UNIQUE INDEX UIDX ON db_datadict.t1(f3);
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:428
CREATE VIEW db_datadict.v1 AS SELECT * FROM db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_basics_mixed.test:429
CREATE VIEW db_datadict.v2 AS SELECT * FROM information_schema.tables;
--#
-- source: suite/funcs_1/t/is_character_sets.test:78
INSERT INTO information_schema.character_sets
SELECT * FROM information_schema.character_sets;
--#
-- source: suite/funcs_1/t/is_character_sets.test:82
UPDATE information_schema.character_sets SET description = 'just updated';
--#
-- source: suite/funcs_1/t/is_character_sets.test:85
DELETE FROM information_schema.character_sets WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_character_sets.test:90
CREATE INDEX my_idx ON information_schema.character_sets(character_set_name);
--#
-- source: suite/funcs_1/t/is_character_sets.test:95
ALTER TABLE information_schema.character_sets ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_character_sets.test:98
DROP TABLE information_schema.character_sets;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:75
INSERT INTO information_schema.collation_character_set_applicability
SELECT * FROM information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:79
UPDATE information_schema.collation_character_set_applicability
SET collation_name = 'big6_chinese_ci' WHERE character_set_name = 'big6';
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:82
UPDATE information_schema.collation_character_set_applicability
SET character_set_name = 't_4711';
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:86
DELETE FROM information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:91
CREATE INDEX my_idx
ON information_schema.collation_character_set_applicability(collation_name);
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:95
ALTER TABLE information_schema.collation_character_set_applicability ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_coll_char_set_appl.test:98
DROP TABLE information_schema.collation_character_set_applicability;
--#
-- source: suite/funcs_1/t/is_collations.test:79
INSERT INTO information_schema.collations
SELECT * FROM information_schema.collations;
--#
-- source: suite/funcs_1/t/is_collations.test:82
INSERT INTO information_schema.collations
       (collation_name,character_set_name,id,is_default,is_compiled,sortlen)
VALUES (  'cp1251_bin',          'cp1251',50,        '',         '',0);
--#
-- source: suite/funcs_1/t/is_collations.test:87
UPDATE information_schema.collations SET description = 'just updated';
--#
-- source: suite/funcs_1/t/is_collations.test:90
DELETE FROM information_schema.collations WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_collations.test:95
CREATE INDEX my_idx ON information_schema.collations(character_set_name);
--#
-- source: suite/funcs_1/t/is_collations.test:100
ALTER TABLE information_schema.collations ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_collations.test:105
DROP TABLE information_schema.collations;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:66
SELECT table_catalog, table_schema, table_name, column_name, privilege_type
FROM information_schema.column_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:146
SELECT * FROM information_schema.table_privileges
WHERE grantee LIKE '''testuser%'''
ORDER BY grantee,table_schema,table_name,privilege_type;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:149
SELECT * FROM information_schema.schema_privileges
WHERE grantee LIKE '''testuser%'''
ORDER BY grantee,table_schema,privilege_type;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:233
ALTER TABLE db_datadict.my_table DROP COLUMN f3;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:243
SELECT f1, f3 FROM db_datadict.my_table;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:258
DROP TABLE db_datadict.my_table;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:319
INSERT INTO information_schema.column_privileges
SELECT * FROM information_schema.column_privileges;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:323
UPDATE information_schema.column_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:327
DELETE FROM information_schema.column_privileges WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_column_privileges.test:332
CREATE INDEX my_idx_on_tables
ON information_schema.column_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_column_privileges.test:335
ALTER TABLE information_schema.column_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_column_privileges.test:338
DROP TABLE information_schema.column_privileges;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:92
SELECT table_catalog, table_schema, table_name, column_name
FROM information_schema.columns WHERE table_catalog IS NULL OR table_catalog <> 'def';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:129
CREATE VIEW db_datadict.v1 AS SELECT 1 AS f1, 1 AS f2;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:201
DROP TABLE IF EXISTS test.t1_my_table;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:206
SELECT table_name FROM information_schema.columns
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:215
SELECT * FROM information_schema.columns
WHERE table_name = 't1_my_table';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:227
SELECT table_schema,table_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:234
SELECT table_name, column_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:241
SELECT table_name, column_name, character_maximum_length,
       character_octet_length, column_type
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:265
SELECT table_name, column_name, column_default
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:275
SELECT table_name, column_name, is_nullable
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:285
SELECT table_name, column_name, collation_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:295
SELECT table_name, column_name, character_maximum_length,
       character_octet_length, character_set_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:307
SELECT table_name, column_name, column_comment
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:320
ALTER TABLE db_datadict.t1_my_tablex
ADD COLUMN second_col CHAR(10);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:322
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:328
SELECT table_name, column_name, ordinal_position
FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:344
ALTER TABLE db_datadict.t1_my_tablex
DROP COLUMN first_col;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:351
SELECT table_name, column_name, column_key
FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:364
DROP TABLE db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:372
CREATE VIEW test.t1_my_tablex
AS SELECT 1 AS "col1", 'A' collate latin1_german1_ci AS "col2";
--#
-- source: suite/funcs_1/t/is_columns_cs.test:375
SELECT * FROM information_schema.columns
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:379
DROP VIEW test.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:380
SELECT table_name FROM information_schema.columns
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:423
CREATE TABLE test.t1 (f1 BIGINT);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:426
INSERT INTO information_schema.columns (table_schema,table_name,column_name)
VALUES('test','t1', 'f2');
--#
-- source: suite/funcs_1/t/is_columns_cs.test:429
INSERT INTO information_schema.columns (table_schema,table_name,column_name)
VALUES('test','t2', 'f1');
--#
-- source: suite/funcs_1/t/is_columns_cs.test:433
UPDATE information_schema.columns SET table_name = 't4' WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:436
DELETE FROM information_schema.columns WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_columns_cs.test:441
CREATE INDEX i3 ON information_schema.columns(table_name);
--#
-- source: suite/funcs_1/t/is_columns_cs.test:444
ALTER TABLE information_schema.columns ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_columns_cs.test:447
DROP TABLE information_schema.columns;
--#
-- source: suite/funcs_1/t/is_engines.test:96
INSERT INTO information_schema.engines
SELECT * FROM information_schema.engines;
--#
-- source: suite/funcs_1/t/is_engines.test:100
UPDATE information_schema.engines SET engine = '1234567';
--#
-- source: suite/funcs_1/t/is_engines.test:103
DELETE FROM information_schema.engines WHERE support IN ('DEFAULT','YES');
--#
-- source: suite/funcs_1/t/is_engines.test:108
CREATE INDEX my_idx_on_engines ON information_schema.engines(engine);
--#
-- source: suite/funcs_1/t/is_engines.test:113
ALTER TABLE information_schema.engines ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_engines.test:116
DROP TABLE information_schema.engines;
--#
-- source: suite/funcs_1/t/is_events.test:101
SELECT event_catalog, event_name, event_body, event_type, event_type,
       status, on_completion
FROM information_schema.events
WHERE event_catalog IS NOT NULL or
      event_body NOT IN ('SQL') or
      event_type NOT IN ('ONE TIME','RECURRING') or
      status NOT IN ('ENABLED','DISABLED','REPLICA_SIDE_DISABLED') or
      on_completion NOT IN ('PRESERVE','NOT PRESERVE');
--#
-- source: suite/funcs_1/t/is_events.test:144
INSERT INTO information_schema.events
SELECT * FROM information_schema.events;
--#
-- source: suite/funcs_1/t/is_events.test:148
UPDATE information_schema.events SET event_name = '1234567'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_events.test:152
DELETE FROM information_schema.events WHERE event_catalog IS NULL;
--#
-- source: suite/funcs_1/t/is_events.test:157
CREATE INDEX my_idx_on_events ON information_schema.events(event_name);
--#
-- source: suite/funcs_1/t/is_events.test:162
ALTER TABLE information_schema.events ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_events.test:165
DROP TABLE information_schema.events;
--#
-- source: suite/funcs_1/t/is_extensions.test:9
CREATE TABLE db_datadict.t1
   (f1 CHAR(10), f2 TEXT, f3 DATE, f4 INT AUTO_INCREMENT,
    UNIQUE INDEX MUL_IDX(f1,f3), PRIMARY KEY (f4));
--#
-- source: suite/funcs_1/t/is_extensions.test:15
CREATE TABLE db_datadict.t2
(f1 CHAR(10), f2 TEXT, f3 DATE, f4 INT, PRIMARY KEY (f1,f4));
--#
-- source: suite/funcs_1/t/is_extensions.test:90
DROP TABLE db_datadict.t2;
--#
-- source: suite/funcs_1/t/is_extensions.test:91
DROP TABLE db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:78
SELECT constraint_catalog, constraint_schema, constraint_name, table_catalog,
       table_schema, table_name, column_name
FROM information_schema.key_column_usage
WHERE (constraint_catalog IS NOT NULL OR table_catalog IS NOT NULL) AND
      table_name != 'ndb_binlog_index'
ORDER BY constraint_schema, constraint_name, table_schema, table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:151
DROP TABLE t1_2;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:174
SELECT table_name FROM information_schema.key_column_usage
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:186
SELECT * FROM information_schema.key_column_usage
WHERE table_name = 't1_my_table' ORDER BY column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:191
SELECT DISTINCT table_name FROM information_schema.key_column_usage
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:198
SELECT DISTINCT table_schema,table_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:205
SELECT DISTINCT table_name, column_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:217
table_name, column_name, ordinal_position
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY constraint_schema, constraint_name, table_schema,
         table_name, ordinal_position;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:225
CREATE INDEX f2 ON db_datadict.t1_my_tablex(f2);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:227
DROP INDEX f2 ON db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:239
DROP INDEX my_idx ON db_datadict.t1_my_tablex;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:251
SELECT table_name, column_name
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex'
ORDER BY table_name, column_name;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:256
SELECT table_name, column_name
FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:261
SELECT table_name FROM information_schema.key_column_usage
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:306
DROP TABLE IF EXISTS db_datadict.t1;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:326
INSERT INTO information_schema.key_column_usage
       (constraint_schema, constraint_name, table_name)
VALUES (          'mysql',       'primary',       'db');
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:335
INSERT INTO information_schema.key_column_usage
SELECT * FROM information_schema.key_column_usage;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:349
UPDATE information_schema.key_column_usage
SET  table_name = 'db1' WHERE constraint_name = 'primary';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:359
DELETE FROM information_schema.key_column_usage WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:364
CREATE INDEX i3 ON information_schema.key_column_usage(table_name);
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:367
ALTER TABLE information_schema.key_column_usage ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_key_column_usage.test:370
DROP TABLE information_schema.key_column_usage;
--#
-- source: suite/funcs_1/t/is_routines.test:97
SELECT specific_name,routine_catalog,routine_schema,routine_name,routine_type,
       routine_body,external_name,external_language,parameter_style,sql_path
FROM information_schema.routines
WHERE routine_schema = 'test' AND
   (routine_catalog   IS NOT NULL OR external_name   IS NOT NULL
   OR external_language IS NOT NULL OR sql_path        IS NOT NULL
   OR routine_body      <> 'SQL'    OR parameter_style <> 'SQL'
   OR specific_name     <> routine_name);
--#
-- source: suite/funcs_1/t/is_routines.test:130
INSERT INTO res_6_408002_1(f1, f2, f3, f4)
VALUES('abc', 'xyz', '1989-11-09', 0815);
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:61
SELECT GRANTEE, TABLE_CATALOG, TABLE_SCHEMA, PRIVILEGE_TYPE
FROM information_schema.schema_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:304
INSERT INTO information_schema.schema_privileges
SELECT * FROM information_schema.schema_privileges;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:308
UPDATE information_schema.schema_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:312
DELETE FROM information_schema.schema_privileges
WHERE table_schema = 'db_datadict';
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:318
CREATE INDEX my_idx_on_tables
ON information_schema.schema_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:321
ALTER TABLE information_schema.schema_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_schema_privileges.test:324
DROP TABLE information_schema.schema_privileges;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:84
SELECT table_catalog, table_schema, table_name, index_schema, index_name
FROM information_schema.statistics WHERE table_catalog IS NOT NULL AND
     table_name != 'ndb_binlog_index'
ORDER BY table_schema, table_name, index_schema, index_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:252
SELECT table_name FROM information_schema.statistics
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:256
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%'
ORDER BY table_schema,table_name,index_name,seq_in_index,column_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:265
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:271
CREATE        INDEX f3_f1     ON test.t1_1 (f3,f1);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:273
CREATE UNIQUE INDEX f4x_uni   ON test.t1_1 (f4x);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:275
CREATE        INDEX f2_hash USING HASH ON test.t1_2 (f2);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:280
CREATE        INDEX not_null  ON test.t1_1 (f3x);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:282
CREATE        INDEX f2_prefix ON test.t1_1 (f2(20));
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:284
SELECT * FROM information_schema.statistics
WHERE table_name LIKE 't1_%' AND index_name <> 'PRIMARY'
ORDER BY table_schema,table_name,index_name,seq_in_index,column_name;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:288
DROP TABLE test.t1_2;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:291
SELECT DISTINCT table_name FROM information_schema.statistics
WHERE table_name = 't1_1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:294
SELECT DISTINCT table_name FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:298
SELECT DISTINCT table_schema,table_name FROM information_schema.statistics
WHERE table_name LIKE 't1_1%';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:307
DROP TABLE db_datadict.t1_1x;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:318
SELECT * FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:329
SELECT table_name FROM information_schema.statistics
WHERE table_name = 't1_1x';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:366
INSERT INTO information_schema.statistics
SELECT * FROM information_schema.statistics;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:370
UPDATE information_schema.statistics SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:374
DELETE FROM information_schema.statistics WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:379
CREATE INDEX my_idx_on_statistics
ON information_schema.statistics(table_schema);
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:385
ALTER TABLE information_schema.statistics ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_statistics_cs.test:388
DROP TABLE information_schema.statistics;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:70
SELECT constraint_catalog, constraint_schema, constraint_name,
       table_schema, table_name
FROM information_schema.table_constraints
WHERE constraint_catalog IS NOT NULL AND
      table_name != 'ndb_binlog_index'
ORDER BY table_schema,table_name, constraint_name;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:101
CREATE UNIQUE INDEX my_idx1 ON db_datadict.t1(f6,f1);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:102
CREATE UNIQUE INDEX my_idx2 ON db_datadict.t1(f3);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:176
SELECT table_name FROM information_schema.table_constraints
WHERE table_name LIKE 't1_my_table%';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:186
SELECT constraint_name, table_schema, table_name, constraint_type
FROM information_schema.table_constraints
WHERE table_name = 't1_my_table';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:198
SELECT table_schema,table_name FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:205
table_name, constraint_type
FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex'
ORDER BY table_schema,table_name, constraint_name;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:233
ALTER TABLE db_datadict.t1_my_tablex
DROP COLUMN f2;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:238
SELECT table_name
FROM information_schema.table_constraints
WHERE table_name = 't1_my_tablex';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:303
INSERT INTO information_schema.table_constraints
       (constraint_schema, constraint_name, table_name)
VALUES (          'mysql',       'primary',       'db');
--#
-- source: suite/funcs_1/t/is_table_constraints.test:307
INSERT INTO information_schema.table_constraints
SELECT * FROM information_schema.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:311
UPDATE information_schema.table_constraints
SET  table_name = 'db1' WHERE constraint_name = 'primary';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:315
DELETE FROM information_schema.table_constraints WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_constraints.test:320
CREATE INDEX i3 ON information_schema.table_constraints(table_name);
--#
-- source: suite/funcs_1/t/is_table_constraints.test:323
ALTER TABLE information_schema.table_constraints ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_table_constraints.test:326
DROP TABLE information_schema.table_constraints;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:66
SELECT table_catalog, table_schema, table_name, privilege_type
FROM information_schema.table_privileges WHERE table_catalog IS NOT NULL;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:180
DROP TABLE IF EXISTS test.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:181
DROP VIEW  IF EXISTS test.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:190
CREATE VIEW test.t1_view AS SELECT 1;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:199
SELECT table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:203
SELECT * FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY grantee, table_schema, table_name, privilege_type;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:208
SELECT DISTINCT grantee, table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY grantee, table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:225
SELECT DISTINCT table_schema,table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY table_schema,table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:238
DROP VIEW test.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:239
CREATE VIEW db_datadict.t1_view AS SELECT 1;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:244
SELECT DISTINCT table_name FROM information_schema.table_privileges
WHERE table_name LIKE 't1_%'
ORDER BY table_name;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:259
DROP TABLE db_datadict.t1_table;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:260
DROP VIEW  db_datadict.t1_view;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:320
INSERT INTO information_schema.table_privileges
SELECT * FROM information_schema.table_privileges;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:324
UPDATE information_schema.table_privileges SET table_schema = 'test'
WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:328
DELETE FROM information_schema.table_privileges WHERE table_name = 't1';
--#
-- source: suite/funcs_1/t/is_table_privileges.test:333
CREATE INDEX my_idx_on_tables
ON information_schema.table_privileges(table_schema);
--#
-- source: suite/funcs_1/t/is_table_privileges.test:336
ALTER TABLE information_schema.table_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_table_privileges.test:339
DROP TABLE information_schema.table_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:59
SELECT grantee, table_catalog, privilege_type
FROM information_schema.user_privileges
WHERE table_catalog IS NULL OR table_catalog <> 'def';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:218
CREATE TABLE db_datadict.tb_55 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:229
CREATE TABLE db_datadict.tb_66 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:256
CREATE TABLE db_datadict.tb_56 ( c1 TEXT );
--#
-- source: suite/funcs_1/t/is_user_privileges.test:391
INSERT INTO information_schema.user_privileges
SELECT * FROM information_schema.user_privileges;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:395
UPDATE information_schema.user_privileges
SET PRIVILEGE_TYPE = 'gaming';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:399
DELETE FROM information_schema.user_privileges
WHERE grantee = '''testuser1''@''localhost''';
--#
-- source: suite/funcs_1/t/is_user_privileges.test:405
CREATE INDEX i1 ON information_schema.user_privileges(grantee);
--#
-- source: suite/funcs_1/t/is_user_privileges.test:408
ALTER TABLE information_schema.user_privileges ADD f1 INT;
--#
-- source: suite/funcs_1/t/is_user_privileges.test:411
DROP TABLE information_schema.user_privileges;
--#
-- source: suite/funcs_1/t/myisam_views-big.test:32
(Complicated nested VIEWs) has to be limited to 20 because of
              MyISAM(only) performance issues Bug
--source include/show_msg80.inc
SET @limit1 = 20;
--#
-- source: suite/funcs_1/t/row_count_func.test:36
SELECT a FROM t1 LIMIT 1 INTO @a;
--#
-- source: suite/funcs_1/t/row_count_func.test:79
ALTER TABLE t1 ADD COLUMN b VARCHAR(255);
--#
-- source: suite/funcs_1/t/row_count_func.test:99
INSERT INTO t2 VALUES (ROW_COUNT());
--#
-- source: suite/funcs_1/t/storedproc.test:28
Section 3.1.1 - Syntax checks for the CREATE PROCEDURE, CREATE
FUNCTION, ALTER PROCEDURE, ALTER FUNCTION, DROP PROCEDURE, DROP FUNCTION, SHOW
CREATE PROCEDURE, SHOW CREATE FUNCTION, SHOW CREATE PROCEDURE STATUS, SHOW
CREATE FUNCTION STATUS, and CALL statements:;
--#
-- source: suite/funcs_1/t/storedproc.test:38
Testcase 4.1.1:
-------------
Ensure that all clauses that should be supported are supported
CREATE PROCEDURE;
--#
-- source: suite/funcs_1/t/storedproc.test:80
CREATE PROCEDURE sp1( f1 BINARY )
   LANGUAGE SQL DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:97
CREATE PROCEDURE sp1( f1 BLOB )
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   set @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:114
CREATE PROCEDURE sp1( f1 INT )
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET @v1 = f1;
   SELECT @v1;
END//
delimiter ;//

CALL sp1( 34 );

--replace_column 6 <modified> 7 <created>
SHOW PROCEDURE STATUS WHERE db = 'db_storedproc';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:355
CREATE FUNCTION fn1( f1 MEDIUMTEXT ) RETURNS MEDIUMTEXT
   LANGUAGE SQL DETERMINISTIC SQL SECURITY DEFINER COMMENT 'this is simple'
BEGIN
   SET @v1 = 'hello';
   SET f1 = CONCAT( @v1, f1 );
   RETURN f1;
END//
delimiter ;//

SELECT fn1( ' world');

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:373
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:404
CREATE FUNCTION fn1( f1 DECIMAL(63, 30) ) RETURNS DECIMAL(63, 30)
   LANGUAGE SQL NOT DETERMINISTIC SQL SECURITY INVOKER COMMENT 'this is simple'
BEGIN
   SET f1 = 1000000 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 1.3326e+8 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:465
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT LANGUAGE SQL
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:481
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT DETERMINISTIC
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:497
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT NOT DETERMINISTIC
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:513
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT SQL SECURITY DEFINER
BEGIN
   SET f1 = 1 + f1;
   RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:529
CREATE FUNCTION fn1( f1 SMALLINT ) RETURNS SMALLINT SQL SECURITY INVOKER
BEGIN
  SET f1 = 1 + f1;
  RETURN f1;
END//
delimiter ;//

SELECT fn1( 126 );

--replace_column 6 <modified> 7 <created>
SHOW FUNCTION STATUS LIKE 'fn1';

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP FUNCTION IF EXISTS fn1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2562
CREATE PROCEDURE sp1()
BEGIN
    SET @x = 1;
    SELECT @x;
END//
delimiter ;//


CREATE FUNCTION db_storedproc_3122.sp1() RETURNS DOUBLE RETURN 2.2;
CALL sp1();
  SELECT db_storedproc_3122.sp1();
  USE db_storedproc_3122;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2783
CREATE FUNCTION !_fn1( f1 char(20) ) returns int
BEGIN
   SELECT * from t1 where f2 = f1;
   return 1;
END//
delimiter ;//

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2869
CREATE PROCEDURE sp1( cnt int(20) )
BEGIN
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
END//
delimiter ;//

CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;














delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2897
CREATE PROCEDURE sp1( cnt int(20) )
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
END//
delimiter ;//

CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2912
CREATE PROCEDURE sp1( cnt int(20) )
END
    SELECT count(*) into cnt from t2;
    set @count = cnt;
    SELECT @count;
BEGIN//
delimiter ;//

--error ER_SP_DOES_NOT_EXIST
CALL sp1( 10 );

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2971
CREATE PROCEDURE sp1()
  accessible:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2982
CREATE PROCEDURE sp1()
  add:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:2993
CREATE PROCEDURE sp1()
  all:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3015
CREATE PROCEDURE sp1()
  analyze:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3026
CREATE PROCEDURE sp1()
  and:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3037
CREATE PROCEDURE sp1()
  as:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3048
CREATE PROCEDURE sp1()
  asc:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3059
CREATE PROCEDURE sp1()
  asensitive:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3070
CREATE PROCEDURE sp1()
  before:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3081
CREATE PROCEDURE sp1()
  between:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3092
CREATE PROCEDURE sp1()
  bigint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3103
CREATE PROCEDURE sp1()
  binary:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3114
CREATE PROCEDURE sp1()
  blob:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3125
CREATE PROCEDURE sp1()
  both:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3136
CREATE PROCEDURE sp1()
  by:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3147
CREATE PROCEDURE sp1()
  call:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3158
CREATE PROCEDURE sp1()
  cascade:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3169
CREATE PROCEDURE sp1()
  case:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3180
CREATE PROCEDURE sp1()
  change:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3191
CREATE PROCEDURE sp1()
  char:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3202
CREATE PROCEDURE sp1()
  character:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3213
CREATE PROCEDURE sp1()
  check:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3224
CREATE PROCEDURE sp1()
  collate:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3235
CREATE PROCEDURE sp1()
  column:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3246
CREATE PROCEDURE sp1()
  condition:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3257
CREATE PROCEDURE sp1()
  constraint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3268
CREATE PROCEDURE sp1()
  continue:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3279
CREATE PROCEDURE sp1()
  convert:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3290
CREATE PROCEDURE sp1()
  create:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3301
CREATE PROCEDURE sp1()
  cross:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3312
CREATE PROCEDURE sp1()
  current_date:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3323
CREATE PROCEDURE sp1()
  current_time:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3334
CREATE PROCEDURE sp1()
  current_timestamp:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3345
CREATE PROCEDURE sp1()
  current_user:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3356
CREATE PROCEDURE sp1()
  cursor:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3367
CREATE PROCEDURE sp1()
  database:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3378
CREATE PROCEDURE sp1()
  databases:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3389
CREATE PROCEDURE sp1()
  day_hour:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3400
CREATE PROCEDURE sp1()
  day_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3411
CREATE PROCEDURE sp1()
  day_minute:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3422
CREATE PROCEDURE sp1()
  day_second:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3433
CREATE PROCEDURE sp1()
  dec:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3444
CREATE PROCEDURE sp1()
  decimal:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3455
CREATE PROCEDURE sp1()
  declare:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3466
CREATE PROCEDURE sp1()
  default:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3477
CREATE PROCEDURE sp1()
  delayed:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3488
CREATE PROCEDURE sp1()
  delete:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3499
CREATE PROCEDURE sp1()
  desc:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3510
CREATE PROCEDURE sp1()
  describe:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3521
CREATE PROCEDURE sp1()
  deterministic:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3532
CREATE PROCEDURE sp1()
  distinct:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3543
CREATE PROCEDURE sp1()
  distinctrow:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3554
CREATE PROCEDURE sp1()
  div:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3565
CREATE PROCEDURE sp1()
  double:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3576
CREATE PROCEDURE sp1()
drop:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3587
CREATE PROCEDURE sp1()
  dual:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3598
CREATE PROCEDURE sp1()
  each:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3609
CREATE PROCEDURE sp1()
  else:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3620
CREATE PROCEDURE sp1()
  elseif:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3631
CREATE PROCEDURE sp1()
  enclosed:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3642
CREATE PROCEDURE sp1()
  escaped:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3653
CREATE PROCEDURE sp1()
  exists:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3664
CREATE PROCEDURE sp1()
  exit:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3675
CREATE PROCEDURE sp1()
  explain:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3686
CREATE PROCEDURE sp1()
  false:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3697
CREATE PROCEDURE sp1()
  fetch:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3708
CREATE PROCEDURE sp1()
  float:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3719
CREATE PROCEDURE sp1()
  float4:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3730
CREATE PROCEDURE sp1()
  float8:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3741
CREATE PROCEDURE sp1()
  for:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3752
CREATE PROCEDURE sp1()
  force:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3763
CREATE PROCEDURE sp1()
  foreign:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3774
CREATE PROCEDURE sp1()
  from:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3785
CREATE PROCEDURE sp1()
  fulltext:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3796
CREATE PROCEDURE sp1()
  grant:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3807
CREATE PROCEDURE sp1()
  group:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3818
CREATE PROCEDURE sp1()
  having:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3829
CREATE PROCEDURE sp1()
  high_priority:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3840
CREATE PROCEDURE sp1()
  hour_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3851
CREATE PROCEDURE sp1()
  hour_minute:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3862
CREATE PROCEDURE sp1()
  hour_second:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3873
CREATE PROCEDURE sp1()
  if:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3884
CREATE PROCEDURE sp1()
  ignore:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3895
CREATE PROCEDURE sp1()
  in:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3906
CREATE PROCEDURE sp1()
  index:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3917
CREATE PROCEDURE sp1()
  infile:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3928
CREATE PROCEDURE sp1()
  inner:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3939
CREATE PROCEDURE sp1()
  inout:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3950
CREATE PROCEDURE sp1()
  insensitive:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3961
CREATE PROCEDURE sp1()
  insert:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3972
CREATE PROCEDURE sp1()
  int:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3983
CREATE PROCEDURE sp1()
  int1:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:3994
CREATE PROCEDURE sp1()
  int2:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4005
CREATE PROCEDURE sp1()
  int3:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4016
CREATE PROCEDURE sp1()
  int4:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4027
CREATE PROCEDURE sp1()
  int8:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4038
CREATE PROCEDURE sp1()
  integer:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4049
CREATE PROCEDURE sp1()
  interval:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4060
CREATE PROCEDURE sp1()
  into:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4071
CREATE PROCEDURE sp1()
  is:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4082
CREATE PROCEDURE sp1()
  iterate:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4093
CREATE PROCEDURE sp1()
  join:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4104
CREATE PROCEDURE sp1()
  key:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4115
CREATE PROCEDURE sp1()
  keys:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4126
CREATE PROCEDURE sp1()
  kill:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4137
CREATE PROCEDURE sp1()
  leading:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4148
CREATE PROCEDURE sp1()
  leave:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4159
CREATE PROCEDURE sp1()
  left:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4170
CREATE PROCEDURE sp1()
  like:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4181
CREATE PROCEDURE sp1()
  limit:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4192
CREATE PROCEDURE sp1()
  linear:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4203
CREATE PROCEDURE sp1()
  lines:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4214
CREATE PROCEDURE sp1()
  load:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4225
CREATE PROCEDURE sp1()
  localtime:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4236
CREATE PROCEDURE sp1()
  localtimestamp:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4247
CREATE PROCEDURE sp1()
  lock:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4258
CREATE PROCEDURE sp1()
  long:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4269
CREATE PROCEDURE sp1()
  longblob:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4280
CREATE PROCEDURE sp1()
  longtext:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4291
CREATE PROCEDURE sp1()
  loop:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4302
CREATE PROCEDURE sp1()
  low_priority:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4313
CREATE PROCEDURE sp1()
  match:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4324
CREATE PROCEDURE sp1()
  mediumblob:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4335
CREATE PROCEDURE sp1()
  mediumint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4346
CREATE PROCEDURE sp1()
  mediumtext:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4357
CREATE PROCEDURE sp1()
  middleint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4368
CREATE PROCEDURE sp1()
  minute_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4379
CREATE PROCEDURE sp1()
  minute_second:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4390
CREATE PROCEDURE sp1()
  mod:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4401
CREATE PROCEDURE sp1()
  modifies:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4412
CREATE PROCEDURE sp1()
  natural:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4423
CREATE PROCEDURE sp1()
  not:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4434
CREATE PROCEDURE sp1()
  no_write_to_binlog:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4445
CREATE PROCEDURE sp1()
  null:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4457
CREATE PROCEDURE sp1()
  numeric:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4468
CREATE PROCEDURE sp1()
  on:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4479
CREATE PROCEDURE sp1()
  optimize:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4490
CREATE PROCEDURE sp1()
  option:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4501
CREATE PROCEDURE sp1()
  optionally:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4512
CREATE PROCEDURE sp1()
  or:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4523
CREATE PROCEDURE sp1()
  order:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4534
CREATE PROCEDURE sp1()
  out:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4545
CREATE PROCEDURE sp1()
  outer:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4556
CREATE PROCEDURE sp1()
  outfile:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4567
CREATE PROCEDURE sp1()
  precision:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4578
CREATE PROCEDURE sp1()
  primary:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4589
CREATE PROCEDURE sp1()
  procedure:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4600
CREATE PROCEDURE sp1()
  purge:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4611
CREATE PROCEDURE sp1()
  range:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4622
CREATE PROCEDURE sp1()
  read:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4633
CREATE PROCEDURE sp1()
  reads:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;









--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4655
CREATE PROCEDURE sp1()
  read_write:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4666
CREATE PROCEDURE sp1()
  real:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4677
CREATE PROCEDURE sp1()
  references:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4688
CREATE PROCEDURE sp1()
  regexp:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4699
CREATE PROCEDURE sp1()
  release:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4710
CREATE PROCEDURE sp1()
  rename:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4721
CREATE PROCEDURE sp1()
  repeat:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4732
CREATE PROCEDURE sp1()
  replace:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4743
CREATE PROCEDURE sp1()
  require:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4754
CREATE PROCEDURE sp1()
  restrict:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4765
CREATE PROCEDURE sp1()
  return:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4776
CREATE PROCEDURE sp1()
  revoke:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4787
CREATE PROCEDURE sp1()
  right:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4798
CREATE PROCEDURE sp1()
  rlike:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4809
CREATE PROCEDURE sp1()
  schema:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4820
CREATE PROCEDURE sp1()
  schemas:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4831
CREATE PROCEDURE sp1()
  second_microsecond:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4842
CREATE PROCEDURE sp1()
  select:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4853
CREATE PROCEDURE sp1()
  sensitive:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4864
CREATE PROCEDURE sp1()
  separator:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4875
CREATE PROCEDURE sp1()
  set:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4886
CREATE PROCEDURE sp1()
  show:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4897
CREATE PROCEDURE sp1()
  smallint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4908
CREATE PROCEDURE sp1()
  spatial:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4919
CREATE PROCEDURE sp1()
  specific:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4930
CREATE PROCEDURE sp1()
  sql:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4941
CREATE PROCEDURE sp1()
  sqlexception:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4952
CREATE PROCEDURE sp1()
  sqlstate:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4963
CREATE PROCEDURE sp1()
  sqlwarning:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4974
CREATE PROCEDURE sp1()
  sql_big_result:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4985
CREATE PROCEDURE sp1()
  sql_calc_found_rows:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:4996
CREATE PROCEDURE sp1()
  sql_small_result:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5007
CREATE PROCEDURE sp1()
  ssl:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5018
CREATE PROCEDURE sp1()
  starting:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5029
CREATE PROCEDURE sp1()
  straight_join:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5040
CREATE PROCEDURE sp1()
  table:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5051
CREATE PROCEDURE sp1()
  terminated:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5062
CREATE PROCEDURE sp1()
  then:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5073
CREATE PROCEDURE sp1()
  tinyblob:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5084
CREATE PROCEDURE sp1()
  tinyint:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5095
CREATE PROCEDURE sp1()
  tinytext:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5106
CREATE PROCEDURE sp1()
  to:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5117
CREATE PROCEDURE sp1()
  trailing:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5128
CREATE PROCEDURE sp1()
  trigger:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5139
CREATE PROCEDURE sp1()
  true:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5150
CREATE PROCEDURE sp1()
  undo:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5161
CREATE PROCEDURE sp1()
  union:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5172
CREATE PROCEDURE sp1()
  unique:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5194
CREATE PROCEDURE sp1()
  unsigned:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5205
CREATE PROCEDURE sp1()
  update:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5216
CREATE PROCEDURE sp1()
  usage:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5227
CREATE PROCEDURE sp1()
  use:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5238
CREATE PROCEDURE sp1()
  using:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5249
CREATE PROCEDURE sp1()
  utc_date:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5260
CREATE PROCEDURE sp1()
  utc_time:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5271
CREATE PROCEDURE sp1()
  utc_timestamp:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5282
CREATE PROCEDURE sp1()
  values:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5293
CREATE PROCEDURE sp1()
  varbinary:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5304
CREATE PROCEDURE sp1()
  varchar:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5315
CREATE PROCEDURE sp1()
  varcharacter:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5326
CREATE PROCEDURE sp1()
  varying:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5337
CREATE PROCEDURE sp1()
  when:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5348
CREATE PROCEDURE sp1()
  where:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5359
CREATE PROCEDURE sp1()
  while:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5370
CREATE PROCEDURE sp1()
  with:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5381
CREATE PROCEDURE sp1()
  write:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5392
CREATE PROCEDURE sp1()
  xor:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5403
CREATE PROCEDURE sp1()
  year_month:BEGIN
    SELECT @x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5634
CREATE PROCEDURE sp6( )
BEGIN
    declare x default '0' char;
    SELECT x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5646
CREATE PROCEDURE sp6( )
BEGIN
    declare x char, integer default '0';
    SELECT x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5658
CREATE PROCEDURE sp6( )
BEGIN
    declare x1, x2 char, integer default '0', 1;
    SELECT x;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5670
CREATE PROCEDURE sp1( )
BEGIN
   declare char x;
   declare char y;
   SELECT f1, f2 into x, y from t2 limit 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5683
CREATE PROCEDURE sp1( )
BEGIN
   declare char x, y1 integer default 0;
   declare char y;
   SELECT f1, f2 into x, y from t2 limit 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5696
CREATE PROCEDURE sp6( )
BEGIN
    declare x default 'a' char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5707
CREATE PROCEDURE sp6( )
BEGIN
    declare condition notable for sqlstate '42s22';
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5718
CREATE PROCEDURE sp6( )
BEGIN
    declare condition for notable sqlstate '42s22';
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5729
CREATE PROCEDURE sp6( )
BEGIN
    declare condition for sqlstate notable '42s22';
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5740
CREATE PROCEDURE sp6( )
BEGIN
    declare condition for sqlstate '42s22' notable;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5751
CREATE PROCEDURE sp6( )
BEGIN
    declare cursor cur1 for SELECT f1 from db_storedproc.t2;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5762
CREATE PROCEDURE sp6( )
BEGIN
    declare cursor for cur1 SELECT f1 from db_storedproc.t2;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5773
CREATE PROCEDURE sp6( )
BEGIN
    declare cursor for SELECT cur1 f1 from db_storedproc.t2;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5784
CREATE PROCEDURE sp6( )
BEGIN
    declare handler continue for sqlstate '02000' set @x2 = 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5795
CREATE PROCEDURE sp6( )
BEGIN
    declare handler exit for sqlstate '02000' set @x2 = 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp6;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5806
CREATE PROCEDURE sp6( )
BEGIN
    declare handler undo for sqlstate '02000' set @x2 = 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5817
CREATE PROCEDURE sp1( )
BEGIN
    declare char x;
    SELECT f1 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5829
CREATE PROCEDURE sp1( )
BEGIN
    declare char binary  x;
    SELECT f2 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5841
CREATE PROCEDURE sp1( )
BEGIN
    declare char ascii  x;
    SELECT f3 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5853
CREATE PROCEDURE sp1( )
BEGIN
    declare tinytext  x;
    SELECT f4 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5865
CREATE PROCEDURE sp1( )
BEGIN
    declare  x;
    SELECT f5 text  into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5877
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumtext  x;
    SELECT f6 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5889
CREATE PROCEDURE sp1( )
BEGIN
    declare longtext  x;
    SELECT f7 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5901
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyblob  x;
    SELECT f8 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5913
CREATE PROCEDURE sp1( )
BEGIN
    declare blob x;
    SELECT f9 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5925
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumblob  x;
    SELECT f10 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5937
CREATE PROCEDURE sp1( )
BEGIN
    declare longblob  x;
    SELECT f11 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5949
CREATE PROCEDURE sp1( )
BEGIN
    declare binary  x;
    SELECT f12 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5961
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyint  x;
    SELECT f13 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5973
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyint unsigned  x;
    SELECT f14 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5985
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyint zerofill  x;
    SELECT f15 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:5997
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyint unsigned zerofill  x;
    SELECT f16 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6009
CREATE PROCEDURE sp1( )
BEGIN
    declare smallint  x;
    SELECT f17 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6021
CREATE PROCEDURE sp1( )
BEGIN
    declare smallint unsigned   x;
    SELECT f18 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6033
CREATE PROCEDURE sp1( )
BEGIN
    declare smallint zerofill  x;
    SELECT f19 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6045
CREATE PROCEDURE sp1( )
BEGIN
    declare smallint unsigned zerofill  x;
    SELECT f20 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6057
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint  x;
    SELECT f21 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6069
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint unsigned  x;
    SELECT f22 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6081
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint zerofill  x;
    SELECT f23 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6093
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint unsigned zerofill  x;
    SELECT f24 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6105
CREATE PROCEDURE sp1( )
BEGIN
    declare int  x;
    SELECT f25 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6117
CREATE PROCEDURE sp1( )
BEGIN
    declare int unsigned  x;
    SELECT f26 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6129
CREATE PROCEDURE sp1( )
BEGIN
    declare int zerofill  x;
    SELECT f27 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6141
CREATE PROCEDURE sp1( )
BEGIN
    declare int unsigned zerofill  x;
    SELECT f28 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6153
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint  x;
    SELECT f29 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6165
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint unsigned  x;
    elect f30 into x from tb1 limit 9998, 1;
END//
delimiter ;//


--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6178
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint zerofill  x;
    SELECT f31 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6190
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint unsigned zerofill  x;
    SELECT f32 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6202
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal  x;
    SELECT f33 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6214
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal unsigned  x;
    SELECT f34 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6226
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal zerofill  x;
    SELECT f35 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6238
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal unsigned zerofill not null  x;
    SELECT f36 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6250
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (0) not null  x;
    SELECT f37 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6262
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (64) not null  x;
    SELECT f38 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6274
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (0) unsigned not null  x;
    SELECT f39 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6286
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (64) unsigned not null  x;
    SELECT f40 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6298
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (0) zerofill not null  x;
    SELECT f41 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6310
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (64) zerofill not null  x;
    SELECT f42 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6322
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (0) unsigned zerofill not null  x;
    SELECT f43 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6334
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (64) unsigned zerofill not null  x;
    SELECT f44 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6346
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (00) not null  x;
    SELECT f45 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6358
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (63, 30) not null  x;
    SELECT f46 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6370
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (00) unsigned not null  x;
    SELECT f47 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6382
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (63, 30) unsigned not null  x;
    SELECT f48 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6394
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (00) zerofill not null  x;
    SELECT f49 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6406
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (63, 30) zerofill not null  x;
    SELECT f50 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6418
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (00) unsigned zerofill not null  x;
    SELECT f51 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6430
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal (63, 30) unsigned zerofill not null  x;
    SELECT f52 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6442
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric not null  x;
    SELECT f53 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6454
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric unsigned not null  x;
    SELECT f54 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6466
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric zerofill not null  x;
    SELECT f55 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6478
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric unsigned zerofill not null  x;
    SELECT f56 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6490
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (0) not null  x;
    SELECT f57 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6502
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (64) not nul x;
    SELECT f58 into x from tb1 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6514
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (0) unsigned  x;
    SELECT f59 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6526
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (64) unsigned  x;
    SELECT f60 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6538
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (0) zerofill  x;
    SELECT f61 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6550
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (64) zerofill  x;
    SELECT f62 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6562
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (0) unsigned zerofill  x;
    SELECT f63 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6574
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (64) unsigned zerofill  x;
    SELECT f64 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6586
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (00)  x;
    SELECT f65 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6598
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (63, 30)  x;
    SELECT f66 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6611
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (00) unsigned  x;
    SELECT f67 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6623
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (63, 30) unsigned  x;
    SELECT f68 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6635
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (00) zerofill  x;
    SELECT f69 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6647
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (63, 30) zerofill  x;
    SELECT f70 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6659
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (00) unsigned zerofill  x;
    SELECT f71 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6671
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric (63, 30) unsigned zerofill  x;
    SELECT f72 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6683
CREATE PROCEDURE sp1( )
BEGIN
    declare real  x;
    SELECT f73 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6695
CREATE PROCEDURE sp1( )
BEGIN
    declare real unsigned  x;
    SELECT f74 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6707
CREATE PROCEDURE sp1( )
BEGIN
    declare real zerofill  x;
    SELECT f75 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6719
CREATE PROCEDURE sp1( )
BEGIN
    declare real unsigned zerofill  x;
    SELECT f76 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6731
CREATE PROCEDURE sp1( )
BEGIN
    declare double  x;
    SELECT f77 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6743
CREATE PROCEDURE sp1( )
BEGIN
    declare double unsigned  x;
    SELECT f78 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6755
CREATE PROCEDURE sp1( )
BEGIN
    declare double zerofill  x;
    SELECT f79 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6767
CREATE PROCEDURE sp1( )
BEGIN
    declare double unsigned zerofill  x;
    SELECT f80 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6779
CREATE PROCEDURE sp1( )
BEGIN
    declare float not null  x;
    SELECT f81 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6791
CREATE PROCEDURE sp1( )
BEGIN
    declare float unsigned not null  x;
    SELECT f82 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6803
CREATE PROCEDURE sp1( )
BEGIN
    declare float zerofill not null  x;
    SELECT f83 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6815
CREATE PROCEDURE sp1( )
BEGIN
    declare float unsigned zerofill not null  x;
    SELECT f84 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6827
CREATE PROCEDURE sp1( )
BEGIN
    declare float(0) not null  x;
    SELECT f85 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6839
CREATE PROCEDURE sp1( )
BEGIN
    declare float(23) not null  x;
    SELECT f86 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6851
CREATE PROCEDURE sp1( )
BEGIN
    declare float(0) unsigned not null  x;
    SELECT f87 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6863
CREATE PROCEDURE sp1( )
BEGIN
    declare float(23) unsigned not null  x;
    SELECT f88 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6875
CREATE PROCEDURE sp1( )
BEGIN
    declare float(0) zerofill not null  x;
    SELECT f89 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6887
CREATE PROCEDURE sp1( )
BEGIN
    declare float(23) zerofill not null  x;
    SELECT f90 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6899
CREATE PROCEDURE sp1( )
BEGIN
    declare float(0) unsigned zerofill not null  x;
    SELECT f91 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6911
CREATE PROCEDURE sp1( )
BEGIN
    declare float(23) unsigned zerofill not null  x;
    SELECT f92 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6923
CREATE PROCEDURE sp1( )
BEGIN
    declare float(24) not null  x;
    SELECT f93 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6935
CREATE PROCEDURE sp1( )
BEGIN
    declare float(53) not null  x;
    SELECT f94 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6947
CREATE PROCEDURE sp1( )
BEGIN
    declare float(24) unsigned not null  x;
    SELECT f95 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6959
CREATE PROCEDURE sp1( )
BEGIN
    declare float(53) unsigned not null  x;
    SELECT f96 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6971
CREATE PROCEDURE sp1( )
BEGIN
    declare float(24) zerofill not null  x;
    SELECT f97 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6983
CREATE PROCEDURE sp1( )
BEGIN
    declare float(53) zerofill not null  x;
    SELECT f98 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:6995
CREATE PROCEDURE sp1( )
BEGIN
    declare float(24) unsigned zerofill not null  x;
    SELECT f99 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7007
CREATE PROCEDURE sp1( )
BEGIN
    declare float(53) unsigned zerofill not null  x;
    SELECT f100 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7019
CREATE PROCEDURE sp1( )
BEGIN
    declare date not null  x;
    SELECT f101 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7031
CREATE PROCEDURE sp1( )
BEGIN
    declare time not null  x;
    SELECT f102 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7043
CREATE PROCEDURE sp1( )
BEGIN
    declare datetime not null  x;
    SELECT f103 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7055
CREATE PROCEDURE sp1( )
BEGIN
    declare timestamp not null  x;
    SELECT f104 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7067
CREATE PROCEDURE sp1( )
BEGIN
    declare year not null  x;
    SELECT f105 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7079
CREATE PROCEDURE sp1( )
BEGIN
    declare year(4) not null  x;
    SELECT f107 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7091
CREATE PROCEDURE sp1( )
BEGIN
    declare enum("1enum", "2enum") not null  x;
    SELECT f108 into x from tb2 limit 9998, 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7178
CREATE PROCEDURE sp1()
   BEGIN
      DECLARE x1 CHAR(100) DEFAULT 'outer';
      BEGIN
         DECLARE x1 CHAR(100) DEFAULT x1;
      END;
   END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7194
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z char default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7207
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z char ascii default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7220
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinytext default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7233
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z text default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7246
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumtext default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7259
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z longtext default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7272
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinyblob default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7285
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z blob default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7298
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumblob default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7311
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z longblob default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7324
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z binary default null;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7337
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinyint default -126;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7350
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinyint unsigned default 253;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7363
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinyint zerofill default -1;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7379
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z tinyint unsigned zerofill default 1;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7392
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z smallint default -32768;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7405
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z smallint unsigned default 65535;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7418
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z smallint zerofill default -1;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7434
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z smallint unsigned zerofill default 1;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7447
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumint default -8388608;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7460
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumint unsigned default 16777215;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7473
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumint zerofill default -1;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7489
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z mediumint unsigned zerofill default 1;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7502
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z int default -2147483648;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7515
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z int unsigned default 4294967295;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7528
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z int zerofill default -1;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7544
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z int unsigned zerofill default 1;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7557
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z bigint default -9223372036854775808;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7570
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z bigint unsigned default 18446744073709551615;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7583
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z bigint zerofill default -1;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7631
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z decimal unsigned default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7664
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z decimal unsigned zerofill default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7680
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z numeric default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7696
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z numeric unsigned default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7712
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z numeric zerofill default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7728
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z numeric unsigned zerofill default 1.175494351e-38;
    GET DIAGNOSTICS @n = NUMBER;
    GET DIAGNOSTICS CONDITION @n @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT;
    SELECT @err_no, @err_txt;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7744
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z real default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7758
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z real unsigned default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7772
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z real zerofill default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7786
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z real unsigned zerofill default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7800
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z float default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7814
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z float unsigned default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7828
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z float zerofill default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7842
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z float unsigned zerofill default 1.175494351e-38;
    SELECT x, y, z;
END//
delimiter ;//

--replace_result e-038 e-38
CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7856
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z date default '2005-02-02';
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7869
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z time default '12:20:12';
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7882
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z datetime default '2005-02-02 12:20:12';
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7895
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z timestamp default '20050202122012';
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7908
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z year default 2005;
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7934
CREATE PROCEDURE sp1( )
BEGIN
    declare x, y, z enum("1enum", "2enum") default "2enum";
    SELECT x, y, z;
END//
delimiter ;//

CALL sp1();

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:7999
CREATE PROCEDURE sp1( )
BEGIN
   declare @x char;
   SELECT f2 into x from t2 limit 1;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8011
CREATE PROCEDURE sp1()
BEGIN
    declare accessible char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8022
CREATE PROCEDURE sp1()
BEGIN
    declare add char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8033
CREATE PROCEDURE sp1()
BEGIN
    declare all char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8044
CREATE PROCEDURE sp1()
BEGIN
    declare alter char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8055
CREATE PROCEDURE sp1()
BEGIN
    declare analyze char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8066
CREATE PROCEDURE sp1()
BEGIN
    declare and char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8077
CREATE PROCEDURE sp1()
BEGIN
    declare as char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8088
CREATE PROCEDURE sp1()
BEGIN
    declare asc char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8099
CREATE PROCEDURE sp1()
BEGIN
    declare asensitive char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8110
CREATE PROCEDURE sp1()
BEGIN
    declare before char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8121
CREATE PROCEDURE sp1()
BEGIN
    declare between char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8132
CREATE PROCEDURE sp1()
BEGIN
    declare bigint char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8143
CREATE PROCEDURE sp1()
BEGIN
    declare binary char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8154
CREATE PROCEDURE sp1()
BEGIN
    declare blob char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8165
CREATE PROCEDURE sp1()
BEGIN
    declare both char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8176
CREATE PROCEDURE sp1()
BEGIN
    declare by char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8187
CREATE PROCEDURE sp1()
BEGIN
    declare call char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8198
CREATE PROCEDURE sp1()
BEGIN
    declare cascade char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8209
CREATE PROCEDURE sp1()
BEGIN
    declare case char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8220
CREATE PROCEDURE sp1()
BEGIN
    declare change char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8231
CREATE PROCEDURE sp1()
BEGIN
    declare char char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8242
CREATE PROCEDURE sp1()
BEGIN
    declare character char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8253
CREATE PROCEDURE sp1()
BEGIN
    declare check char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8264
CREATE PROCEDURE sp1()
BEGIN
    declare collate char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8275
CREATE PROCEDURE sp1()
BEGIN
    declare column char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8286
CREATE PROCEDURE sp1()
BEGIN
    declare condition char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8297
CREATE PROCEDURE sp1()
BEGIN
    declare constraint char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8308
CREATE PROCEDURE sp1()
BEGIN
    declare continue char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8319
CREATE PROCEDURE sp1()
BEGIN
    declare convert char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8330
CREATE PROCEDURE sp1()
BEGIN
    declare create char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8341
CREATE PROCEDURE sp1()
BEGIN
    declare cross char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8352
CREATE PROCEDURE sp1()
BEGIN
    declare current_date char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8363
CREATE PROCEDURE sp1()
BEGIN
    declare current_time char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8374
CREATE PROCEDURE sp1()
BEGIN
    declare current_timestamp char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8385
CREATE PROCEDURE sp1()
BEGIN
    declare current_user char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8396
CREATE PROCEDURE sp1()
BEGIN
    declare cursor char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8407
CREATE PROCEDURE sp1()
BEGIN
    declare database char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8418
CREATE PROCEDURE sp1()
BEGIN
    declare databases char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8429
CREATE PROCEDURE sp1()
BEGIN
    declare day_hour char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8440
CREATE PROCEDURE sp1()
BEGIN
    declare day_microsecond char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8451
CREATE PROCEDURE sp1()
BEGIN
    declare day_minute char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8462
CREATE PROCEDURE sp1()
BEGIN
    declare day_second char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8473
CREATE PROCEDURE sp1()
BEGIN
    declare dec char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8484
CREATE PROCEDURE sp1()
BEGIN
    declare decimal char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8495
CREATE PROCEDURE sp1()
BEGIN
    declare declare char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8506
CREATE PROCEDURE sp1()
BEGIN
    declare default char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8517
CREATE PROCEDURE sp1()
BEGIN
    declare delayed char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8528
CREATE PROCEDURE sp1()
BEGIN
    declare delete char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8539
CREATE PROCEDURE sp1()
BEGIN
    declare desc char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8550
CREATE PROCEDURE sp1()
BEGIN
    declare describe char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8561
CREATE PROCEDURE sp1()
BEGIN
    declare deterministic char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8572
CREATE PROCEDURE sp1()
BEGIN
    declare distinct char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8583
CREATE PROCEDURE sp1()
BEGIN
    declare distinctrow char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8594
CREATE PROCEDURE sp1()
BEGIN
    declare div char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8605
CREATE PROCEDURE sp1()
BEGIN
    declare double char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8616
CREATE PROCEDURE sp1()
BEGIN
    declare drop char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8627
CREATE PROCEDURE sp1()
BEGIN
    declare dual char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8638
CREATE PROCEDURE sp1()
BEGIN
    declare each char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8649
CREATE PROCEDURE sp1()
BEGIN
    declare else char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8660
CREATE PROCEDURE sp1()
BEGIN
    declare elseif char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8671
CREATE PROCEDURE sp1()
BEGIN
    declare enclosed char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8682
CREATE PROCEDURE sp1()
BEGIN
    declare escaped char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8693
CREATE PROCEDURE sp1()
BEGIN
    declare exists char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8704
CREATE PROCEDURE sp1()
BEGIN
    declare exit char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8715
CREATE PROCEDURE sp1()
BEGIN
    declare explain char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8726
CREATE PROCEDURE sp1()
BEGIN
    declare false char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8737
CREATE PROCEDURE sp1()
BEGIN
    declare fetch char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8748
CREATE PROCEDURE sp1()
BEGIN
    declare float char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8759
CREATE PROCEDURE sp1()
BEGIN
    declare float4 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8770
CREATE PROCEDURE sp1()
BEGIN
    declare float8 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8781
CREATE PROCEDURE sp1()
BEGIN
    declare for char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8792
CREATE PROCEDURE sp1()
BEGIN
    declare force char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8803
CREATE PROCEDURE sp1()
BEGIN
    declare foreign char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8814
CREATE PROCEDURE sp1()
BEGIN
    declare from char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8825
CREATE PROCEDURE sp1()
BEGIN
    declare fulltext char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8836
CREATE PROCEDURE sp1()
BEGIN
    declare grant char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8847
CREATE PROCEDURE sp1()
BEGIN
    declare group char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8858
CREATE PROCEDURE sp1()
BEGIN
    declare having char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8869
CREATE PROCEDURE sp1()
BEGIN
    declare high_priority char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8880
CREATE PROCEDURE sp1()
BEGIN
    declare hour_microsecond char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8891
CREATE PROCEDURE sp1()
BEGIN
    declare hour_minute char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8902
CREATE PROCEDURE sp1()
BEGIN
    declare hour_second char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8913
CREATE PROCEDURE sp1()
BEGIN
    declare if char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8924
CREATE PROCEDURE sp1()
BEGIN
    declare ignore char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8935
CREATE PROCEDURE sp1()
BEGIN
    declare in char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8946
CREATE PROCEDURE sp1()
BEGIN
    declare index char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8957
CREATE PROCEDURE sp1()
BEGIN
    declare infile char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8968
CREATE PROCEDURE sp1()
BEGIN
    declare inner char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8979
CREATE PROCEDURE sp1()
BEGIN
    declare inout char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:8990
CREATE PROCEDURE sp1()
BEGIN
    declare insensitive char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9001
CREATE PROCEDURE sp1()
BEGIN
    declare insert char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9012
CREATE PROCEDURE sp1()
BEGIN
    declare int char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9023
CREATE PROCEDURE sp1()
BEGIN
    declare int1 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9034
CREATE PROCEDURE sp1()
BEGIN
    declare int2 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9045
CREATE PROCEDURE sp1()
BEGIN
    declare int3 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9056
CREATE PROCEDURE sp1()
BEGIN
    declare int4 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9067
CREATE PROCEDURE sp1()
BEGIN
    declare int8 char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9078
CREATE PROCEDURE sp1()
BEGIN
    declare integer char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9089
CREATE PROCEDURE sp1()
BEGIN
    declare interval char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9100
CREATE PROCEDURE sp1()
BEGIN
    declare into char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9111
CREATE PROCEDURE sp1()
BEGIN
    declare is char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9122
CREATE PROCEDURE sp1()
BEGIN
    declare iterate char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9133
CREATE PROCEDURE sp1()
BEGIN
    declare join char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9144
CREATE PROCEDURE sp1()
BEGIN
    declare key char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9155
CREATE PROCEDURE sp1()
BEGIN
    declare keys char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9166
CREATE PROCEDURE sp1()
BEGIN
    declare kill char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9177
CREATE PROCEDURE sp1()
BEGIN
    declare leading char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9188
CREATE PROCEDURE sp1()
BEGIN
    declare leave char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9199
CREATE PROCEDURE sp1()
BEGIN
    declare left char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9210
CREATE PROCEDURE sp1()
BEGIN
    declare like char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9221
CREATE PROCEDURE sp1()
BEGIN
    declare limit char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9232
CREATE PROCEDURE sp1()
BEGIN
    declare linear char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9243
CREATE PROCEDURE sp1()
BEGIN
    declare lines char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9254
CREATE PROCEDURE sp1()
BEGIN
    declare load char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9265
CREATE PROCEDURE sp1()
BEGIN
    declare localtime char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9276
CREATE PROCEDURE sp1()
BEGIN
    declare localtimestamp char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9287
CREATE PROCEDURE sp1()
BEGIN
    declare lock char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9298
CREATE PROCEDURE sp1()
BEGIN
    declare long char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9309
CREATE PROCEDURE sp1()
BEGIN
    declare longblob char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9320
CREATE PROCEDURE sp1()
BEGIN
    declare longtext char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9331
CREATE PROCEDURE sp1()
BEGIN
    declare loop char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9342
CREATE PROCEDURE sp1()
BEGIN
    declare low_priority char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;


delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9354
CREATE PROCEDURE sp1()
BEGIN
    declare match char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9365
CREATE PROCEDURE sp1()
BEGIN
    declare mediumblob char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9376
CREATE PROCEDURE sp1()
BEGIN
    declare mediumint char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9387
CREATE PROCEDURE sp1()
BEGIN
    declare mediumtext char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9398
CREATE PROCEDURE sp1()
BEGIN
    declare middleint char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9409
CREATE PROCEDURE sp1()
BEGIN
    declare minute_microsecond char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9420
CREATE PROCEDURE sp1()
BEGIN
    declare minute_second char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9431
CREATE PROCEDURE sp1()
BEGIN
    declare mod char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9442
CREATE PROCEDURE sp1()
BEGIN
    declare modifies char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9453
CREATE PROCEDURE sp1()
BEGIN
    declare natural char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9464
CREATE PROCEDURE sp1()
BEGIN
    declare not char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9475
CREATE PROCEDURE sp1()
BEGIN
    declare no_write_to_binlog char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9486
CREATE PROCEDURE sp1()
BEGIN
    declare null char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9497
CREATE PROCEDURE sp1()
BEGIN
    declare numeric char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9508
CREATE PROCEDURE sp1()
BEGIN
    declare on char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9519
CREATE PROCEDURE sp1()
BEGIN
    declare optimize char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9530
CREATE PROCEDURE sp1()
BEGIN
    declare option char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9541
CREATE PROCEDURE sp1()
BEGIN
    declare optionally char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9552
CREATE PROCEDURE sp1()
BEGIN
    declare or char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9563
CREATE PROCEDURE sp1()
BEGIN
    declare order char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9574
CREATE PROCEDURE sp1()
BEGIN
    declare out char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9585
CREATE PROCEDURE sp1()
BEGIN
    declare outer char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9596
CREATE PROCEDURE sp1()
BEGIN
    declare outfile char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9607
CREATE PROCEDURE sp1()
BEGIN
    declare precision char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9618
CREATE PROCEDURE sp1()
BEGIN
    declare primary char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9629
CREATE PROCEDURE sp1()
BEGIN
    declare procedure char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9640
CREATE PROCEDURE sp1()
BEGIN
    declare purge char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9651
CREATE PROCEDURE sp1()
BEGIN
    declare range char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9662
CREATE PROCEDURE sp1()
BEGIN
    declare read char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9673
CREATE PROCEDURE sp1()
BEGIN
    declare reads char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9685
CREATE PROCEDURE sp1()
BEGIN
    declare read_only char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9696
CREATE PROCEDURE sp1()
BEGIN
    declare read_write char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9707
CREATE PROCEDURE sp1()
BEGIN
    declare real char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9718
CREATE PROCEDURE sp1()
BEGIN
    declare references char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9729
CREATE PROCEDURE sp1()
BEGIN
    declare regexp char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9740
CREATE PROCEDURE sp1()
BEGIN
    declare release char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9751
CREATE PROCEDURE sp1()
BEGIN
    declare rename char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9762
CREATE PROCEDURE sp1()
BEGIN
    declare repeat char;
END//
delimiter ;//

--disable_warnings ER_SP_DOES_NOT_EXIST ONCE
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9773
CREATE PROCEDURE sp1()
BEGIN
    declare replace char;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9782
CREATE PROCEDURE sp1()
BEGIN
   declare require char;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9791
CREATE PROCEDURE sp1()
BEGIN
    declare restrict char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9801
CREATE PROCEDURE sp1()
BEGIN
    declare return char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9811
CREATE PROCEDURE sp1()
BEGIN
    declare revoke char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9821
CREATE PROCEDURE sp1()
BEGIN
    declare right char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9831
CREATE PROCEDURE sp1()
BEGIN
    declare rlike char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9841
CREATE PROCEDURE sp1()
BEGIN
    declare schema char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9851
CREATE PROCEDURE sp1()
BEGIN
    declare schemas char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9861
CREATE PROCEDURE sp1()
BEGIN
    declare second_microsecond char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9871
CREATE PROCEDURE sp1()
BEGIN
    declare SELECT char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9881
CREATE PROCEDURE sp1()
BEGIN
    declare sensitive char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9891
CREATE PROCEDURE sp1()
BEGIN
    declare separator char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9901
CREATE PROCEDURE sp1()
BEGIN
    declare set char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9911
CREATE PROCEDURE sp1()
BEGIN
    declare show char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9921
CREATE PROCEDURE sp1()
BEGIN
    declare smallint char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9931
CREATE PROCEDURE sp1()
BEGIN
    declare spatial char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9941
CREATE PROCEDURE sp1()
BEGIN
    declare specific char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9951
CREATE PROCEDURE sp1()
BEGIN
    declare sql char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9961
CREATE PROCEDURE sp1()
BEGIN
    declare sqlexception char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9971
CREATE PROCEDURE sp1()
BEGIN
    declare sqlstate char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9981
CREATE PROCEDURE sp1()
BEGIN
    declare sqlwarning char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:9991
CREATE PROCEDURE sp1()
BEGIN
    declare sql_big_result char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10001
CREATE PROCEDURE sp1()
BEGIN
    declare sql_calc_found_rows char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10011
CREATE PROCEDURE sp1()
BEGIN
    declare sql_small_result char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10021
CREATE PROCEDURE sp1()
BEGIN
    declare ssl char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10031
CREATE PROCEDURE sp1()
BEGIN
    declare starting char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10041
CREATE PROCEDURE sp1()
BEGIN
    declare straight_join char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10051
CREATE PROCEDURE sp1()
BEGIN
    declare table char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10061
CREATE PROCEDURE sp1()
BEGIN
    declare terminated char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10071
CREATE PROCEDURE sp1()
BEGIN
    declare then char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10081
CREATE PROCEDURE sp1()
BEGIN
    declare tinyblob char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10091
CREATE PROCEDURE sp1()
BEGIN
    declare tinyint char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10101
CREATE PROCEDURE sp1()
BEGIN
    declare tinytext char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10111
CREATE PROCEDURE sp1()
BEGIN
    declare to char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10121
CREATE PROCEDURE sp1()
BEGIN
    declare trailing char;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10130
CREATE PROCEDURE sp1()
BEGIN
    declare trigger char;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10139
CREATE PROCEDURE sp1()
BEGIN
    declare true char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10149
CREATE PROCEDURE sp1()
BEGIN
    declare undo char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10159
CREATE PROCEDURE sp1()
BEGIN
    declare union char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10169
CREATE PROCEDURE sp1()
BEGIN
    declare unique char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10179
CREATE PROCEDURE sp1()
BEGIN
    declare unlock char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10189
CREATE PROCEDURE sp1()
BEGIN
    declare unsigned char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10199
CREATE PROCEDURE sp1()
BEGIN
    declare update char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10209
CREATE PROCEDURE sp1()
BEGIN
    declare usage char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10219
CREATE PROCEDURE sp1()
BEGIN
    declare use char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10229
CREATE PROCEDURE sp1()
BEGIN
    declare using char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10239
CREATE PROCEDURE sp1()
BEGIN
    declare utc_date char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10249
CREATE PROCEDURE sp1()
BEGIN
    declare utc_time char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10259
CREATE PROCEDURE sp1()
BEGIN
    declare utc_timestamp char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10269
CREATE PROCEDURE sp1()
BEGIN
    declare values char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10279
CREATE PROCEDURE sp1()
BEGIN
    declare varbinary char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10289
CREATE PROCEDURE sp1()
BEGIN
    declare varchar char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10299
CREATE PROCEDURE sp1()
BEGIN
    declare varcharacter char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10309
CREATE PROCEDURE sp1()
BEGIN
    declare varying char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10319
CREATE PROCEDURE sp1()
BEGIN
    declare when char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10329
CREATE PROCEDURE sp1()
BEGIN
    declare where char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10339
CREATE PROCEDURE sp1()
BEGIN
    declare while char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10349
CREATE PROCEDURE sp1()
BEGIN
    declare with char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10359
CREATE PROCEDURE sp1()
BEGIN
    declare write char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10369
CREATE PROCEDURE sp1()
BEGIN
    declare xor char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10379
CREATE PROCEDURE sp1()
BEGIN
    declare year_month char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10405
CREATE PROCEDURE sp1()
BEGIN
   declare cond1 condition for sqlstate 'HY000';

   declare cond2 condition for sqlstate '23000';

   declare cond3 condition for sqlstate 'HY001';

   declare cond4 condition for sqlstate '08004';

   declare cond5 condition for sqlstate '08S01';

   declare cond6 condition for sqlstate '42000';

   declare cond7 condition for sqlstate '28000';

   declare cond8 condition for sqlstate '3D000';

   declare cond9 condition for sqlstate '42S01';

   declare cond10 condition for sqlstate '42S02';

   declare cond11 condition for sqlstate '42S22';

   declare cond12 condition for sqlstate '21S01';

   declare cond13 condition for sqlstate '42S21';

   declare cond14 condition for sqlstate '42S12';

   declare cond15 condition for sqlstate '22004';

   declare cond16 condition for sqlstate '25000';

   declare cond17 condition for sqlstate '40001';

   declare cond18 condition for sqlstate '21000';

   declare cond19 condition for sqlstate '01000';

   declare cond20 condition for sqlstate '22003';

   declare cond21 condition for sqlstate '22007';

   declare cond22 condition for sqlstate '0A000';

   declare cond23 condition for sqlstate '70100';

   declare cond24 condition for sqlstate '2F005';

   declare cond25 condition for sqlstate '24000';

   declare cond26 condition for sqlstate '02000';

   declare continue handler for cond2 set @x2 = 1;

   declare continue handler for cond1 set @x2 = 1;

   declare continue handler for cond3 set @x2 = 1;

   declare continue handler for cond4 set @x2 = 1;

   declare continue handler for cond5 set @x2 = 1;

   declare continue handler for cond7 set @x2 = 1;

   declare continue handler for cond6 set @x2 = 1;

   declare continue handler for cond8 set @x2 = 1;

   declare continue handler for cond9 set @x2 = 1;

   declare continue handler for cond10 set @x2 = 1;

   declare continue handler for cond11 set @x2 = 1;

   declare continue handler for cond12 set @x2 = 1;

   declare continue handler for cond13 set @x2 = 1;

   declare continue handler for cond14 set @x2 = 1;

   declare continue handler for cond15 set @x2 = 1;

   declare continue handler for cond16 set @x2 = 1;

   declare continue handler for cond17 set @x2 = 1;

   declare continue handler for cond18 set @x2 = 1;

   declare continue handler for cond19 set @x2 = 1;

   declare continue handler for cond20 set @x2 = 1;

   declare continue handler for cond21 set @x2 = 1;

   declare continue handler for cond22 set @x2 = 1;

   declare continue handler for cond23 set @x2 = 1;

   declare continue handler for cond24 set @x2 = 1;

   declare continue handler for cond25 set @x2 = 1;

   declare continue handler for cond26 set @x2 = 1;


   set @x = 1;

   insert into t2 values (1);

   set @x = 2;

   insert into t2 values (1);

   set @x = 3;
END//
delimiter ;//

CALL sp1();


DROP PROCEDURE sp1;




DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10536
CREATE PROCEDURE sp1( )
BEGIN
    declare @x char;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10546
CREATE PROCEDURE sp1( )
BEGIN
    declare x char1;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10555
CREATE PROCEDURE sp1( )
BEGIN
    declare accessible condition for sqlstate '02000';
    declare exit handler for add set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10566
CREATE PROCEDURE sp1( )
BEGIN
    declare add condition for sqlstate '02000';
    declare exit handler for add set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10577
CREATE PROCEDURE sp1( )
BEGIN
    declare all condition for sqlstate '02000';
    declare exit handler for all set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10588
CREATE PROCEDURE sp1( )
BEGIN
    declare alter condition for sqlstate '02000';
    declare exit handler for alter set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10599
CREATE PROCEDURE sp1( )
BEGIN
    declare analyze condition for sqlstate '02000';
    declare exit handler for analyze set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10610
CREATE PROCEDURE sp1( )
BEGIN
    declare and condition for sqlstate '02000';
    declare exit handler for and set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10621
CREATE PROCEDURE sp1( )
BEGIN
    declare as condition for sqlstate '02000';
    declare exit handler for as set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10632
CREATE PROCEDURE sp1( )
BEGIN
    declare asc condition for sqlstate '02000';
    declare exit handler for asc set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10643
CREATE PROCEDURE sp1( )
BEGIN
    declare asensitive condition for sqlstate '02000';
    declare exit handler for asensitive set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10654
CREATE PROCEDURE sp1( )
BEGIN
    declare before condition for sqlstate '02000';
    declare exit handler for before set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10665
CREATE PROCEDURE sp1( )
BEGIN
    declare between condition for sqlstate '02000';
    declare exit handler for between set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10676
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint condition for sqlstate '02000';
    declare exit handler for bigint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10687
CREATE PROCEDURE sp1( )
BEGIN
    declare binary condition for sqlstate '02000';
    declare exit handler for binary set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10698
CREATE PROCEDURE sp1( )
BEGIN
    declare blob condition for sqlstate '02000';
    declare exit handler for blob set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10709
CREATE PROCEDURE sp1( )
BEGIN
    declare both condition for sqlstate '02000';
    declare exit handler for both set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10720
CREATE PROCEDURE sp1( )
BEGIN
    declare by condition for sqlstate '02000';
    declare exit handler for by set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10731
CREATE PROCEDURE sp1( )
BEGIN
    declare call condition for sqlstate '02000';
    declare exit handler for CALL set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10742
CREATE PROCEDURE sp1( )
BEGIN
    declare cascade condition for sqlstate '02000';
    declare exit handler for cascade set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10753
CREATE PROCEDURE sp1( )
BEGIN
    declare case condition for sqlstate '02000';
    declare exit handler for case set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10764
CREATE PROCEDURE sp1( )
BEGIN
    declare change condition for sqlstate '02000';
    declare exit handler for change set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10775
CREATE PROCEDURE sp1( )
BEGIN
    declare char condition for sqlstate '02000';
    declare exit handler for char set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10786
CREATE PROCEDURE sp1( )
BEGIN
    declare character condition for sqlstate '02000';
    declare exit handler for character set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10797
CREATE PROCEDURE sp1( )
BEGIN
    declare check condition for sqlstate '02000';
    declare exit handler for check set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10808
CREATE PROCEDURE sp1( )
BEGIN
    declare collate condition for sqlstate '02000';
    declare exit handler for collate set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10819
CREATE PROCEDURE sp1( )
BEGIN
    declare column condition for sqlstate '02000';
    declare exit handler for column set @var2 = 1;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10829
CREATE PROCEDURE sp1( )
BEGIN
    declare condition condition for sqlstate '02000';
    declare exit handler for condition set @var2 = 1;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10839
CREATE PROCEDURE sp1( )
BEGIN
    declare connection condition for sqlstate '02000';
    declare exit handler for connection set @var2 = 1;
END//
delimiter ;//
DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10849
CREATE PROCEDURE sp1( )
BEGIN
    declare constraint condition for sqlstate '02000';
    declare exit handler for constraint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10860
CREATE PROCEDURE sp1( )
BEGIN
    declare continue condition for sqlstate '02000';
    declare exit handler for continue set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10871
CREATE PROCEDURE sp1( )
BEGIN
    declare convert condition for sqlstate '02000';
    declare exit handler for convert set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10882
CREATE PROCEDURE sp1( )
BEGIN
    declare create condition for sqlstate '02000';
    declare exit handler for create set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10893
CREATE PROCEDURE sp1( )
BEGIN
    declare cross condition for sqlstate '02000';
    declare exit handler for cross set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10904
CREATE PROCEDURE sp1( )
BEGIN
    declare current_date condition for sqlstate '02000';
    declare exit handler for current_date set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10915
CREATE PROCEDURE sp1( )
BEGIN
    declare current_time condition for sqlstate '02000';
    declare exit handler for current_time set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10926
CREATE PROCEDURE sp1( )
BEGIN
    declare current_timestamp condition for sqlstate '02000';
    declare exit handler for current_timestamp set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10937
CREATE PROCEDURE sp1( )
BEGIN
    declare current_user condition for sqlstate '02000';
    declare exit handler for current_user set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10948
CREATE PROCEDURE sp1( )
BEGIN
    declare cursor condition for sqlstate '02000';
    declare exit handler for cursor set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10959
CREATE PROCEDURE sp1( )
BEGIN
    declare database condition for sqlstate '02000';
    declare exit handler for database set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10970
CREATE PROCEDURE sp1( )
BEGIN
    declare databases condition for sqlstate '02000';
    declare exit handler for databases set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10981
CREATE PROCEDURE sp1( )
BEGIN
    declare day_hour condition for sqlstate '02000';
    declare exit handler for day_hour set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:10992
CREATE PROCEDURE sp1( )
BEGIN
    declare day_microsecond condition for sqlstate '02000';
    declare exit handler for day_microsecond set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11003
CREATE PROCEDURE sp1( )
BEGIN
    declare day_minute condition for sqlstate '02000';
    declare exit handler for day_minute set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11014
CREATE PROCEDURE sp1( )
BEGIN
    declare day_second condition for sqlstate '02000';
    declare exit handler for day_second set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11025
CREATE PROCEDURE sp1( )
BEGIN
    declare dec condition for sqlstate '02000';
    declare exit handler for dec set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11036
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal condition for sqlstate '02000';
    declare exit handler for decimal set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11047
CREATE PROCEDURE sp1( )
BEGIN
    declare declare condition for sqlstate '02000';
    declare exit handler for declare set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11058
CREATE PROCEDURE sp1( )
BEGIN
    declare default condition for sqlstate '02000';
    declare exit handler for default set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11069
CREATE PROCEDURE sp1( )
BEGIN
    declare delayed condition for sqlstate '02000';
    declare exit handler for delayed set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11080
CREATE PROCEDURE sp1( )
BEGIN
    declare delete condition for sqlstate '02000';
    declare exit handler for delete set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11091
CREATE PROCEDURE sp1( )
BEGIN
    declare desc condition for sqlstate '02000';
    declare exit handler for desc set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11102
CREATE PROCEDURE sp1( )
BEGIN
    declare describe condition for sqlstate '02000';
    declare exit handler for describe set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11113
CREATE PROCEDURE sp1( )
BEGIN
    declare deterministic condition for sqlstate '02000';
    declare exit handler for deterministic set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11124
CREATE PROCEDURE sp1( )
BEGIN
    declare distinct condition for sqlstate '02000';
    declare exit handler for distinct set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11135
CREATE PROCEDURE sp1( )
BEGIN
    declare distinctrow condition for sqlstate '02000';
    declare exit handler for distinctrow set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11146
CREATE PROCEDURE sp1( )
BEGIN
    declare div condition for sqlstate '02000';
    declare exit handler for div set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11157
CREATE PROCEDURE sp1( )
BEGIN
    declare double condition for sqlstate '02000';
    declare exit handler for double set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11168
CREATE PROCEDURE sp1( )
BEGIN
    declare drop condition for sqlstate '02000';
    declare exit handler for drop set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11179
CREATE PROCEDURE sp1( )
BEGIN
    declare dual condition for sqlstate '02000';
    declare exit handler for dual set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11190
CREATE PROCEDURE sp1( )
BEGIN
    declare each condition for sqlstate '02000';
    declare exit handler for each set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11201
CREATE PROCEDURE sp1( )
BEGIN
    declare else condition for sqlstate '02000';
    declare exit handler for else set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11212
CREATE PROCEDURE sp1( )
BEGIN
    declare elseif condition for sqlstate '02000';
    declare exit handler for elseif set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11223
CREATE PROCEDURE sp1( )
BEGIN
    declare enclosed condition for sqlstate '02000';
    declare exit handler for enclosed set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11234
CREATE PROCEDURE sp1( )
BEGIN
    declare escaped condition for sqlstate '02000';
    declare exit handler for escaped set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11245
CREATE PROCEDURE sp1( )
BEGIN
    declare exists condition for sqlstate '02000';
    declare exit handler for exists set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11256
CREATE PROCEDURE sp1( )
BEGIN
    declare exit condition for sqlstate '02000';
    declare exit handler for exit set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11267
CREATE PROCEDURE sp1( )
BEGIN
    declare explain condition for sqlstate '02000';
    declare exit handler for explain set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11278
CREATE PROCEDURE sp1( )
BEGIN
    declare false condition for sqlstate '02000';
    declare exit handler for false set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11289
CREATE PROCEDURE sp1( )
BEGIN
    declare fetch condition for sqlstate '02000';
    declare exit handler for fetch set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11300
CREATE PROCEDURE sp1( )
BEGIN
    declare float condition for sqlstate '02000';
    declare exit handler for float set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11311
CREATE PROCEDURE sp1( )
BEGIN
    declare float4 condition for sqlstate '02000';
    declare exit handler for add set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11322
CREATE PROCEDURE sp1( )
BEGIN
    declare float8 condition for sqlstate '02000';
    declare exit handler for add set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11333
CREATE PROCEDURE sp1( )
BEGIN
    declare for condition for sqlstate '02000';
    declare exit handler for for set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11344
CREATE PROCEDURE sp1( )
BEGIN
    declare force condition for sqlstate '02000';
    declare exit handler for force set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11355
CREATE PROCEDURE sp1( )
BEGIN
    declare foreign condition for sqlstate '02000';
    declare exit handler for foreign set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11366
CREATE PROCEDURE sp1( )
BEGIN
    declare from condition for sqlstate '02000';
    declare exit handler for from set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11377
CREATE PROCEDURE sp1( )
BEGIN
    declare fulltext condition for sqlstate '02000';
    declare exit handler for fulltext set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11388
CREATE PROCEDURE sp1( )
BEGIN
    declare grant condition for sqlstate '02000';
    declare exit handler for grant set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11399
CREATE PROCEDURE sp1( )
BEGIN
    declare group condition for sqlstate '02000';
    declare exit handler for group set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11410
CREATE PROCEDURE sp1( )
BEGIN
    declare having condition for sqlstate '02000';
    declare exit handler for having set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11421
CREATE PROCEDURE sp1( )
BEGIN
    declare high_priority condition for sqlstate '02000';
    declare exit handler for high_priority set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11432
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_microsecond condition for sqlstate '02000';
    declare exit handler for hour_microsecond set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11443
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_minute condition for sqlstate '02000';
    declare exit handler for hour_minute set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11454
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_second condition for sqlstate '02000';
    declare exit handler for hour_second set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11465
CREATE PROCEDURE sp1( )
BEGIN
    declare if condition for sqlstate '02000';
    declare exit handler for if set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11476
CREATE PROCEDURE sp1( )
BEGIN
    declare ignore condition for sqlstate '02000';
    declare exit handler for ignore set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11487
CREATE PROCEDURE sp1( )
BEGIN
    declare in condition for sqlstate '02000';
    declare exit handler for in set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11498
CREATE PROCEDURE sp1( )
BEGIN
    declare index condition for sqlstate '02000';
    declare exit handler for index set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11509
CREATE PROCEDURE sp1( )
BEGIN
    declare infile condition for sqlstate '02000';
    declare exit handler for infile set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11520
CREATE PROCEDURE sp1( )
BEGIN
    declare inner condition for sqlstate '02000';
    declare exit handler for inner set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11531
CREATE PROCEDURE sp1( )
BEGIN
    declare inout condition for sqlstate '02000';
    declare exit handler for inout set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11542
CREATE PROCEDURE sp1( )
BEGIN
    declare insensitive condition for sqlstate '02000';
    declare exit handler for insensitive set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11553
CREATE PROCEDURE sp1( )
BEGIN
    declare insert condition for sqlstate '02000';
    declare exit handler for insert set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11564
CREATE PROCEDURE sp1( )
BEGIN
    declare int condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11575
CREATE PROCEDURE sp1( )
BEGIN
    declare int1 condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11586
CREATE PROCEDURE sp1( )
BEGIN
    declare int2 condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11597
CREATE PROCEDURE sp1( )
BEGIN
    declare int3 condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11608
CREATE PROCEDURE sp1( )
BEGIN
    declare int4 condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11619
CREATE PROCEDURE sp1( )
BEGIN
    declare int8 condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11630
CREATE PROCEDURE sp1( )
BEGIN
    declare integer condition for sqlstate '02000';
    declare exit handler for integer set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11641
CREATE PROCEDURE sp1( )
BEGIN
    declare interval condition for sqlstate '02000';
    declare exit handler for interval set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11652
CREATE PROCEDURE sp1( )
BEGIN
    declare into condition for sqlstate '02000';
    declare exit handler for into set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11663
CREATE PROCEDURE sp1( )
BEGIN
    declare is condition for sqlstate '02000';
    declare exit handler for is set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11674
CREATE PROCEDURE sp1( )
BEGIN
    declare iterate condition for sqlstate '02000';
    declare exit handler for iterate set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11685
CREATE PROCEDURE sp1( )
BEGIN
    declare join condition for sqlstate '02000';
    declare exit handler for join set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11696
CREATE PROCEDURE sp1( )
BEGIN
    declare key condition for sqlstate '02000';
    declare exit handler for key set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11707
CREATE PROCEDURE sp1( )
BEGIN
    declare keys condition for sqlstate '02000';
    declare exit handler for keys set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11718
CREATE PROCEDURE sp1( )
BEGIN
    declare kill condition for sqlstate '02000';
    declare exit handler for kill set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11729
CREATE PROCEDURE sp1( )
BEGIN
    declare leading condition for sqlstate '02000';
    declare exit handler for leading set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11740
CREATE PROCEDURE sp1( )
BEGIN
    declare leave condition for sqlstate '02000';
    declare exit handler for leave set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11751
CREATE PROCEDURE sp1( )
BEGIN
    declare left condition for sqlstate '02000';
    declare exit handler for left set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11762
CREATE PROCEDURE sp1( )
BEGIN
    declare like condition for sqlstate '02000';
    declare exit handler for like set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11773
CREATE PROCEDURE sp1( )
BEGIN
    declare limit condition for sqlstate '02000';
    declare exit handler for limit set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11784
CREATE PROCEDURE sp1( )
BEGIN
    declare linear condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11795
CREATE PROCEDURE sp1( )
BEGIN
    declare lines condition for sqlstate '02000';
    declare exit handler for lines set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11806
CREATE PROCEDURE sp1( )
BEGIN
    declare load condition for sqlstate '02000';
    declare exit handler for load set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11817
CREATE PROCEDURE sp1( )
BEGIN
    declare localtime condition for sqlstate '02000';
    declare exit handler for localtime set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11828
CREATE PROCEDURE sp1( )
BEGIN
    declare localtimestamp condition for sqlstate '02000';
    declare exit handler for localtimestamp set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11839
CREATE PROCEDURE sp1( )
BEGIN
    declare lock condition for sqlstate '02000';
    declare exit handler for lock set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11850
CREATE PROCEDURE sp1( )
BEGIN
    declare long condition for sqlstate '02000';
    declare exit handler for long set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11861
CREATE PROCEDURE sp1( )
BEGIN
    declare longblob condition for sqlstate '02000';
    declare exit handler for longblob set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11872
CREATE PROCEDURE sp1( )
BEGIN
    declare longtext condition for sqlstate '02000';
    declare exit handler for longtext set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11883
CREATE PROCEDURE sp1( )
BEGIN
    declare loop condition for sqlstate '02000';
    declare exit handler for loop set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11894
CREATE PROCEDURE sp1( )
BEGIN
    declare low_priority condition for sqlstate '02000';
    declare exit handler for low_priority set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11905
CREATE PROCEDURE sp1( )
BEGIN
    declare match condition for sqlstate '02000';
    declare exit handler for match set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11916
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumblob condition for sqlstate '02000';
    declare exit handler for mediumblob set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11927
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint condition for sqlstate '02000';
    declare exit handler for mediumint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11938
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumtext condition for sqlstate '02000';
    declare exit handler for mediumtext set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11949
CREATE PROCEDURE sp1( )
BEGIN
    declare middleint condition for sqlstate '02000';
    declare exit handler for middleint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11960
CREATE PROCEDURE sp1( )
BEGIN
    declare minute_microsecond condition for sqlstate '02000';
    declare exit handler for minute_microsecond set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11971
CREATE PROCEDURE sp1( )
BEGIN
    declare minute_second condition for sqlstate '02000';
    declare exit handler for minute_second set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11982
CREATE PROCEDURE sp1( )
BEGIN
    declare mod condition for sqlstate '02000';
    declare exit handler for mod set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:11993
CREATE PROCEDURE sp1( )
BEGIN
    declare modifies condition for sqlstate '02000';
    declare exit handler for modifies set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12004
CREATE PROCEDURE sp1( )
BEGIN
    declare natural condition for sqlstate '02000';
    declare exit handler for natural set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12015
CREATE PROCEDURE sp1( )
BEGIN
    declare not condition for sqlstate '02000';
    declare exit handler for not set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12026
CREATE PROCEDURE sp1( )
BEGIN
    declare no_write_to_binlog condition for sqlstate '02000';
    declare exit handler for no_write_to_binlog set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12037
CREATE PROCEDURE sp1( )
BEGIN
    declare null condition for sqlstate '02000';
    declare exit handler for null set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12048
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric condition for sqlstate '02000';
    declare exit handler for numeric set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12059
CREATE PROCEDURE sp1( )
BEGIN
    declare on condition for sqlstate '02000';
    declare exit handler for on set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12070
CREATE PROCEDURE sp1( )
BEGIN
    declare optimize condition for sqlstate '02000';
    declare exit handler for optimize set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12081
CREATE PROCEDURE sp1( )
BEGIN
    declare option condition for sqlstate '02000';
    declare exit handler for option set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12092
CREATE PROCEDURE sp1( )
BEGIN
    declare optionally condition for sqlstate '02000';
    declare exit handler for optionally set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12103
CREATE PROCEDURE sp1( )
BEGIN
    declare or condition for sqlstate '02000';
    declare exit handler for or set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12114
CREATE PROCEDURE sp1( )
BEGIN
    declare order condition for sqlstate '02000';
    declare exit handler for order set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12125
CREATE PROCEDURE sp1( )
BEGIN
    declare out condition for sqlstate '02000';
    declare exit handler for out set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12136
CREATE PROCEDURE sp1( )
BEGIN
    declare outer condition for sqlstate '02000';
    declare exit handler for outer set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12147
CREATE PROCEDURE sp1( )
BEGIN
    declare outfile condition for sqlstate '02000';
    declare exit handler for outfile set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12158
CREATE PROCEDURE sp1( )
BEGIN
    declare precision condition for sqlstate '02000';
    declare exit handler for precision set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12169
CREATE PROCEDURE sp1( )
BEGIN
    declare primary condition for sqlstate '02000';
    declare exit handler for primary set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12180
CREATE PROCEDURE sp1( )
BEGIN
    declare procedure condition for sqlstate '02000';
    declare exit handler for procedure set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12191
CREATE PROCEDURE sp1( )
BEGIN
    declare purge condition for sqlstate '02000';
    declare exit handler for purge set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12202
CREATE PROCEDURE sp1( )
BEGIN
    declare range condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12213
CREATE PROCEDURE sp1( )
BEGIN
    declare read condition for sqlstate '02000';
    declare exit handler for read set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12224
CREATE PROCEDURE sp1( )
BEGIN
    declare reads condition for sqlstate '02000';
    declare exit handler for reads set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12235
CREATE PROCEDURE sp1( )
BEGIN
    declare read_only condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12246
CREATE PROCEDURE sp1( )
BEGIN
    declare read_write condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12257
CREATE PROCEDURE sp1( )
BEGIN
    declare real condition for sqlstate '02000';
    declare exit handler for real set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12268
CREATE PROCEDURE sp1( )
BEGIN
    declare references condition for sqlstate '02000';
    declare exit handler for references set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12279
CREATE PROCEDURE sp1( )
BEGIN
    declare regexp condition for sqlstate '02000';
    declare exit handler for regexp set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12290
CREATE PROCEDURE sp1( )
BEGIN
    declare release condition for sqlstate '02000';
    declare exit handler for int set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12301
CREATE PROCEDURE sp1( )
BEGIN
    declare rename condition for sqlstate '02000';
    declare exit handler for rename set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12312
CREATE PROCEDURE sp1( )
BEGIN
    declare repeat condition for sqlstate '02000';
    declare exit handler for repeat set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12323
CREATE PROCEDURE sp1( )
BEGIN
    declare replace condition for sqlstate '02000';
    declare exit handler for replace set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12334
CREATE PROCEDURE sp1( )
BEGIN
    declare require condition for sqlstate '02000';
    declare exit handler for require set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12345
CREATE PROCEDURE sp1( )
BEGIN
    declare restrict condition for sqlstate '02000';
    declare exit handler for restrict set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12356
CREATE PROCEDURE sp1( )
BEGIN
    declare return condition for sqlstate '02000';
    declare exit handler for return set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12367
CREATE PROCEDURE sp1( )
BEGIN
    declare revoke condition for sqlstate '02000';
    declare exit handler for revoke set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12378
CREATE PROCEDURE sp1( )
BEGIN
    declare right condition for sqlstate '02000';
    declare exit handler for right set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12389
CREATE PROCEDURE sp1( )
BEGIN
    declare rlike condition for sqlstate '02000';
    declare exit handler for rlike set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12400
CREATE PROCEDURE sp1( )
BEGIN
    declare schema condition for sqlstate '02000';
    declare exit handler for schema set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12411
CREATE PROCEDURE sp1( )
BEGIN
    declare schemas condition for sqlstate '02000';
    declare exit handler for schemas set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12422
CREATE PROCEDURE sp1( )
BEGIN
    declare second_microsecond condition for sqlstate '02000';
    declare exit handler for second_microsecond set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12433
CREATE PROCEDURE sp1( )
BEGIN
    declare select condition for sqlstate '02000';
    declare exit handler for SELECT set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12444
CREATE PROCEDURE sp1( )
BEGIN
    declare sensitive condition for sqlstate '02000';
    declare exit handler for sensitive set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12455
CREATE PROCEDURE sp1( )
BEGIN
    declare separator condition for sqlstate '02000';
    declare exit handler for separator set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12466
CREATE PROCEDURE sp1( )
BEGIN
    declare set condition for sqlstate '02000';
    declare exit handler for set set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12477
CREATE PROCEDURE sp1( )
BEGIN
    declare show condition for sqlstate '02000';
    declare exit handler for show set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12488
CREATE PROCEDURE sp1( )
BEGIN
    declare smallint condition for sqlstate '02000';
    declare exit handler for smallint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12499
CREATE PROCEDURE sp1( )
BEGIN
    declare spatial condition for sqlstate '02000';
    declare exit handler for spatial set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12510
CREATE PROCEDURE sp1( )
BEGIN
    declare specific condition for sqlstate '02000';
    declare exit handler for specific set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12521
CREATE PROCEDURE sp1( )
BEGIN
    declare sql condition for sqlstate '02000';
    declare exit handler for sql set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12532
CREATE PROCEDURE sp1( )
BEGIN
    declare sqlexception condition for sqlstate '02000';
    declare exit handler for sqlexception set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12543
CREATE PROCEDURE sp1( )
BEGIN
    declare sqlstate condition for sqlstate '02000';
    declare exit handler for sqlstate set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12554
CREATE PROCEDURE sp1( )
BEGIN
    declare sqlwarning condition for sqlstate '02000';
    declare exit handler for sqlwarning set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12565
CREATE PROCEDURE sp1( )
BEGIN
    declare sql_big_result condition for sqlstate '02000';
    declare exit handler for sql_big_result set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12576
CREATE PROCEDURE sp1( )
BEGIN
    declare sql_calc_found_rows condition for sqlstate '02000';
    declare exit handler for sql_calc_found_rows set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12587
CREATE PROCEDURE sp1( )
BEGIN
    declare sql_small_result condition for sqlstate '02000';
    declare exit handler for sql_small_result set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12598
CREATE PROCEDURE sp1( )
BEGIN
    declare ssl condition for sqlstate '02000';
    declare exit handler for ssl set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12609
CREATE PROCEDURE sp1( )
BEGIN
    declare starting condition for sqlstate '02000';
    declare exit handler for starting set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12620
CREATE PROCEDURE sp1( )
BEGIN
    declare straight_join condition for sqlstate '02000';
    declare exit handler for straight_join set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12631
CREATE PROCEDURE sp1( )
BEGIN
    declare table condition for sqlstate '02000';
    declare exit handler for table set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12642
CREATE PROCEDURE sp1( )
BEGIN
    declare terminated condition for sqlstate '02000';
    declare exit handler for terminated set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12653
CREATE PROCEDURE sp1( )
BEGIN
    declare then condition for sqlstate '02000';
    declare exit handler for then set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12664
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyblob condition for sqlstate '02000';
    declare exit handler for tinyblob set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12675
CREATE PROCEDURE sp1( )
BEGIN
    declare tinyint condition for sqlstate '02000';
    declare exit handler for tinyint set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12686
CREATE PROCEDURE sp1( )
BEGIN
    declare tinytext condition for sqlstate '02000';
    declare exit handler for tinytext set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12697
CREATE PROCEDURE sp1( )
BEGIN
    declare to condition for sqlstate '02000';
    declare exit handler for to set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12708
CREATE PROCEDURE sp1( )
BEGIN
    declare trailing condition for sqlstate '02000';
    declare exit handler for trailing set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12719
CREATE PROCEDURE sp1( )
BEGIN
    declare trigger condition for sqlstate '02000';
    declare exit handler for trigger set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12730
CREATE PROCEDURE sp1( )
BEGIN
    declare true condition for sqlstate '02000';
    declare exit handler for true set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12741
CREATE PROCEDURE sp1( )
BEGIN
    declare undo condition for sqlstate '02000';
    declare exit handler for undo set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12752
CREATE PROCEDURE sp1( )
BEGIN
    declare union condition for sqlstate '02000';
    declare exit handler for union set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12763
CREATE PROCEDURE sp1( )
BEGIN
    declare unique condition for sqlstate '02000';
    declare exit handler for unique set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12774
CREATE PROCEDURE sp1( )
BEGIN
    declare unlock condition for sqlstate '02000';
    declare exit handler for unlock set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12785
CREATE PROCEDURE sp1( )
BEGIN
    declare unsigned condition for sqlstate '02000';
    declare exit handler for unsigned set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12796
CREATE PROCEDURE sp1( )
BEGIN
    declare update condition for sqlstate '02000';
    declare exit handler for update set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12807
CREATE PROCEDURE sp1( )
BEGIN
    declare usage condition for sqlstate '02000';
    declare exit handler for usage set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12818
CREATE PROCEDURE sp1( )
BEGIN
    declare use condition for sqlstate '02000';
    declare exit handler for USE set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12829
CREATE PROCEDURE sp1( )
BEGIN
    declare using condition for sqlstate '02000';
    declare exit handler for using set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12840
CREATE PROCEDURE sp1( )
BEGIN
    declare utc_date condition for sqlstate '02000';
    declare exit handler for utc_date set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12851
CREATE PROCEDURE sp1( )
BEGIN
    declare utc_time condition for sqlstate '02000';
    declare exit handler for utc_time set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12862
CREATE PROCEDURE sp1( )
BEGIN
    declare utc_timestamp condition for sqlstate '02000';
    declare exit handler for utc_timestamp set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12873
CREATE PROCEDURE sp1( )
BEGIN
    declare values condition for sqlstate '02000';
    declare exit handler for values set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12884
CREATE PROCEDURE sp1( )
BEGIN
    declare varbinary condition for sqlstate '02000';
    declare exit handler for varbinary set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12895
CREATE PROCEDURE sp1( )
BEGIN
    declare varchar condition for sqlstate '02000';
    declare exit handler for varchar set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12906
CREATE PROCEDURE sp1( )
BEGIN
    declare varcharacter condition for sqlstate '02000';
    declare exit handler for varcharacter set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12917
CREATE PROCEDURE sp1( )
BEGIN
    declare varying condition for sqlstate '02000';
    declare exit handler for varying set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12928
CREATE PROCEDURE sp1( )
BEGIN
    declare when condition for sqlstate '02000';
    declare exit handler for when set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12939
CREATE PROCEDURE sp1( )
BEGIN
    declare where condition for sqlstate '02000';
    declare exit handler for where set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12950
CREATE PROCEDURE sp1( )
BEGIN
    declare while condition for sqlstate '02000';
    declare exit handler for while set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12961
CREATE PROCEDURE sp1( )
BEGIN
    declare with condition for sqlstate '02000';
    declare exit handler for with set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12972
CREATE PROCEDURE sp1( )
BEGIN
    declare write condition for sqlstate '02000';
    declare exit handler for write set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12983
CREATE PROCEDURE sp1( )
BEGIN
    declare xor condition for sqlstate '02000';
    declare exit handler for xor set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:12994
CREATE PROCEDURE sp1( )
BEGIN
    declare year_month condition for sqlstate '02000';
    declare exit handler for year_month set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13022
CREATE PROCEDURE sp1()
BEGIN
    declare continue handler for sqlstate '23000' set @x2 = 1;

    set @x = 1;

    insert into t2(f1) values (1);

    set @x = 2;

    insert into t2(f1) values (1);

    set @x = 3;
END//
delimiter ;//

CALL sp1();



DROP PROCEDURE sp1;







DROP PROCEDURE IF EXISTS handler1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13054
CREATE PROCEDURE handler1()
BEGIN
    declare undo handler for sqlstate '23000' set @x2 = 1;

    set @x = 1;

    insert into t values (1);

    set @x = 2;

    insert into t values (1);

    set @x = 3;
END//
delimiter ;//





DROP PROCEDURE IF EXISTS handler1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13078
CREATE PROCEDURE handler1()
BEGIN
    declare continueinv handler for sqlstate '2300' set @x2 = 1;

    set @x = 1;

    insert into t values (1);

    set @x = 2;

    insert into t values (1);

    set @x = 3;
END//
delimiter ;//





DROP PROCEDURE IF EXISTS handler1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13102
CREATE PROCEDURE handler1()
BEGIN
    declare undoinv handler for sqlstate '2300' set @x2 = 1;

    set @x = 1;

    insert into t values (1);

    set @x = 2;

    insert into t values (1);

    set @x = 3;
END//
delimiter ;//





DROP PROCEDURE IF EXISTS handler1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13126
CREATE PROCEDURE handler1 ()
BEGIN
    declare exitinv handler for sqlstate '2300' set @x2 = 1;

    set @x = 1;

    insert into t values (1);

    set @x = 2;

    insert into t values (1);

    set @x = 3;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13146
CREATE PROCEDURE sp1( )
BEGIN
    declare accessible handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13156
CREATE PROCEDURE sp1( )
BEGIN
    declare add handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13166
CREATE PROCEDURE sp1( )
BEGIN
    declare all handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13176
CREATE PROCEDURE sp1( )
BEGIN
    declare alter handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13186
CREATE PROCEDURE sp1( )
BEGIN
    declare analyze handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13196
CREATE PROCEDURE sp1( )
BEGIN
    declare and handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13206
CREATE PROCEDURE sp1( )
BEGIN
    declare as handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13216
CREATE PROCEDURE sp1( )
BEGIN
    declare asc handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13226
CREATE PROCEDURE sp1( )
BEGIN
    declare asensitive handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13236
CREATE PROCEDURE sp1( )
BEGIN
    declare before handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13246
CREATE PROCEDURE sp1( )
BEGIN
    declare between handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13256
CREATE PROCEDURE sp1( )
BEGIN
    declare bigint handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13266
CREATE PROCEDURE sp1( )
BEGIN
    declare binary handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13276
CREATE PROCEDURE sp1( )
BEGIN
    declare blob handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13286
CREATE PROCEDURE sp1( )
BEGIN
    declare both handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13296
CREATE PROCEDURE sp1( )
BEGIN
    declare by handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13306
CREATE PROCEDURE sp1( )
BEGIN
    declare call handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13316
CREATE PROCEDURE sp1( )
BEGIN
    declare cascade handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13326
CREATE PROCEDURE sp1( )
BEGIN
    declare case handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13336
CREATE PROCEDURE sp1( )
BEGIN
    declare change handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13346
CREATE PROCEDURE sp1( )
BEGIN
    declare char handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13356
CREATE PROCEDURE sp1( )
BEGIN
    declare character handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13366
CREATE PROCEDURE sp1( )
BEGIN
    declare check handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13376
CREATE PROCEDURE sp1( )
BEGIN
    declare collate handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13386
CREATE PROCEDURE sp1( )
BEGIN
    declare column handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13396
CREATE PROCEDURE sp1( )
BEGIN
    declare condition handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13406
CREATE PROCEDURE sp1( )
BEGIN
    declare constraint handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

--error ER_PARSE_ERROR
delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13416
CREATE PROCEDURE sp1( )
 BEGIN
   declare continue handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13426
CREATE PROCEDURE sp1( )
BEGIN
    declare convert handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13436
CREATE PROCEDURE sp1( )
BEGIN
    declare create handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13446
CREATE PROCEDURE sp1( )
BEGIN
    declare cross handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13456
CREATE PROCEDURE sp1( )
BEGIN
    declare current_date handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13466
CREATE PROCEDURE sp1( )
BEGIN
    declare current_time handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13476
CREATE PROCEDURE sp1( )
BEGIN
    declare current_timestamp handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13486
CREATE PROCEDURE sp1( )
BEGIN
    declare current_user handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13496
CREATE PROCEDURE sp1( )
BEGIN
    declare cursor handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13506
CREATE PROCEDURE sp1( )
BEGIN
    declare database handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13516
CREATE PROCEDURE sp1( )
BEGIN
    declare databases handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13526
CREATE PROCEDURE sp1( )
BEGIN
    declare day_hour handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13536
CREATE PROCEDURE sp1( )
BEGIN
    declare day_microsecond handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13546
CREATE PROCEDURE sp1( )
BEGIN
    declare day_minute handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13556
CREATE PROCEDURE sp1( )
BEGIN
    declare day_second handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13566
CREATE PROCEDURE sp1( )
BEGIN
    declare dec handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13576
CREATE PROCEDURE sp1( )
BEGIN
    declare decimal handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13586
CREATE PROCEDURE sp1( )
BEGIN
    declare declare handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13596
CREATE PROCEDURE sp1( )
BEGIN
    declare default handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13606
CREATE PROCEDURE sp1( )
BEGIN
    declare delayed handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13616
CREATE PROCEDURE sp1( )
BEGIN
    declare delete handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13626
CREATE PROCEDURE sp1( )
BEGIN
    declare desc handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13636
CREATE PROCEDURE sp1( )
BEGIN
    declare describe handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13646
CREATE PROCEDURE sp1( )
BEGIN
    declare deterministic handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13656
CREATE PROCEDURE sp1( )
BEGIN
    declare distinct handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13666
CREATE PROCEDURE sp1( )
BEGIN
    declare distinctrow handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13676
CREATE PROCEDURE sp1( )
BEGIN
    declare div handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13686
CREATE PROCEDURE sp1( )
BEGIN
    declare double handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13696
CREATE PROCEDURE sp1( )
BEGIN
    declare drop handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13706
CREATE PROCEDURE sp1( )
BEGIN
    declare dual handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13716
CREATE PROCEDURE sp1( )
BEGIN
    declare each handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13726
CREATE PROCEDURE sp1( )
BEGIN
    declare else handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13736
CREATE PROCEDURE sp1( )
BEGIN
    declare elseif handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13746
CREATE PROCEDURE sp1( )
BEGIN
    declare enclosed handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13756
CREATE PROCEDURE sp1( )
BEGIN
    declare escaped handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13766
CREATE PROCEDURE sp1( )
BEGIN
    declare exists handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

--error ER_PARSE_ERROR
delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13776
CREATE PROCEDURE sp1( )
 BEGIN
   declare exit handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13786
CREATE PROCEDURE sp1( )
BEGIN
    declare explain handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13796
CREATE PROCEDURE sp1( )
BEGIN
    declare false handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13806
CREATE PROCEDURE sp1( )
BEGIN
    declare fetch handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13816
CREATE PROCEDURE sp1( )
BEGIN
    declare float handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13826
CREATE PROCEDURE sp1( )
BEGIN
    declare float4 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13836
CREATE PROCEDURE sp1( )
BEGIN
    declare float8 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13846
CREATE PROCEDURE sp1( )
BEGIN
    declare for handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13856
CREATE PROCEDURE sp1( )
BEGIN
    declare force handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13866
CREATE PROCEDURE sp1( )
BEGIN
    declare foreign handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13876
CREATE PROCEDURE sp1( )
BEGIN
    declare from handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13886
CREATE PROCEDURE sp1( )
BEGIN
    declare fulltext handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13896
CREATE PROCEDURE sp1( )
BEGIN
    declare grant handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13906
CREATE PROCEDURE sp1( )
BEGIN
    declare group handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13916
CREATE PROCEDURE sp1( )
BEGIN
    declare having handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13926
CREATE PROCEDURE sp1( )
BEGIN
    declare high_priority handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13936
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_microsecond handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13946
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_minute handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13956
CREATE PROCEDURE sp1( )
BEGIN
    declare hour_second handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13966
CREATE PROCEDURE sp1( )
BEGIN
    declare if handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13976
CREATE PROCEDURE sp1( )
BEGIN
    declare ignore handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13986
CREATE PROCEDURE sp1( )
BEGIN
    declare in handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:13996
CREATE PROCEDURE sp1( )
BEGIN
    declare index handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14006
CREATE PROCEDURE sp1( )
BEGIN
    declare infile handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14016
CREATE PROCEDURE sp1( )
BEGIN
    declare inner handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14026
CREATE PROCEDURE sp1( )
BEGIN
    declare inout handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14036
CREATE PROCEDURE sp1( )
BEGIN
    declare insensitive handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14046
CREATE PROCEDURE sp1( )
BEGIN
    declare insert handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14056
CREATE PROCEDURE sp1( )
BEGIN
    declare int handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14066
CREATE PROCEDURE sp1( )
BEGIN
    declare int1 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14076
CREATE PROCEDURE sp1( )
BEGIN
    declare int2 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14086
CREATE PROCEDURE sp1( )
BEGIN
    declare int3 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14096
CREATE PROCEDURE sp1( )
BEGIN
    declare int4 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14106
CREATE PROCEDURE sp1( )
BEGIN
    declare int8 handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14116
CREATE PROCEDURE sp1( )
BEGIN
    declare integer handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14126
CREATE PROCEDURE sp1( )
BEGIN
    declare interval handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14136
CREATE PROCEDURE sp1( )
BEGIN
    declare into handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14146
CREATE PROCEDURE sp1( )
BEGIN
    declare is handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14156
CREATE PROCEDURE sp1( )
BEGIN
    declare iterate handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14166
CREATE PROCEDURE sp1( )
BEGIN
    declare join handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14176
CREATE PROCEDURE sp1( )
BEGIN
    declare key handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14186
CREATE PROCEDURE sp1( )
BEGIN
    declare keys handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14196
CREATE PROCEDURE sp1( )
BEGIN
    declare kill handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14206
CREATE PROCEDURE sp1( )
BEGIN
    declare leading handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14216
CREATE PROCEDURE sp1( )
BEGIN
    declare leave handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14226
CREATE PROCEDURE sp1( )
BEGIN
    declare left handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14236
CREATE PROCEDURE sp1( )
BEGIN
    declare like handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14246
CREATE PROCEDURE sp1( )
BEGIN
    declare limit handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14256
CREATE PROCEDURE sp1( )
BEGIN
    declare linear handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14266
CREATE PROCEDURE sp1( )
BEGIN
    declare lines handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14276
CREATE PROCEDURE sp1( )
BEGIN
    declare load handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14286
CREATE PROCEDURE sp1( )
BEGIN
    declare localtime handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14296
CREATE PROCEDURE sp1( )
BEGIN
    declare localtimestamp handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14306
CREATE PROCEDURE sp1( )
BEGIN
    declare lock handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14316
CREATE PROCEDURE sp1( )
BEGIN
    declare long handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14326
CREATE PROCEDURE sp1( )
BEGIN
    declare longblob handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14336
CREATE PROCEDURE sp1( )
BEGIN
    declare longtext handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14346
CREATE PROCEDURE sp1( )
BEGIN
    declare loop handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14356
CREATE PROCEDURE sp1( )
BEGIN
    declare low_priority handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14366
CREATE PROCEDURE sp1( )
BEGIN
    declare match handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14376
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumblob handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14386
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumint handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14396
CREATE PROCEDURE sp1( )
BEGIN
    declare mediumtext handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14406
CREATE PROCEDURE sp1( )
BEGIN
    declare middleint handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14416
CREATE PROCEDURE sp1( )
BEGIN
    declare minute_microsecond handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14426
CREATE PROCEDURE sp1( )
BEGIN
    declare minute_second handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14436
CREATE PROCEDURE sp1( )
BEGIN
    declare mod handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14446
CREATE PROCEDURE sp1( )
BEGIN
    declare modifies handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14456
CREATE PROCEDURE sp1( )
BEGIN
    declare natural handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14466
CREATE PROCEDURE sp1( )
BEGIN
    declare not handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14476
CREATE PROCEDURE sp1( )
BEGIN
    declare no_write_to_binlog handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14486
CREATE PROCEDURE sp1( )
BEGIN
    declare null handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14496
CREATE PROCEDURE sp1( )
BEGIN
    declare numeric handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14506
CREATE PROCEDURE sp1( )
BEGIN
    declare on handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14516
CREATE PROCEDURE sp1( )
BEGIN
    declare optimize handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14526
CREATE PROCEDURE sp1( )
BEGIN
    declare option handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14536
CREATE PROCEDURE sp1( )
BEGIN
    declare optionally handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14546
CREATE PROCEDURE sp1( )
BEGIN
    declare or handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14556
CREATE PROCEDURE sp1( )
BEGIN
    declare order handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14566
CREATE PROCEDURE sp1( )
BEGIN
    declare out handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14576
CREATE PROCEDURE sp1( )
BEGIN
    declare outer handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14586
CREATE PROCEDURE sp1( )
BEGIN
    declare outfile handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14596
CREATE PROCEDURE sp1( )
BEGIN
    declare precision handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14606
CREATE PROCEDURE sp1( )
BEGIN
    declare primary handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14616
CREATE PROCEDURE sp1( )
BEGIN
    declare privileges handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14626
CREATE PROCEDURE sp1( )
BEGIN
    declare procedure handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14636
CREATE PROCEDURE sp1( )
BEGIN
    declare purge handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14646
CREATE PROCEDURE sp1( )
BEGIN
    declare range handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14656
CREATE PROCEDURE sp1( )
BEGIN
    declare read handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14666
CREATE PROCEDURE sp1( )
BEGIN
    declare reads handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14676
CREATE PROCEDURE sp1( )
BEGIN
    declare read_only handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14686
CREATE PROCEDURE sp1( )
BEGIN
    declare read_write handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14696
CREATE PROCEDURE sp1( )
BEGIN
    declare real handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14706
CREATE PROCEDURE sp1( )
BEGIN
    declare references handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14716
CREATE PROCEDURE sp1( )
BEGIN
    declare regexp handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14726
CREATE PROCEDURE sp1( )
BEGIN
    declare release handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
--#
-- source: suite/funcs_1/t/storedproc.test:14736
CREATE PROCEDURE sp1( )
BEGIN
    declare rename handler for sqlstate '02000' set @var2 = 1;
END//
delimiter ;//

DROP PROCEDURE IF EXISTS sp1;

delimiter;
