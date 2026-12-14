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
-- source: suite/group_replication/t/gr_clone_integration_clone_not_installed.test:99
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862 Error message: Clone Donor Error: 1524 : Plugin 'clone' is not loaded");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_not_installed.test:100
call mtr.add_suppression("Internal query: CLONE INSTANCE FROM \'root\'@\'127.0.0.1\':[0-9]+ IDENTIFIED BY \'\\*\\*\\*\\*\\*\' REQUIRE SSL; result in error. Error number:*");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_on_server_start.test:87
CHANGE REPLICATION SOURCE TO SOURCE_USER="root" FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_on_server_start.test:172
call mtr.add_suppression("The 'replica IO' thread of channel 'ch3_2' will error out as the server will attempt to clone another server");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_on_server_start.test:173
call mtr.add_suppression("The 'replica applier' thread of channel 'ch3_2' will error out as the server will attempt to clone another server");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_on_server_start.test:176
call mtr.add_suppression("Replica I/O for channel 'ch3_2': Fatal error: Failed to run 'thread_start' hook, Error_code: MY-013117");
--#
-- source: suite/group_replication/t/gr_clone_integration_clone_on_server_start.test:177
call mtr.add_suppression("Replica SQL for channel 'ch3_2': Fatal error: Failed to run 'applier_start' hook, Error_code: MY-013117");
--#
-- source: suite/group_replication/t/gr_clone_integration_concurrent_shutdown.test:127
call mtr.add_suppression("Plugin group_replication reported: 'Error, maximum number of retries exceeded when waiting for the internal server session state to be operating'");
--#
-- source: suite/group_replication/t/gr_clone_integration_concurrent_shutdown.test:129
call mtr.add_suppression("Info table is not ready to be used. *");
--#
-- source: suite/group_replication/t/gr_clone_integration_concurrent_shutdown.test:130
call mtr.add_suppression("Error while starting the group replication applier thread");
--#
-- source: suite/group_replication/t/gr_clone_integration_ddl_error.test:191
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862 Error message: Clone Donor Error: 3633 : Concurrent DDL is performed during clone operation. Please try again.");
--#
-- source: suite/group_replication/t/gr_clone_integration_ddl_error.test:192
call mtr.add_suppression("Due to a critical cloning error or lack of donors, distributed recovery cannot be executed. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_clone_integration_different_recovery_user.test:135
call mtr.add_suppression("There was an error when connecting to the donor server. Please check that group_replication_recovery channel credentials and all MEMBER_HOST column values of performance_schema.replication_group_members table are correct and DNS resolvable.");
--#
-- source: suite/group_replication/t/gr_clone_integration_exit_state_action_on_clone_error.test:133
call mtr.add_suppression("This member will start distributed recovery using clone. It is due to no ONLINE member has the missing data for recovering in its binary logs.");
--#
-- source: suite/group_replication/t/gr_clone_integration_exit_state_action_on_clone_error.test:138
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error while Group Replication was provisoning with Clone.");
--#
-- source: suite/group_replication/t/gr_clone_integration_kill_donor_during_clone.test:199
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862 Error message: Clone Donor Error: Connect failed: 2003 : Can't connect to MySQL server on.*");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_managed_restart.test:135
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3707 Error message: Restart server failed \\(mysqld is not managed by supervisor process\\).");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_managed_restart.test:136
call mtr.add_suppression("Failed to establish an internal server connection to execute plugin operations. Server error: 3169. Server error message: Session was killed");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_managed_restart.test:137
call mtr.add_suppression("Error running internal SQL query: SET GLOBAL super_read_only= 1;. Internal failure.");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_managed_restart.test:138
call mtr.add_suppression("The plugin encountered a critical error and will abort: Cannot re-enable the super read only after clone failure.");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_managed_restart.test:143
call mtr.add_suppression("Clone shutting down server as RESTART failed. Please start server to complete clone operation.");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_privileges.test:137
call mtr.add_suppression("Internal query: CLONE INSTANCE FROM \'recovery_user\'@\'127.0.0.1\':[0-9]+ IDENTIFIED BY \'\\*\\*\\*\\*\\*\' REQUIRE SSL; result in error. Error number:*");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_privileges.test:138
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862 Error message: Clone Donor Error: 1227 : Access denied; you need \\(at least one of\\) the BACKUP_ADMIN privilege\\(s\\) for this operation.");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_privileges.test:139
call mtr.add_suppression("Due to some issue on the previous step distributed recovery is now executing: Incremental Recovery");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_recovery_credentials.test:103
call mtr.add_suppression("There was an issue when configuring the remote cloning process: Could not extract the access credentials for the clone process");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_recovery_credentials.test:105
call mtr.add_suppression(".*Invalid .* username when attempting to connect to the source server.*");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_recovery_credentials.test:106
call mtr.add_suppression("There was an error when connecting to the donor. Please check that group_replication_recovery channel*");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_recovery_credentials.test:107
call mtr.add_suppression("For details please check performance_schema.replication_connection_status table and error log messages of*");
--#
-- source: suite/group_replication/t/gr_clone_integration_no_recovery_credentials.test:111
call mtr.add_suppression("There was an error when connecting to the donor server. Please check that group_replication_recovery channel credentials*");
--#
-- source: suite/group_replication/t/gr_clone_integration_purged_donor_invalid_version.test:84
SET DEBUG_SYNC = "now WAIT_FOR signal.run_clone_query_waiting";
--#
-- source: suite/group_replication/t/gr_clone_integration_purged_donor_invalid_version.test:85
SET DEBUG_SYNC = "now SIGNAL signal.run_clone_query_continue";
--#
-- source: suite/group_replication/t/gr_clone_integration_recovery_priv_user_preservation.test:47
GRANT SESSION_VARIABLES_ADMIN, REPLICATION_APPLIER ON *.* TO 'u1'@'localhost';
--#
-- source: suite/group_replication/t/gr_clone_integration_recovery_priv_user_preservation.test:48
GRANT CREATE,INSERT ON *.* TO 'u1'@'localhost';
--#
-- source: suite/group_replication/t/gr_clone_integration_recovery_priv_user_preservation.test:162
CHANGE REPLICATION SOURCE TO PRIVILEGE_CHECKS_USER = NULL FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_clone_integration_start_gr_during_user_clone.test:87
SET DEBUG_SYNC = 'clone_file_copy SIGNAL clone_paused WAIT_FOR resume_clone';
--#
-- source: suite/group_replication/t/gr_clone_integration_start_gr_during_user_clone.test:96
SET DEBUG_SYNC = 'now WAIT_FOR clone_paused';
--#
-- source: suite/group_replication/t/gr_clone_integration_stop_donor_during_clone.test:192
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 1317 Error message: Query execution was interrupted");
--#
-- source: suite/group_replication/t/gr_clone_integration_stop_primary_member.test:119
SET DEBUG_SYNC = 'now WAIT_FOR signal.gr_clone_thd_paused';
--#
-- source: suite/group_replication/t/gr_clone_integration_stop_primary_member.test:163
SET DEBUG_SYNC = 'now SIGNAL signal.gr_clone_thd_continue';
--#
-- source: suite/group_replication/t/gr_clone_integration_stop_primary_member.test:214
call mtr.add_suppression("Plugin group_replication reported: 'Internal query:  CLONE INSTANCE FROM \"root\"@127.0.0.1:[0-9]+ IDENTIFIED BY \"\\*\\*\\*\\*\\*\" REQUIRE SSL; result in error. Error number: 1317'");
--#
-- source: suite/group_replication/t/gr_clone_threshold_basic.test:14
SET @group_replication_clone_threshold_save= @@GLOBAL.group_replication_clone_threshold;
--#
-- source: suite/group_replication/t/gr_collations_key_conflict.test:21
CREATE TABLE t1 (
  u_str VARCHAR(32) NOT NULL,
  value VARCHAR(32) NOT NULL,
  PRIMARY KEY (u_str)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:44
INSERT INTO t1 VALUES (05, 2);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:47
INSERT INTO t1 VALUES (10, 5);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:50
INSERT INTO t1 VALUES (03, 1);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:53
INSERT INTO t1 VALUES (100, 50);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:59
INSERT INTO t2 VALUES (1, 'ab');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:62
INSERT INTO t2 VALUES (2, 'ab');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:65
INSERT INTO t2 VALUES (1, 'cc');
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:74
INSERT INTO t1 VALUES (11, 5);
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:76
DELETE FROM t1 WHERE c1= 5;
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:78
DELETE FROM t2 WHERE c2= 'ab';
--#
-- source: suite/group_replication/t/gr_columns_partition_tables.test:81
INSERT INTO t2 VALUES (2, 'cd');
--#
-- source: suite/group_replication/t/gr_command_line_recovery_ssl_validation.test:18
call mtr.add_suppression("The given value for recovery ssl option*");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:44
call mtr.add_suppression("Error on group communication engine initialization");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:46
call mtr.add_suppression("Invalid hostname or IP address \\(.*\\) assigned to the parameter local_node!");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:47
call mtr.add_suppression("\\[GCS\\] Unable to join the group: peers not configured.");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:50
call mtr.add_suppression("\\[GCS\\] None of the provided peer address is valid.");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:52
call mtr.add_suppression("\\[GCS\\] Invalid hostname or IP address.*");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:53
call mtr.add_suppression("\\[GCS\\] The group_name, peer_nodes, local_node,");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:60
call mtr.add_suppression("Peer address .* is not valid.");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:61
call mtr.add_suppression("\\[GCS\\] The group_name, peer_nodes, local_node or bootstrap_group parameters were not specified.");
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:85
SET @group_seeds= @@GLOBAL.group_replication_group_seeds;
--#
-- source: suite/group_replication/t/gr_communication_configuration.test:209
CHANGE REPLICATION SOURCE TO SOURCE_USER='root', SOURCE_PASSWORD='' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:21
CREATE TABLE t1 (i INT, s VARCHAR(16), PRIMARY KEY (i));
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:23
INSERT INTO t1 VALUES (2, "");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:24
INSERT INTO t1 VALUES (3, "5");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:25
INSERT INTO t1 VALUES (4, "5.7");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:26
INSERT INTO t1 VALUES (5, "5.7.14a");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:27
INSERT INTO t1 VALUES (6, "5.7.13");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:28
INSERT INTO t1 VALUES (7, "99.99.99");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:104
SELECT group_replication_get_communication_protocol(1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:107
SELECT group_replication_get_communication_protocol(1.1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:110
SELECT group_replication_get_communication_protocol("hehe");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:113
SELECT group_replication_get_communication_protocol(NULL);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:118
SELECT group_replication_set_communication_protocol();
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:121
SELECT group_replication_set_communication_protocol(NULL);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:124
SELECT group_replication_set_communication_protocol(1);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:127
SELECT group_replication_set_communication_protocol(5.7);
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:130
SELECT group_replication_set_communication_protocol("");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:133
SELECT group_replication_set_communication_protocol(" ");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:136
SELECT group_replication_set_communication_protocol("5");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:139
SELECT group_replication_set_communication_protocol("5.7");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:142
SELECT group_replication_set_communication_protocol("5.7.14a");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:148
SELECT group_replication_set_communication_protocol("5.7.13");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:152
SELECT group_replication_set_communication_protocol("99.99.99");
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:158
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=1;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:162
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=2;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:166
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=3;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:170
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=4;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:174
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=5;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:179
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=6;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:184
SELECT group_replication_set_communication_protocol(s) FROM test.t1 WHERE i=7;
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:205
SELECT group_replication_get_communication_protocol();
--#
-- source: suite/group_replication/t/gr_communication_protocol.test:208
SELECT group_replication_set_communication_protocol("5.7.14");
--#
-- source: suite/group_replication/t/gr_communication_protocol_adapt_on_join.test:35
SELECT group_replication_set_communication_protocol("8.0.14");
--#
-- source: suite/group_replication/t/gr_communication_protocol_privilege.test:25
CREATE USER 'group_rpl_user' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_communication_protocol_privilege.test:47
DROP USER group_rpl_user;
--#
-- source: suite/group_replication/t/gr_communication_stack_option.test:16
SET @group_replication_communication_stack_saved= @@GLOBAL.group_replication_communication_stack;
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:90
call mtr.add_suppression(".*Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state*");
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:147
INSERT INTO test.t1 values(1);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:158
SELECT VARIABLE_VALUE FROM performance_schema.global_status WHERE VARIABLE_NAME="Gr_last_consensus_end_timestamp";
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:258
CREATE TABLE test.t1(num int PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:313
INSERT INTO t1 VALUES (10002);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:336
INSERT INTO t1 VALUES (10001);
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:384
SET DEBUG_SYNC = "now WAIT_FOR signal.recovery_thread_wait_before_finish_reached";
--#
-- source: suite/group_replication/t/gr_compare_control_metrics.test:386
SET DEBUG_SYNC = "now SIGNAL signal.recovery_end";
--#
-- source: suite/group_replication/t/gr_compatibility_rules.test:43
SET session sql_log_bin=0;
--#
-- source: suite/group_replication/t/gr_compatibility_rules.test:44
call mtr.add_suppression("Member version is incompatible with the group");
--#
-- source: suite/group_replication/t/gr_compatibility_rules.test:45
SET session sql_log_bin=1;
--#
-- source: suite/group_replication/t/gr_compatibility_rules.test:47
SET @debug_saved= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_compatibility_rules_lts_spm.test:48
call mtr.add_suppression("Error while executing a group configuration operation: Error processing configuration start message: The appointed primary member is not the lowest version in the group.");
--#
-- source: suite/group_replication/t/gr_compatibility_rules_lts_spm.test:70
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. Error processing configuration start message: The appointed primary member is not the lowest version in the group.");
--#
-- source: suite/group_replication/t/gr_compatibility_rules_lts_spm.test:230
call mtr.add_suppression("Member version is incompatible with the group.");
--#
-- source: suite/group_replication/t/gr_compression_options.test:131
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_concurrent_events_insert_with_select.test:17
CREATE TABLE IF NOT EXISTS t1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_concurrent_events_insert_with_select.test:25
SET @old_event_scheduler= @@global.event_scheduler;
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_communication_information.test:57
SELECT write_consensus_leaders_preferred FROM performance_schema.replication_group_communication_information;
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_communication_information.test:63
SET DEBUG_SYNC= 'now SIGNAL signal.after_group_communication_information_read_column_value_continue';
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_configuration_version.test:56
SELECT version FROM performance_schema.replication_group_configuration_version WHERE name = 'replication_group_member_actions';
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_configuration_version.test:61
SET DEBUG_SYNC= 'now SIGNAL signal.after_group_configuration_version_read_column_value_continue';
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_member_actions.test:56
SELECT enabled FROM performance_schema.replication_group_member_actions WHERE name = 'mysql_disable_super_read_only_if_primary';
--#
-- source: suite/group_replication/t/gr_concurrent_select_group_member_actions.test:61
SET DEBUG_SYNC= 'now SIGNAL signal.after_group_member_actions_read_column_value_continue';
--#
-- source: suite/group_replication/t/gr_concurrent_start_uninstall.test:48
SET DEBUG_SYNC= "now WAIT_FOR signal.start_waiting";
--#
-- source: suite/group_replication/t/gr_concurrent_start_uninstall.test:59
SET DEBUG_SYNC= 'now SIGNAL signal.start_continue';
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel.test:96
SET DEBUG_SYNC= "now WAIT_FOR signal.ordered_commit_waiting";
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel.test:133
SET DEBUG_SYNC= "now SIGNAL signal.ordered_commit_continue";
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel.test:136
SET DEBUG_SYNC= "now WAIT_FOR signal.end_of_ticket_waiting";
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel.test:169
SET DEBUG_SYNC= "now SIGNAL signal.end_of_ticket_continue";
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel.test:191
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0 FOR CHANNEL "ch1";
--#
-- source: suite/group_replication/t/gr_concurrent_ticket_pop_with_channel_2.test:66
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_concurrent_uninstall_start.test:29
call mtr.add_suppression("Group Replication plugin is not installed.");
--#
-- source: suite/group_replication/t/gr_connect_during_delayed_start.test:126
SET DEBUG_SYNC= "now SIGNAL signal.continue_group_join";
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:45
CREATE USER "recovery_user" IDENTIFIED BY "recovery_password";
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:46
GRANT REPLICATION SLAVE ON *.* TO "recovery_user";
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:47
GRANT GROUP_REPLICATION_STREAM ON *.* TO 'recovery_user'@'%';
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:146
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'recovery_user', SOURCE_PASSWORD= 'recovery_password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:149
call mtr.add_suppression("There was an error when connecting to the donor server*");
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:150
call mtr.add_suppression("For details please check performance_schema*");
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:152
call mtr.add_suppression("Replica I/O thread couldn't register on source");
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:166
SET DEBUG_SYNC= 'now SIGNAL waiting';
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:175
SET DEBUG_SYNC= 'now SIGNAL signal.after_before_message_send_after_applier_prepare_continue';
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn.test:244
DROP USER "recovery_user";
--#
-- source: suite/group_replication/t/gr_consistent_delayed_view_change_with_local_txn_5_members.test:120
SET DEBUG_SYNC= "now WAIT_FOR signal.after_before_message_send_after_applier_prepare_waiting";
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:41
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_members_that_must_prepare_transaction';
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:46
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_members_that_must_prepare_transaction';
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:59
SET @@SESSION.group_replication_consistency= AFTER;
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:65
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_consistency_manager_after_certification_reached";
--#
-- source: suite/group_replication/t/gr_consistent_members_that_must_prepare_transaction_psi_memory.test:72
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_consistency_manager_after_certification_continue";
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_member_join.test:41
SET @@SESSION.group_replication_consistency= 'AFTER';
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_member_join.test:87
UNLOCK tables;
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_member_join.test:135
SET @@SESSION.group_replication_consistency= DEFAULT;
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_parallel_stop.test:58
SET DEBUG_SYNC= "now WAIT_FOR signal.after_applier_prepare_waiting";
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_parallel_stop.test:92
SET DEBUG_SYNC= 'now SIGNAL signal.after_applier_prepare_continue';
--#
-- source: suite/group_replication/t/gr_consistent_reads_after_parallel_stop.test:101
SET DEBUG_SYNC= "now SIGNAL signal.resume_stop_before_leave_the_group";
--#
-- source: suite/group_replication/t/gr_consistent_reads_before.test:84
SET @@SESSION.group_replication_consistency= 'BEFORE';
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_and_after.test:76
SET @@SESSION.group_replication_consistency= 'BEFORE_AND_AFTER';
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_and_after_async_channel.test:42
CREATE TABLE t2(c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_and_after_mode_switch_to_multi.test:76
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_wait_on_observer_trans_waiting";
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_and_after_mode_switch_to_multi.test:98
SET DEBUG_SYNC= 'now SIGNAL signal.group_replication_wait_on_observer_trans_continue';
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_gtid_next.test:134
SET @@SESSION.GTID_NEXT= "AUTOMATIC";
--#
-- source: suite/group_replication/t/gr_consistent_reads_before_parallel_stop.test:62
SET @@SESSION.group_replication_consistency= 'EVENTUAL';
--#
-- source: suite/group_replication/t/gr_consistent_reads_majority_loss.test:81
SET DEBUG_SYNC= "now WAIT_FOR signal.after_supress_message_send_after_applier_prepare_waiting";
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:45
call mtr.add_suppression("Plugin group_replication reported: 'Error on transaction '.*:2' from session '.*' while waiting for being prepared on all group members.");
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:47
call mtr.add_suppression("Replica: Error on observer while running replication hook 'before_commit'. Error_code: MY-003100");
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:48
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Error in Xid_log_event: Commit could not be completed, 'Error on observer while running replication hook 'before_commit'.', Error_code: MY-003100");
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:49
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker 1 failed executing transaction '.*:2'; Error on observer while running replication hook 'before_commit'. Error_code: MY-003100");
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:53
call mtr.add_suppression("Plugin group_replication reported: 'Skipping leave operation: concurrent attempt to leave the group is on-going.");
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_leave.test:83
SET DEBUG_SYNC= 'now SIGNAL signal.after_supress_message_send_after_applier_prepare_continue';
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_state.test:90
SELECT COUNT(*) AS count FROM t1;
--#
-- source: suite/group_replication/t/gr_consistent_reads_member_unreachable.test:38
SELECT @@GLOBAL.group_replication_member_expel_timeout;
--#
-- source: suite/group_replication/t/gr_consistent_statement_hold_show.test:31
CREATE PROCEDURE procedure1()
     BEGIN
     end$$
delimiter ;$$

CREATE FUNCTION function1() RETURNS INT RETURN (SELECT COUNT(*) FROM t1);

delimiter;
--#
-- source: suite/group_replication/t/gr_consistent_transactions_delayed_view_change_psi_memory.test:99
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_delayed_view_change';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_delayed_view_change_psi_memory.test:104
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_delayed_view_change';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:70
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_prepared';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:75
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_prepared';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:87
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions_waiting';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_prepared_psi_memory.test:92
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions_waiting';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_psi_memory.test:39
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/consistent_transactions';
--#
-- source: suite/group_replication/t/gr_consistent_transactions_psi_memory.test:44
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/consistent_transactions';
--#
-- source: suite/group_replication/t/gr_core_replication_commands.test:120
CREATE TABLE test.t2 ( a int primary key);
--#
-- source: suite/group_replication/t/gr_core_replication_commands.test:161
SELECT COUNT(*)=2 FROM performance_schema.replication_group_members where MEMBER_STATE="ONLINE";
--#
-- source: suite/group_replication/t/gr_crash_donor_server_continuously.test:38
call mtr.add_suppression("\\[Warning\\] \\[[^]]*\\] Database page corruption or a failed file read of page");
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:48
CREATE TABLE t1(i INT, a LONGBLOB, PRIMARY KEY(i)) ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:111
CREATE TABLE temp (i INT PRIMARY KEY) engine=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:116
INSERT INTO temp VALUES (2);
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:210
CREATE TABLE t1(i INT AUTO_INCREMENT PRIMARY KEY, a LONGBLOB) ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_crash_safe_master.test:219
INSERT INTO t1 (a) VALUES ( REPEAT('a',6144));
--#
-- source: suite/group_replication/t/gr_crash_server_id.test:21
call mtr.add_suppression("Server id not set, will not start replica for channel 'group_replication_applier'");
--#
-- source: suite/group_replication/t/gr_create_table_as_select.test:16
call mtr.add_suppression("Plugin group_replication reported: 'Table t5 does not have any PRIMARY KEY. This is not compatible with Group Replication.'");
--#
-- source: suite/group_replication/t/gr_create_table_as_select_from_async_replication.test:56
CREATE TABLE t1 (c1 INT, c2 VARCHAR(80),PRIMARY KEY (c1));
--#
-- source: suite/group_replication/t/gr_create_table_as_select_from_async_replication.test:59
INSERT INTO t1 VALUES (1, 'aaaa');
--#
-- source: suite/group_replication/t/gr_create_table_as_select_from_async_replication.test:92
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0 FOR CHANNEL "";
--#
-- source: suite/group_replication/t/gr_cross_version_lower_version_recovery_donor.test:66
SET @debug1_save= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_cross_version_lower_version_recovery_donor.test:67
SET @recovery_reconnect_interval_save= @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_cross_version_lower_version_recovery_donor.test:68
SET @recovery_retry_count_interval_save= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_cross_version_lower_version_recovery_donor.test:75
SET DEBUG_SYNC= "now wait_for signal.recovery_waiting";
--#
-- source: suite/group_replication/t/gr_cross_version_member_leave_behavior_test.test:40
SET @debug2_save= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_cross_version_member_leave_behavior_test.test:57
SET @debug3_save= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_cross_version_mode_switches.test:68
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. Error processing configuration start message: The appointed primary member is not the lowest version in the group.");
--#
-- source: suite/group_replication/t/gr_cross_version_mode_switches.test:119
SET @member_weight3_save= @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/gr_cross_version_primary_election.test:101
SET @member_weight1_save= @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/gr_crud_sql_service.test:23
CREATE TABLE t5(i INT PRIMARY KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:27
CREATE TABLE tt_1 (ddl_case INT, PRIMARY KEY(ddl_case)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:28
CREATE TABLE tt_2 (ddl_case INT, PRIMARY KEY(ddl_case)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:30
INSERT INTO tt_1(ddl_case) VALUES(0);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:31
INSERT INTO tt_2(ddl_case) VALUES(0);
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:33
SET AUTOCOMMIT= 0;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:77
SET AUTOCOMMIT= 1;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:117
DROP TABLE tt_1;
--#
-- source: suite/group_replication/t/gr_ddl_no_autocommit.test:118
DROP TABLE tt_2;
--#
-- source: suite/group_replication/t/gr_default_table_encryption.test:34
SET @table_encryption_default= @@GLOBAL.default_table_encryption;
--#
-- source: suite/group_replication/t/gr_default_table_encryption.test:48
call mtr.add_suppression("The member is configured with a default_table_encryption option value '0' different from the group '1'. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_default_table_encryption.test:83
SET @@SESSION.default_table_encryption = OFF;
--#
-- source: suite/group_replication/t/gr_default_table_encryption.test:104
SET @@SESSION.default_table_encryption= @table_encryption_default;
--#
-- source: suite/group_replication/t/gr_default_table_encryption_skip_encode.test:44
call mtr.add_suppression("The member is configured with a default_table_encryption option value '1' different from the group '0'. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:25
INSERT INTO t1 (a) VALUES (10),(20);
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:34
INSERT INTO t1 (a) values (30);
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:35
UPDATE t1 set a= 1 where a= 10;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:36
DELETE FROM t1 WHERE a= 20;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:37
UPDATE t1 set a= 3 where a= 30;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:43
ALTER TABLE t1 add column b varchar(10) DEFAULT 'empty';
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:59
INSERT INTO t1 (a,b) values (2, 'two');
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:60
UPDATE t1 set b= 'one' WHERE a= 1;
--#
-- source: suite/group_replication/t/gr_dependent_ddl_dml_same_server.test:61
UPDATE t1 set b= 'three' WHERE a=3;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:43
call mtr.add_suppression("There are per-channel replication filter.s. configured for group replication channel 'group_replication_applier' which is disallowed. The filter.s. have been discarded.");
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:61
SELECT COUNT(*) FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:62
SELECT FILTER_NAME, FILTER_RULE, CONFIGURED_BY FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:72
SELECT COUNT(*) FROM performance_schema.replication_applier_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:73
SELECT CHANNEL_NAME, FILTER_NAME, FILTER_RULE, CONFIGURED_BY, COUNTER FROM performance_schema.replication_applier_filters;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:99
CHANGE REPLICATION FILTER Replicate_Do_DB=(test, db1, db2) FOR CHANNEL 'group_replication_applier';
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:101
CHANGE REPLICATION FILTER Replicate_Do_DB=(test, db1, db2) FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:107
CREATE DATABASE global_db;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:111
USE global_db;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:112
CREATE TABLE tab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:113
CREATE TABLE itab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:114
CREATE TABLE igtab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:132
SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME IN ('test', 'db1', 'db2', 'global_db') ORDER BY 1;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:135
SELECT CONCAT(TABLE_SCHEMA,'.',TABLE_NAME) AS TABNAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA IN ('test', 'db1', 'db2', 'global_db') ORDER BY 1;
--#
-- source: suite/group_replication/t/gr_disallow_filters.test:220
DROP DATABASE global_db;
--#
-- source: suite/group_replication/t/gr_disregard_nonunique_key.test:45
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, KEY `c2` (`c2`));
--#
-- source: suite/group_replication/t/gr_error_on_transaction_prepare_message.test:59
SET GTID_NEXT='AUTOMATIC:tag_1';
--#
-- source: suite/group_replication/t/gr_error_on_transaction_prepare_message.test:131
Failed to decode Group Replication message: Transaction_prepared_message.
The Applier process of Group Replication found an error and was requested to stop:
Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.
Due to a plugin error, some transactions were unable to be certified and will now rollback.
The server was automatically set into read only mode after an error was detected.
The server was automatically set into offline mode after an error was detected.
Error while waiting for conflict detection procedure to finish on session
Skipping leave operation: concurrent attempt to leave the group is on-going.
Replica SQL for channel 'group_replication_applier': Worker . failed executing transaction
Run function 'before_commit' in plugin 'group_replication' failed
.* The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state. *
Error on transaction .* while waiting for being prepared on all group members *
;
--#
-- source: suite/group_replication/t/gr_error_state_deadlock_stop_gr.test:43
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table .*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:34
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table test.t1; Duplicate entry.*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:43
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error during execution on the Applier module of Group Replication.");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:103
DELETE FROM t1 WHERE a = 1;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error.test:160
DELETE FROM t1 WHERE a = 2;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_applier_error_offline_mode.test:47
CREATE USER 'user'@'localhost' IDENTIFIED BY 'pass';
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_join_lower_version.test:80
SET DEBUG_SYNC= "now WAIT_FOR signal.wait_leave_process";
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_join_lower_version.test:82
SET DEBUG_SYNC= "now SIGNAL signal.continue_leave_process";
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_majority_loss.test:38
call mtr.add_suppression("read failed");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_majority_loss.test:39
call mtr.add_suppression("This member could not reach a majority of the members for more than.*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_majority_loss.test:46
call mtr.add_suppression("The plugin encountered a critical error and will abort: This member could not reach a majority of the members.");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_member_expel_offline_mode.test:40
call mtr.add_suppression("Unable to confirm whether the server has left the group or not.*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_member_expel_offline_mode.test:41
call mtr.add_suppression(".* read failed");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_member_expel_offline_mode.test:42
call mtr.add_suppression("\\[GCS\\] Unable to resolve peer address.");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery.test:51
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Error 'Table 't1'*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery.test:52
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Worker [0-9] failed executing transaction*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery.test:53
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': ... The replica coordinator and worker threads are stopped,*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery.test:54
call mtr.add_suppression("Replica: Table 't1' already exists Error_code:*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery.test:60
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error in the recovery module of Group Replication.");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_offline_mode.test:27
SET @saved_recovery_retry_count = @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_offline_mode.test:95
SELECT * FROM performance_schema.global_variable_attributes;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_stage0.test:52
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Error 'Table 't1'*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_stage0.test:55
call mtr.add_suppression("Error reading relay log event for channel.*");
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_stage0.test:117
SET DEBUG_SYNC= "now WAIT_FOR signal.group_join_waiting";
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_stage0.test:124
SET DEBUG_SYNC = "now SIGNAL signal.continue_group_join";
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_recovery_stage0.test:163
SET @group_replication_exit_state_action_saved = @@GLOBAL.group_replication_exit_state_action;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_start_gr_cmd.test:64
SET @super_read_only_saved = @@GLOBAL.super_read_only;
--#
-- source: suite/group_replication/t/gr_exit_state_action_on_start_gr_cmd.test:66
SET @exit_state_action_saved = @@GLOBAL.group_replication_exit_state_action;
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:34
call mtr.add_suppression("Error while executing a group configuration operation: Could not extract the access credentials for XCom connections.*");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:35
call mtr.add_suppression("\\[GCS\\] Error connecting to all peers. Member join failed.*");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:36
call mtr.add_suppression("\\[GCS\\] The group communication engine failed to test connectivity to the local group communication engine.*");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:37
call mtr.add_suppression("Timeout on wait for view after joining group.");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:47
CREATE USER 'user_m1' IDENTIFIED BY 'password';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:48
CREATE USER 'user_m2' IDENTIFIED BY 'password';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:50
GRANT REPLICATION SLAVE ON *.* TO "user_m1";
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:51
GRANT REPLICATION SLAVE ON *.* TO "user_m2";
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:53
GRANT GROUP_REPLICATION_STREAM ON *.* TO "user_m1";
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:54
GRANT GROUP_REPLICATION_STREAM ON *.* TO "user_m2";
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:68
CHANGE REPLICATION SOURCE TO SOURCE_USER='user_m1' , SOURCE_PASSWORD='password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:77
call mtr.add_suppression("\\[GCS\\] Timeout while waiting for the group communication engine to be ready.*");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:78
call mtr.add_suppression("\\[GCS\\] The group communication engine is not ready for the member to join.*");
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:88
CREATE USER 'user_m1' IDENTIFIED BY 'wrongpassword';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:103
CHANGE REPLICATION SOURCE TO SOURCE_USER='user_m2' , SOURCE_PASSWORD='password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:127
CREATE USER 'user_m3' IDENTIFIED BY 'wrongpassword';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:135
CHANGE REPLICATION SOURCE TO SOURCE_USER='root' , SOURCE_PASSWORD='' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:139
DROP USER 'user_m3';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:140
DROP USER 'user_m2';
--#
-- source: suite/group_replication/t/gr_failed_second_node_boot_without_majority_loss.test:141
DROP USER 'user_m1';
--#
-- source: suite/group_replication/t/gr_failed_server_mysql_connection.test:33
call mtr.add_suppression(".*Failed to accept a MySQL connection for Group Replication. Group Replication plugin has an ongoing exclusive operation, like START, STOP or FORCE MEMBERS.*");
--#
-- source: suite/group_replication/t/gr_failed_server_mysql_connection.test:41
call mtr.add_suppression("The group communication engine is not ready for the member to join. Local port: *.*");
--#
-- source: suite/group_replication/t/gr_failed_server_mysql_connection.test:43
call mtr.add_suppression("The member was unable to join the group. Local port: *.*");
--#
-- source: suite/group_replication/t/gr_failed_server_mysql_connection.test:44
call mtr.add_suppression("Error connecting to all peers. Member join failed. Local port: *.*");
--#
-- source: suite/group_replication/t/gr_filter_crash.test:24
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_filter_crash.test:69
SHOW REPLICA STATUS FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:18
SET @group_replication_flow_control_mode_save= @@GLOBAL.group_replication_flow_control_mode;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:22
SET @group_replication_flow_control_min_quota_save= @@GLOBAL.group_replication_flow_control_min_quota;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:23
SET @group_replication_flow_control_min_recovery_quota_save= @@GLOBAL.group_replication_flow_control_min_recovery_quota;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:25
SET @group_replication_flow_control_member_quota_percent_save= @@GLOBAL.group_replication_flow_control_member_quota_percent;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:26
SET @group_replication_flow_control_period_save= @@GLOBAL.group_replication_flow_control_period;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:27
SET @group_replication_flow_control_hold_percent_save= @@GLOBAL.group_replication_flow_control_hold_percent;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:28
SET @group_replication_flow_control_release_percent_save= @@GLOBAL.group_replication_flow_control_release_percent;
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:34
CALL mtr.add_suppression("group_replication_flow_control_min_quota cannot be larger than group_replication_flow_control_max_quota");
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:35
CALL mtr.add_suppression("group_replication_flow_control_min_recovery_quota cannot be larger than group_replication_flow_control_max_quota");
--#
-- source: suite/group_replication/t/gr_flow_control_options.test:36
CALL mtr.add_suppression("group_replication_flow_control_max_quota cannot be smaller than group_replication_flow_control_min_quota or group_replication_flow_control_min_recovery_quota");
--#
-- source: suite/group_replication/t/gr_flush_applier_channel.test:37
FLUSH RELAY LOGS FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_flush_applier_channel.test:49
FLUSH LOCAL RELAY LOGS FOR CHANNEL "group_replication_applier";
--#
-- source: suite/group_replication/t/gr_flush_relay_log_no_split_trx.test:83
SET DEBUG_SYNC = "now WAIT_FOR signal.rpl_broadcasted_rotate_end";
--#
-- source: suite/group_replication/t/gr_flush_relay_log_no_split_trx.test:119
SET DEBUG_SYNC = "reset";
--#
-- source: suite/group_replication/t/gr_force_member_expel.test:101
CREATE TABLE te (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_force_members_parallel_with_pfs.test:83
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_group_replication_wait_on_check_force_members";
--#
-- source: suite/group_replication/t/gr_force_members_parallel_with_pfs.test:98
SELECT PROTOCOL_VERSION FROM performance_schema.replication_group_communication_information;
--#
-- source: suite/group_replication/t/gr_force_members_parallel_with_pfs.test:103
SET DEBUG_SYNC= 'now SIGNAL signal.resume_group_replication_wait_on_check_force_members';
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_3_to_2.test:26
call mtr.add_suppression("force_members can only be updated when Group Replication is running*");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:37
call mtr.add_suppression("Member is not ONLINE, it is not possible to force a new group membership.");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:38
call mtr.add_suppression("group_replication_force_members must be empty on group start. Current value: '127.0.0.1:10000'");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:39
call mtr.add_suppression("Unable to start Group Replication on boot");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:41
call mtr.add_suppression("The member lost contact with a majority of the members in the group. Until the network is restored.*");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:42
call mtr.add_suppression("\\[GCS\\] Peer address .* is not valid.");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:43
call mtr.add_suppression("\\[GCS\\] The peers list contains invalid addresses.Please provide a list with only valid addresses.");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:44
call mtr.add_suppression("Error setting group_replication_force_members value .* on group communication interfaces");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:45
call mtr.add_suppression("The member resumed contact with a majority of the members in the group.*");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:47
call mtr.add_suppression(".*Only alive members in the current configuration should be present in a forced configuration list.*");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:48
call mtr.add_suppression("\\[GCS\\] Error reconfiguring group.");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option.test:60
call mtr.add_suppression("Member is OFFLINE, it is not possible to force a new group membership");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option_parallel.test:24
call mtr.add_suppression("There is one group_replication_force_members operation already ongoing");
--#
-- source: suite/group_replication/t/gr_force_peer_addresses_option_parallel.test:60
SET DEBUG_SYNC='now SIGNAL signal.resume_group_replication_wait_on_check_force_members';
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:30
SET foreign_key_checks=0;
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:35
CREATE TABLE child_table (c1 INT PRIMARY KEY,
                          FOREIGN KEY (c1) REFERENCES parent_table(c1));
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:42
INSERT INTO child_table VALUES(1);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:46
CREATE TABLE parent_table (c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:52
INSERT INTO child_table VALUES(2);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:56
SET foreign_key_checks=1;
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:63
INSERT INTO child_table VALUES(3);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:68
INSERT INTO parent_table VALUES(3);
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:73
DROP TABLE child_table;
--#
-- source: suite/group_replication/t/gr_foreign_checks_disabled.test:74
DROP TABLE parent_table;
--#
-- source: suite/group_replication/t/gr_foreign_key_conflict.test:35
CREATE TABLE t2 (c2 INT PRIMARY KEY, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:40
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, UNIQUE KEY(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:41
CREATE TABLE t2 (x1 INT PRIMARY KEY, x2 INT, FOREIGN KEY (x2) REFERENCES t1(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_referenced_unique_key_conflict.test:68
INSERT INTO t1 VALUES (2,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:48
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:49
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t1(c2));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:51
INSERT INTO t1 VALUES(2, 2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:138
CREATE TABLE t1 (a INT,b INT UNIQUE NOT NULL, PRIMARY KEY(a));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:140
CREATE TABLE t2 (c1 INT PRIMARY KEY,c2 INT,FOREIGN KEY(c2) REFERENCES t1(b));
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:147
INSERT INTO t1 VALUES(11,1);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:149
INSERT INTO t1 VALUES(12,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:151
INSERT INTO t2 VALUES(31,1);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:153
INSERT INTO t2 VALUES(32,2);
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:155
UPDATE t2 SET c1=21 WHERE c2=1;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:157
DELETE FROM t2 WHERE c2=2;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:159
DELETE FROM t1 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_foreign_key_on_unique_key.test:161
DELETE FROM t2 WHERE c1=21;
--#
-- source: suite/group_replication/t/gr_foreign_key_unique_conflict.test:24
CREATE TABLE t1 (c1 INT UNIQUE KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_foreign_key_unique_conflict.test:25
CREATE TABLE t2 (c2 INT UNIQUE KEY NOT NULL, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_garbage_collect_sequence_number.test:66
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_certifier_garbage_collection_finished";
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:36
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:40
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:53
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY, c2 LONGBLOB) ENGINE=innodb;
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:61
INSERT INTO t1 VALUES (1, repeat('a',1024*1024));
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:77
SET DEBUG_SYNC= "now SIGNAL waiting";
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:88
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_after_before_commit_hook_continue";
--#
-- source: suite/group_replication/t/gr_gcs_message_data_psi_memory.test:112
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/Gcs_message_data::m_buffer';
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:64
SELECT * FROM performance_schema.setup_instruments WHERE (NAME LIKE "wait/synch/mutex/group_rpl/GCS_%" OR NAME LIKE "wait/synch/cond/group_rpl/GCS_%") ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:70
SELECT NAME FROM performance_schema.cond_instances WHERE NAME LIKE "wait/synch/cond/group_rpl/GCS_%" ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_psi_mutex_cond.test:76
SELECT NAME FROM performance_schema.mutex_instances WHERE NAME LIKE "wait/synch/mutex/group_rpl/GCS_%" ORDER BY NAME;
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:26
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:30
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_gcs_xcom_psi_memory.test:54
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE '%GCS_XCom::xcom_cache%';
--#
-- source: suite/group_replication/t/gr_generated_column.test:43
CREATE TABLE st1 (c1 INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:47
INSERT INTO st1(c1) VALUES(1);
--#
-- source: suite/group_replication/t/gr_generated_column.test:48
INSERT INTO st1(c1) VALUES(2);
--#
-- source: suite/group_replication/t/gr_generated_column.test:49
UPDATE st1 SET c1=3 WHERE c2=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:50
UPDATE st1 SET c1=4 WHERE c1=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:51
DELETE FROM st1 WHERE c2=5;
--#
-- source: suite/group_replication/t/gr_generated_column.test:64
CREATE TABLE st2 (c1 VARCHAR(10),c2 CHAR(2) GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) STORED PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:67
INSERT INTO st2(c1) VALUES("abcd");
--#
-- source: suite/group_replication/t/gr_generated_column.test:68
INSERT INTO st2(c1) VALUES("efgh");
--#
-- source: suite/group_replication/t/gr_generated_column.test:69
UPDATE st2 SET c1="abgh" WHERE c1='abcd';
--#
-- source: suite/group_replication/t/gr_generated_column.test:70
UPDATE st2 SET c1="cdgh" WHERE c2='ef';
--#
-- source: suite/group_replication/t/gr_generated_column.test:71
DELETE FROM st2 WHERE c2='cd';
--#
-- source: suite/group_replication/t/gr_generated_column.test:84
CREATE TABLE st3 (
	c1 INT AUTO_INCREMENT PRIMARY KEY,
	c2 VARCHAR(10) NOT NULL,
	c3 VARCHAR(10) NOT NULL,
	c4 VARCHAR(21) AS (CONCAT(c2,c3)) STORED UNIQUE
);
--#
-- source: suite/group_replication/t/gr_generated_column.test:92
INSERT INTO st3(c2,c3) VALUES('first','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:93
INSERT INTO st3(c2,c3) VALUES('second','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:97
INSERT INTO st3 (c2,c3) VALUES('first','insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:99
UPDATE st3 SET c3='update' WHERE c2='first';
--#
-- source: suite/group_replication/t/gr_generated_column.test:100
UPDATE st3 SET c3='update' WHERE c2='second';
--#
-- source: suite/group_replication/t/gr_generated_column.test:101
DELETE FROM st3 WHERE c2='first';
--#
-- source: suite/group_replication/t/gr_generated_column.test:102
DELETE FROM st3 WHERE c3='update';
--#
-- source: suite/group_replication/t/gr_generated_column.test:116
CREATE TABLE t1 (a INT,b INT GENERATED ALWAYS AS (a-10)STORED, PRIMARY KEY(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:117
CREATE TABLE st4 (c1 INT PRIMARY KEY,c2 INT GENERATED ALWAYS AS (c1%10)STORED,FOREIGN KEY(c2) REFERENCES t1(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:120
INSERT INTO t1(a) VALUES(11);
--#
-- source: suite/group_replication/t/gr_generated_column.test:121
INSERT INTO t1(a) VALUES(12);
--#
-- source: suite/group_replication/t/gr_generated_column.test:124
INSERT INTO st4(c1) VALUES(31);
--#
-- source: suite/group_replication/t/gr_generated_column.test:125
INSERT INTO st4(c1) VALUES(32);
--#
-- source: suite/group_replication/t/gr_generated_column.test:126
UPDATE st4 SET c1=21 WHERE c2=1;
--#
-- source: suite/group_replication/t/gr_generated_column.test:127
DELETE FROM st4 WHERE c2=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:128
DELETE FROM st4 WHERE c1=21;
--#
-- source: suite/group_replication/t/gr_generated_column.test:141
CREATE TABLE vt1 (c1 DATE PRIMARY KEY,c2 INT AS (year(c1)) VIRTUAL);
--#
-- source: suite/group_replication/t/gr_generated_column.test:144
INSERT INTO vt1(c1) VALUES('2008-09-02');
--#
-- source: suite/group_replication/t/gr_generated_column.test:145
INSERT INTO vt1(c1) VALUES('1998-06-17');
--#
-- source: suite/group_replication/t/gr_generated_column.test:146
UPDATE vt1 SET c1='2009-09-02' WHERE c2=2008;
--#
-- source: suite/group_replication/t/gr_generated_column.test:147
UPDATE vt1 SET c1='1999-06-17' WHERE c1='1998-06-17';
--#
-- source: suite/group_replication/t/gr_generated_column.test:148
DELETE FROM vt1 WHERE c1='2009-09-02';
--#
-- source: suite/group_replication/t/gr_generated_column.test:149
DELETE FROM vt1 WHERE c2=1999;
--#
-- source: suite/group_replication/t/gr_generated_column.test:162
CREATE TABLE vt2 (c1 TEXT,PRIMARY KEY(c1(20)),c2 TEXT GENERATED ALWAYS AS (SUBSTRING(c1, 1, 2)) VIRTUAL ,UNIQUE(c2(2)));
--#
-- source: suite/group_replication/t/gr_generated_column.test:165
INSERT INTO vt2(c1) VALUES('first insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:166
INSERT INTO vt2(c1) VALUES('second insert');
--#
-- source: suite/group_replication/t/gr_generated_column.test:167
UPDATE vt2 SET c1='first update' WHERE c1='first insert';
--#
-- source: suite/group_replication/t/gr_generated_column.test:168
UPDATE vt2 SET c1='second update' WHERE c2='se';
--#
-- source: suite/group_replication/t/gr_generated_column.test:169
DELETE FROM vt2 WHERE c1='first update';
--#
-- source: suite/group_replication/t/gr_generated_column.test:170
DELETE FROM vt2 WHERE c2='se';
--#
-- source: suite/group_replication/t/gr_generated_column.test:184
CREATE TABLE t2(a INT PRIMARY KEY,b INT GENERATED ALWAYS AS (a+1) VIRTUAL,INDEX(b));
--#
-- source: suite/group_replication/t/gr_generated_column.test:185
CREATE TABLE vt3(a INT PRIMARY KEY,b INT,FOREIGN KEY(b) REFERENCES t2(a) ON UPDATE RESTRICT ON DELETE RESTRICT,c INT AS (a*b)VIRTUAL);
--#
-- source: suite/group_replication/t/gr_generated_column.test:188
INSERT INTO t2(a) VALUES(1);
--#
-- source: suite/group_replication/t/gr_generated_column.test:189
INSERT INTO t2(a) VALUES(3);
--#
-- source: suite/group_replication/t/gr_generated_column.test:192
INSERT INTO vt3(a,b) VALUES(100,1),(200,3);
--#
-- source: suite/group_replication/t/gr_generated_column.test:193
UPDATE vt3 SET b=NULL WHERE b=3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:194
UPDATE t2 SET a=2 WHERE b=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:195
UPDATE vt3 SET b=2 WHERE b IS NULL;
--#
-- source: suite/group_replication/t/gr_generated_column.test:196
UPDATE t2,vt3 SET vt3.a=t2.a WHERE t2.b=vt3.b;
--#
-- source: suite/group_replication/t/gr_generated_column.test:200
DELETE FROM t2 WHERE a=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:202
DELETE FROM vt3 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_generated_column.test:203
DELETE FROM vt3 WHERE c=100;
--#
-- source: suite/group_replication/t/gr_generated_column.test:216
CREATE TABLE gt1 (a INT, b INT AS (a+1)STORED PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_generated_column.test:217
ALTER TABLE gt1 ADD COLUMN c INT GENERATED ALWAYS AS (b+1)VIRTUAL;
--#
-- source: suite/group_replication/t/gr_generated_column.test:218
ALTER TABLE gt1 ADD COLUMN d INT GENERATED  ALWAYS AS (c+10) STORED;
--#
-- source: suite/group_replication/t/gr_generated_column.test:226
UPDATE gt1 SET a=21 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_generated_column.test:227
UPDATE gt1 SET a=22 WHERE c=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:228
UPDATE gt1 SET a=23 WHERE d=15;
--#
-- source: suite/group_replication/t/gr_generated_column.test:229
UPDATE gt1 SET a=24 WHERE a=4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:230
DELETE FROM gt1 WHERE a=5;
--#
-- source: suite/group_replication/t/gr_generated_column.test:231
DELETE FROM gt1 WHERE b=24;
--#
-- source: suite/group_replication/t/gr_generated_column.test:232
DELETE FROM gt1 WHERE c=24;
--#
-- source: suite/group_replication/t/gr_generated_column.test:233
DELETE FROM gt1 WHERE d=33;
--#
-- source: suite/group_replication/t/gr_generated_column.test:242
DROP TABLE st1,st2,st3,st4;
--#
-- source: suite/group_replication/t/gr_generated_column.test:243
DROP TABLE vt1,vt2,vt3;
--#
-- source: suite/group_replication/t/gr_generated_column.test:244
DROP TABLE gt1;
--#
-- source: suite/group_replication/t/gr_gno_exhausted.test:46
call mtr.add_suppression("Impossible to generate Global Transaction Identifier: the integer component reached the maximal value. Restart the group with a new group_replication_group_name.");
--#
-- source: suite/group_replication/t/gr_gno_exhausted.test:51
call mtr.add_suppression("The member is leaving a group without being on one.");
--#
-- source: suite/group_replication/t/gr_gno_exhausted.test:53
call mtr.add_suppression("Unable to ensure the execution of group transactions received during recovery.");
--#
-- source: suite/group_replication/t/gr_gno_exhausted.test:57
call mtr.add_suppression("The integer component of the GTID number is high.");
--#
-- source: suite/group_replication/t/gr_gno_exhausted.test:68
call mtr.add_suppression("All donors left. Aborting group replication incremental recovery.");
--#
-- source: suite/group_replication/t/gr_gno_exhausted_no_vcle.test:93
INSERT INTO t1 values(0);
--#
-- source: suite/group_replication/t/gr_group_consistency_privilege.test:32
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO 'group_rpl_user';
--#
-- source: suite/group_replication/t/gr_group_consistency_privilege.test:53
SET @@SESSION.group_replication_consistency= BEFORE_ON_PRIMARY_FAILOVER;
--#
-- source: suite/group_replication/t/gr_group_consistency_privilege.test:61
GRANT GROUP_REPLICATION_ADMIN ON *.* TO 'group_rpl_user';
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:29
SET SESSION group_replication_consistency= OFF;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:35
SET SESSION group_replication_consistency= "";
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:41
SET SESSION group_replication_consistency= "E";
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:47
SET SESSION group_replication_consistency= -1;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:53
SET SESSION group_replication_consistency= 5;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:59
SET SESSION group_replication_consistency= 1.0;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:65
SET SESSION group_replication_consistency= NULL;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:71
SET SESSION group_replication_consistency= 1;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:73
SET SESSION group_replication_consistency= 0;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:75
SET SESSION group_replication_consistency= DEFAULT;
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:77
SET SESSION group_replication_consistency= "BEFORE_ON_PRIMARY_FAILOVER";
--#
-- source: suite/group_replication/t/gr_group_consistency_variable.test:79
SET SESSION group_replication_consistency= "EVENTUAL";
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:34
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:38
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_group_member_info_psi_memory.test:69
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/group_member_info';
--#
-- source: suite/group_replication/t/gr_group_name_validation_on_boot.test:26
call mtr.add_suppression("is not a valid UUID");
--#
-- source: suite/group_replication/t/gr_group_name_validation_on_boot.test:27
call mtr.add_suppression("'group_replication' init function returned error");
--#
-- source: suite/group_replication/t/gr_group_operation_killed_after_sent_to_group.test:89
SET DEBUG_SYNC= 'now SIGNAL signal.action_continue';
--#
-- source: suite/group_replication/t/gr_group_operation_killed_before_sent_to_group.test:36
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. Thread was killed, action will be terminated.");
--#
-- source: suite/group_replication/t/gr_group_operations_name_logging.test:31
call mtr.add_suppression("A member is joining the group while a group configuration operation 'Change to single primary mode' is running*");
--#
-- source: suite/group_replication/t/gr_group_operations_name_logging.test:32
call mtr.add_suppression("Can't start SQL THREAD for channel 'ch1' when group replication is running a group configuration operation 'Change to single primary mode'*");
--#
-- source: suite/group_replication/t/gr_group_operations_name_logging.test:33
call mtr.add_suppression("Can't start IO THREAD for channel 'ch1' when group replication is running a group configuration operation 'Change to single primary mode'*");
--#
-- source: suite/group_replication/t/gr_group_operations_name_logging.test:52
call mtr.add_suppression("A member cannot join the group while a group configuration operation 'Change to single primary mode' is running initiated by *");
--#
-- source: suite/group_replication/t/gr_group_operations_name_logging.test:112
SET DEBUG_SYNC= "now SIGNAL signal.action_stop_continue";
--#
-- source: suite/group_replication/t/gr_gtid_assignment_block_size.test:25
SET @group_replication_gtid_assignment_block_size_save= @@GLOBAL.group_replication_gtid_assignment_block_size;
--#
-- source: suite/group_replication/t/gr_gtid_assignment_blocks_gaps_in_the_beginning.test:71
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT NOT NULL);
--#
-- source: suite/group_replication/t/gr_gtid_next_conflict.test:27
call mtr.add_suppression("The requested GTID .* was already used, the transaction will rollback");
--#
-- source: suite/group_replication/t/gr_gtid_next_conflict.test:54
set GTID_NEXT='c3b5927f-2a51-11e7-94b3-0010e0734796:2';
--#
-- source: suite/group_replication/t/gr_gtid_next_conflict.test:79
set GTID_NEXT='automatic';
--#
-- source: suite/group_replication/t/gr_gtid_next_tag_minimal.test:47
SET GTID_NEXT='AUTOMATIC:aa';
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:21
CREATE TABLE t1 ( c1 int PRIMARY KEY )
                 CHARSET=utf8mb4
                 PARTITION BY HASH(c1)
                 PARTITIONS 3;
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:38
INSERT INTO t1 values (1),(5),(11),(18),(20),(100),(33);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:42
INSERT INTO t2 values (1),(5),(11),(18),(20),(100);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:50
INSERT INTO t1 VALUES (15);
--#
-- source: suite/group_replication/t/gr_hash_partition_tables.test:54
DELETE FROM t2 WHERE c1= 100;
--#
-- source: suite/group_replication/t/gr_high_prio_trx.test:47
SET DEBUG_SYNC='ha_innobase_end_statement WAIT_FOR waiting1';
--#
-- source: suite/group_replication/t/gr_high_prio_trx.test:62
UPDATE t1 SET c1=1 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_high_prio_trx.test:75
SET DEBUG_SYNC='now SIGNAL waiting1';
--#
-- source: suite/group_replication/t/gr_huge_write_set.test:27
CREATE TABLE t1(id INT PRIMARY KEY, balance INT);
--#
-- source: suite/group_replication/t/gr_immediate_commit_timestamp.test:66
CREATE TABLE test.t2 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_immediate_commit_timestamp.test:226
STOP REPLICA FOR CHANNEL 'ch1_3';
--#
-- source: suite/group_replication/t/gr_immediate_commit_timestamp.test:237
STOP REPLICA FOR CHANNEL 'ch4_1';
--#
-- source: suite/group_replication/t/gr_implicit_commit.test:31
CREATE TABLE t1(a INT, b INT) engine=memory;
--#
-- source: suite/group_replication/t/gr_incorrect_group_name_join.test:22
call mtr.add_suppression("The request to add .*:[0-9]* to the group has been rejected because it is aimed at another group");
--#
-- source: suite/group_replication/t/gr_incorrect_group_name_join.test:23
call mtr.add_suppression("The request to remove .*:[0-9]* from the group has been rejected because it is aimed at another group");
--#
-- source: suite/group_replication/t/gr_inject_join_error.test:19
call mtr.add_suppression("Error. Leaving a group without being on one.");
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:28
CREATE TABLE t1 (i int PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:31
call mtr.add_suppression("Unable to add gtid information to the group_gtid_executed set when gtid was provided for local transactions");
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:39
call mtr.add_suppression("Error when trying to unblock non certified or consistent transactions. Check for consistency errors when restarting the service");
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:40
call mtr.add_suppression("Error while waiting for conflict detection procedure to finish on session.*");
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_local_gtid.test:42
call mtr.add_suppression("Error when trying to unblock non certified transactions.*");
--#
-- source: suite/group_replication/t/gr_inject_pipeline_error_remote_gtid.test:35
call mtr.add_suppression("Unable to add gtid information to the group_gtid_executed set when gtid was provided for remote transactions");
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:56
SHOW GLOBAL STATUS LIKE 'innodb_redo_log_enabled';
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:58
CREATE TABLE test.tab ( c1 int primary key, c2 TEXT);
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:59
INSERT INTO test.tab VALUES(1, 'Test wl#5655');
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:61
SELECT @@innodb_doublewrite_dir;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:63
SELECT @@innodb_doublewrite_files;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:65
SELECT @@innodb_doublewrite_pages;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:67
SELECT @@innodb_doublewrite_batch_size;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:112
SELECT * FROM test.tab;
--#
-- source: suite/group_replication/t/gr_innodb_doublewrite_dir.test:182
DROP TABLE test.tab;
--#
-- source: suite/group_replication/t/gr_innodb_unknown_dir.test:13
call mtr.add_suppression("Cannot create a tablespace for table .* because the directory is not a valid location. The DATA DIRECTORY location must be in a known directory");
--#
-- source: suite/group_replication/t/gr_innodb_unknown_dir.test:14
call mtr.add_suppression("Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location must be in a known directory");
--#
-- source: suite/group_replication/t/gr_innodb_unknown_dir.test:45
PARTITION BY HASH(c1) (
         PARTITION p1  DATA DIRECTORY='$UNKNOWN_DIR',
         PARTITION p2  DATA DIRECTORY='$UNKNOWN_DIR',
         PARTITION p3  DATA DIRECTORY='$UNKNOWN_DIR');
--#
-- source: suite/group_replication/t/gr_install_and_reboot_are_safe.test:26
call mtr.add_suppression("Function 'group_replication' already exists");
--#
-- source: suite/group_replication/t/gr_install_and_reboot_are_safe.test:27
call mtr.add_suppression("Couldn't load plugin named 'group_replication' with soname 'group_replication.*'");
--#
-- source: suite/group_replication/t/gr_internal_chunk_memory_release.test:33
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_internal_chunk_memory_release.test:36
INSERT INTO t1 (c2) values (2);
--#
-- source: suite/group_replication/t/gr_invoked_features.test:31
INSERT INTO t11 VALUES (1,1,'1');
--#
-- source: suite/group_replication/t/gr_invoked_features.test:33
INSERT INTO t11 VALUES (2,2,UUID());
--#
-- source: suite/group_replication/t/gr_invoked_features.test:36
INSERT INTO t12 VALUES (1,1,'1');
--#
-- source: suite/group_replication/t/gr_invoked_features.test:38
INSERT INTO t12 VALUES (2,2,UUID());
--#
-- source: suite/group_replication/t/gr_invoked_features.test:44
CREATE VIEW v11 AS SELECT * FROM t11;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:50
CREATE TRIGGER t11_tr1 BEFORE INSERT ON t11 FOR EACH ROW
BEGIN
  INSERT INTO t12 VALUES (NEW.a, NEW.b, NEW.c);
  INSERT INTO t13 VALUES (NEW.a, NEW.b, NEW.c);
END|

DELIMITER ;|

--connection server2

DELIMITER;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:61
CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DISABLE DO
BEGIN
  ALTER EVENT e1 DISABLE;
  CALL p11(10, '');
END|

DELIMITER ;|


--connection server1

DELIMITER;
--#
-- source: suite/group_replication/t/gr_invoked_features.test:74
CREATE FUNCTION f1 (x INT) RETURNS VARCHAR(64)
BEGIN
  IF x > 5 THEN
    RETURN UUID();
  END IF;
  RETURN '';
END|

DELIMITER ;|

--connection server2

DELIMITER;
--#
-- source: suite/group_replication/t/gr_jdv.test:56
INSERT INTO p_dv1 VALUES ('{
    "_id" : 2,
    "f4" : 300,
    "ChildNode" : {
        "f1" : 2,
        "f2" : 300
    }
}');
--#
-- source: suite/group_replication/t/gr_jdv.test:85
SHOW CREATE VIEW p_dv1;
--#
-- source: suite/group_replication/t/gr_jdv.test:127
SELECT * FROM p_dv1 WHERE JSON_EXTRACT(data, "$._id") = 2;
--#
-- source: suite/group_replication/t/gr_jdv.test:155
UPDATE p_dv1 SET data = '
{
"_id": 2,
"ChildNode": {"f1": 2, "f2": 400},
"_metadata": {"etag": "b0cf66f4ef72fc205c0b9b874842a7ca"}
}';
--#
-- source: suite/group_replication/t/gr_jdv.test:186
DELETE FROM p_dv1
WHERE json_value(data, '$._id') = 2;
--#
-- source: suite/group_replication/t/gr_jdv.test:211
DROP VIEW p_dv1;
--#
-- source: suite/group_replication/t/gr_join_with_suspect_member.test:73
call mtr.add_suppression("The member has left the group but the new view will not be installed");
--#
-- source: suite/group_replication/t/gr_json_array_unique_key_conflict.test:42
INSERT INTO t1(c1,data) VALUES (1,'[0,1,2]');
--#
-- source: suite/group_replication/t/gr_json_array_unique_key_conflict.test:43
INSERT INTO t1(c1,data) VALUES (2,'[100,101]');
--#
-- source: suite/group_replication/t/gr_kill_applier_module.test:33
call mtr.add_suppression("Failed to stop the group replication applier thread.");
--#
-- source: suite/group_replication/t/gr_kill_restart.test:35
call mtr.add_suppression("Members removed from the group*");
--#
-- source: suite/group_replication/t/gr_kill_restart.test:36
call mtr.add_suppression("Member with address*");
--#
-- source: suite/group_replication/t/gr_kill_restart.test:37
call mtr.add_suppression("\\[GCS\\]*");
--#
-- source: suite/group_replication/t/gr_kill_restart.test:38
call mtr.add_suppression("The group_replication_group_name option is mandatory");
--#
-- source: suite/group_replication/t/gr_large_view_change_event_size.test:39
SET @start_global_value_s1 = @@global.replica_max_allowed_packet;
--#
-- source: suite/group_replication/t/gr_large_view_change_event_size.test:45
SET @start_global_value_s2 = @@global.replica_max_allowed_packet;
--#
-- source: suite/group_replication/t/gr_large_view_change_event_size.test:75
CREATE TABLE test.mytable (f1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 VARCHAR(100)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_last_conflict_free_empty_after_joining.test:82
SELECT gm.MEMBER_PORT, gms.LAST_CONFLICT_FREE_TRANSACTION
 FROM performance_schema.replication_group_member_stats gms
  JOIN performance_schema.replication_group_members gm
  ON gms.MEMBER_ID=gm.MEMBER_ID
  ORDER BY gm.MEMBER_PORT ASC;
--#
-- source: suite/group_replication/t/gr_last_conflict_free_transaction.test:44
SET GTID_NEXT= "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1";
--#
-- source: suite/group_replication/t/gr_last_conflict_free_transaction.test:46
SET GTID_NEXT= AUTOMATIC;
--#
-- source: suite/group_replication/t/gr_list_partition_tables.test:57
INSERT INTO t1 VALUES (21, 10);
--#
-- source: suite/group_replication/t/gr_list_partition_tables.test:59
DELETE FROM t1 WHERE id= 5;
--#
-- source: suite/group_replication/t/gr_lock_acl_cache_followed_by_view_change_comm_stack_mysql.test:99
call mtr.add_suppression("There was an error when connecting to the donor server. Please check that group_replication_recovery channel credentials.*");
--#
-- source: suite/group_replication/t/gr_lock_acl_cache_followed_by_view_change_comm_stack_mysql.test:199
DROP USER 'user';
--#
-- source: suite/group_replication/t/gr_lower_case_table_names_different.test:53
call mtr.add_suppression("The member is configured with a lower_case_table_names option value .*");
--#
-- source: suite/group_replication/t/gr_lower_case_table_names_different.test:54
call mtr.add_suppression("lower_case_table_names was set to 2, .*");
--#
-- source: suite/group_replication/t/gr_majority_loss_2_to_1.test:49
call mtr.add_suppression("site definition is null");
--#
-- source: suite/group_replication/t/gr_majority_loss_5_to_2_recovery.test:127
call mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Source command COM_REGISTER_REPLICA failed: Access denied for user 'recovery_user'.*");
--#
-- source: suite/group_replication/t/gr_majority_loss_5_to_2_recovery.test:128
call mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Source command COM_REGISTER_REPLICA failed: failed registering on source, reconnecting to try again.*");
--#
-- source: suite/group_replication/t/gr_majority_loss_5_to_2_recovery.test:134
SET @group_replication_recovery_reconnect_interval_saved= @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_majority_loss_restored_after_timeout.test:82
call mtr.add_suppression("Member was expelled from the group due to network failures, changing member status to ERROR");
--#
-- source: suite/group_replication/t/gr_majority_loss_restored_after_timeout.test:85
call mtr.add_suppression("\\[GCS\\] Unable to resolve peer address.*");
--#
-- source: suite/group_replication/t/gr_max_group_size.test:33
call mtr.add_suppression("The START GROUP_REPLICATION command failed since the group already has 9 members");
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:25
call mtr.add_suppression("Failed to gather the set of items written during the execution of the current transaction on session*");
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:27
call mtr.add_suppression("Error sending sync before execution message from session*");
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:28
call mtr.add_suppression('Generate write identification hash failed as the client session was killed');
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:29
call mtr.add_suppression('Generate gcs messsage failed as the client session was killed');
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:30
call mtr.add_suppression('Generate transaction message failed as the client session was killed');
--#
-- source: suite/group_replication/t/gr_mem_cnt_sql_keys.test:38
CREATE TABLE t1(f0 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_member_actions_8026_newer_version_join.test:30
DELETE FROM mysql.replication_group_member_actions WHERE name="mysql_start_failover_channels_if_primary";
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:41
SELECT group_replication_enable_member_action();
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:44
SELECT group_replication_disable_member_action();
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:47
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:50
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:53
SELECT group_replication_enable_member_action(42, "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:56
SELECT group_replication_disable_member_action(42, "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:59
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:62
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", 42);
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:88
SELECT group_replication_enable_member_action("buh", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:91
SELECT group_replication_disable_member_action("buh", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:101
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "COFFEE");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_1.test:104
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", "COFFEE");
--#
-- source: suite/group_replication/t/gr_member_actions_enable_disable_errors_2.test:42
call mtr.add_suppression("Unable to update the member actions configuration with the one sent by the primary. Please check the tables 'mysql.replication_group_member_actions' and 'mysql.replication_group_configuration_version'.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_handling.test:21
call mtr.add_suppression("Unable to disable super read only flag. Try to disable it manually");
--#
-- source: suite/group_replication/t/gr_member_actions_error_handling.test:22
call mtr.add_suppression("The member action \"mysql_disable_super_read_only_if_primary\" for event \"AFTER_PRIMARY_ELECTION\" with priority \"1\" failed, this error is ignored as instructed. Please check previous messages in the error log for hints about*");
--#
-- source: suite/group_replication/t/gr_member_actions_error_handling.test:23
call mtr.add_suppression("The member action \"mysql_disable_super_read_only_if_primary\" for event \"AFTER_PRIMARY_ELECTION\" with priority \"1\" failed. Please check previous messages in the error log for hints about what could have caused this failure.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_member_join.test:25
call mtr.add_suppression("Unable to read the member actions configuration during group membership change. Please check the tables 'mysql.replication_group_member_actions' and 'mysql.replication_group_configuration_version'.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_member_join.test:26
call mtr.add_suppression("Unable to read the replication failover channels configuration during group membership change. Please check the tables .*");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_member_join.test:32
call mtr.add_suppression("Unable to parse the member actions configuration sent by the group on member join.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_member_join.test:33
call mtr.add_suppression("The group members were unable to send their member actions configuration. Please check the tables 'mysql.replication_group_member_actions' and 'mysql.replication_group_configuration_version' on all members.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_member_join.test:34
call mtr.add_suppression("Unable to parse the replication failover channels configuration sent by the group on member join.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_mpm_to_spm.test:20
call mtr.add_suppression("There was an issue on the primary election process: Unable to read the member actions configuration during group change from multi to single-primary mode. Please check the tables*");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_mpm_to_spm.test:21
call mtr.add_suppression("A configuration change was killed in this member. The member will now leave the group as its configuration may have diverged.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_read_on_mpm_to_spm.test:25
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. A critical error occurred during the local execution of this action. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_update_on_member_join.test:23
call mtr.add_suppression("Unable to update the member actions configuration on member join. Please check the tables 'mysql.replication_group_member_actions' and 'mysql.replication_group_configuration_version'.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_update_on_member_join_lower_version_group.test:28
call mtr.add_suppression("This member joined a group on which all members do not support member actions, as such it did reset its member configuration to the default one.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_update_on_member_join_lower_version_group.test:29
call mtr.add_suppression("Unable to reset to member actions default configuration on member join. Please check the tables 'mysql.replication_group_member_actions' and 'mysql.replication_group_configuration_version'.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_update_on_member_join_lower_version_group.test:30
call mtr.add_suppression("This member joined a group on which all members do not support replication failover channels integration on Group Replication, as such it did reset its replication failover channels configuration to the default one.");
--#
-- source: suite/group_replication/t/gr_member_actions_error_on_update_on_member_join_lower_version_group.test:31
call mtr.add_suppression("Unable to reset to replication failover channels default configuration on member join. Please check the tables .*");
--#
-- source: suite/group_replication/t/gr_member_actions_reset.test:109
SELECT group_replication_reset_member_actions(1);
--#
-- source: suite/group_replication/t/gr_member_actions_reset.test:112
SELECT group_replication_reset_member_actions("foo");
--#
-- source: suite/group_replication/t/gr_member_actions_udf_user_privilege.test:55
GRANT SELECT ON performance_schema.* TO 'group_rpl_user';
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:87
call mtr.add_suppression("Plugin group_replication reported: 'Failed to establish an internal server connection to execute plugin operations'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:88
call mtr.add_suppression("Plugin group_replication reported: 'Error when extracting information for group change. Operations and checks made to group joiners may be incomplete.'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:90
call mtr.add_suppression("Plugin group_replication reported: 'The applier thread execution was aborted. Unable to process more transactions, this member will now leave the group.'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:91
call mtr.add_suppression("Plugin group_replication reported: 'Fatal error during execution on the Applier process of Group Replication. The server will now leave the group.'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:92
call mtr.add_suppression("Plugin group_replication reported: 'The server was automatically set into read only mode after an error was detected.'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:93
call mtr.add_suppression("Plugin group_replication reported: 'Skipping leave operation: concurrent attempt to leave the group is on-going.'");
--#
-- source: suite/group_replication/t/gr_member_expel_during_shutdown.test:95
call mtr.add_suppression("Plugin group_replication reported: 'Failed to stop the group replication applier thread.");
--#
-- source: suite/group_replication/t/gr_member_join_with_inbound_channel_error.test:120
Replica SQL for channel 'ch1': Worker .* failed executing transaction '.*' at source log .* Could not execute Write_rows event on table test.t1
Replica SQL for channel 'ch1': ... The replica coordinator and worker threads are stopped, possibly leaving data in inconsistent state.
Plugin group_replication reported: 'The requested GTID '.*' was already used, the transaction will rollback.*'
;
--#
-- source: suite/group_replication/t/gr_member_join_with_inbound_channel_error.test:261
DELETE FROM t1 WHERE c1 = 1;
--#
-- source: suite/group_replication/t/gr_message_cache_size_min.test:63
UPDATE t1 SET c2 = NULL;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:83
CREATE user 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:84
grant ALL on *.* to 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:86
revoke SUPER, SYSTEM_VARIABLES_ADMIN on *.* from 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:95
grant SYSTEM_VARIABLES_ADMIN on *.* to 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:104
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_cache_size_options.test:105
DROP USER 'group_rpl_user'@localhost;
--#
-- source: suite/group_replication/t/gr_message_service.test:46
SELECT group_replication_service_message_send("tag", "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service.test:55
SELECT group_replication_service_message_send("tag", "Server1 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_invalid_tag.test:46
SELECT group_replication_service_message_send("", "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_invalid_tag.test:49
SELECT group_replication_service_message_send(NULL, "Server2 sent a message");
--#
-- source: suite/group_replication/t/gr_message_service_queue_messages.test:128
SET DEBUG_SYNC= "now SIGNAL signal.notification_continue";
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:43
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:48
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:70
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_message_service_dispatcher_before_pop_reached";
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:77
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_message_service_dispatcher_before_pop_continue";
--#
-- source: suite/group_replication/t/gr_message_service_queue_psi_memory.test:99
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_queue';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:43
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:48
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:71
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_message_service_hold_messages_reached";
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:80
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_message_service_delete_messages_reached";
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:87
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_message_service_delete_messages_continue";
--#
-- source: suite/group_replication/t/gr_message_service_received_message_psi_memory.test:109
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/message_service_received_message';
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:87
SELECT group_replication_service_message_send("tag", "Server1 sent a message when OFFLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:95
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was OFFLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:119
SELECT group_replication_service_message_send("tag", "Server1 sent a message when RECOVERING");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:127
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was RECOVERING");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:155
SELECT group_replication_service_message_send("tag", "Server1 sent a message when ONLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:163
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was ONLINE");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:175
INSERT INTO test.t1 (a, b) VALUES (1, 1);
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:200
SELECT group_replication_service_message_send("tag", "Server1 sent a message when ERROR");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:208
SELECT group_replication_service_message_send("tag", "Server2 sent a message when server1 was ERROR");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:260
SELECT group_replication_service_message_send("tag", "Server1 sent a message without QUORUM");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:279
INSERT INTO test.t1 (a, b) VALUES (3, 3);
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:376
call mtr.add_suppression("Could not execute Write_rows event on table test.t1; Duplicate entry '1'.*");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:382
call mtr.add_suppression("Plugin group_replication reported: '\\[GCS\\] Timeout while waiting for the group communication engine to exit!'");
--#
-- source: suite/group_replication/t/gr_message_service_server_status.test:383
call mtr.add_suppression("Plugin group_replication reported: '\\[GCS\\] The member has failed to gracefully leave the group.'");
--#
-- source: suite/group_replication/t/gr_message_service_stop_uninstall_gr.test:89
SELECT group_replication_service_message_send("tag", "Server1 sent another message");
--#
-- source: suite/group_replication/t/gr_message_service_stop_uninstall_gr.test:98
SELECT group_replication_service_message_send("tag", "Server2 sent another message");
--#
-- source: suite/group_replication/t/gr_metrics.test:30
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_%';
--#
-- source: suite/group_replication/t/gr_metrics.test:74
SET @@SESSION.group_replication_consistency= default;
--#
-- source: suite/group_replication/t/gr_metrics.test:213
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr\_data\_messages\_sent\_count' OR VARIABLE_NAME LIKE 'Gr\_transactions\_consistency\_%\_count';
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:24
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t1(c1));
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:25
CREATE TABLE t3 (c1 INT PRIMARY KEY, c2 INT, FOREIGN KEY (c2) REFERENCES t2(c1));
--#
-- source: suite/group_replication/t/gr_multi_level_foreign_key.test:26
INSERT INTO t1 VALUES (1), (3);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:52
CREATE TABLE t2 (b INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:53
CREATE TABLE t3 (c1 INT, c2 INT UNIQUE KEY, PRIMARY KEY(c1, c2), FOREIGN KEY(c1) REFERENCES t1(a), FOREIGN KEY(c2) REFERENCES t2(b));
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:68
INSERT INTO t3 values(1,5);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:86
UPDATE t1 SET a=2 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:147
INSERT INTO t3 values(6,8);
--#
-- source: suite/group_replication/t/gr_multi_primary_foreign_key_conflict.test:165
UPDATE t1 SET a=9 WHERE a=7;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:52
CREATE TABLE t1(a INT, b INT, PRIMARY KEY(a, b));
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:66
UPDATE t1 SET a=3 AND b=5 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_conflict.test:84
UPDATE t1 SET a=4 AND b=5 WHERE b=2;
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:50
CREATE TABLE t1(a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(a(4), b));
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:63
INSERT INTO t1 VALUES ('aaaazzzz', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:81
INSERT INTO t1 VALUES ('aaaaxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:136
INSERT INTO t1 VALUES ('ccccxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict.test:154
INSERT INTO t1 VALUES ('ddddxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_key_part_conflict_cross_version.test:83
SET @debug_save2= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_conflict.test:52
CREATE TABLE t1 (a INT, d INT, b INT UNIQUE KEY, c INT UNIQUE KEY, PRIMARY KEY(a, d));
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_conflict.test:66
UPDATE t1 SET a=5 AND d=6 WHERE c=4;
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_conflict.test:84
UPDATE t1 SET b=6 WHERE c=4;
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_part_conflict.test:50
CREATE TABLE t1(p INT, a VARCHAR(64), b VARCHAR(64), PRIMARY KEY(p), UNIQUE KEY(a(4), b));
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_part_conflict.test:154
INSERT INTO t1 VALUES (3, 'ddddxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_primary_unique_key_part_conflict_cross_version.test:137
INSERT INTO t1 VALUES (2, 'ccccxxxx', 'bbbbxxxx');
--#
-- source: suite/group_replication/t/gr_multi_unique_key_conflict.test:50
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT NOT NULL, c3 INT NOT NULL, UNIQUE KEY (c2, c3));
--#
-- source: suite/group_replication/t/gr_multi_unique_key_conflict.test:63
INSERT INTO t1 VALUES(1, 2, 3);
--#
-- source: suite/group_replication/t/gr_multi_unique_key_conflict.test:81
INSERT INTO t1 VALUES(4, 2, 3);
--#
-- source: suite/group_replication/t/gr_multi_unique_key_conflict.test:136
INSERT INTO t1 VALUES(5, 6, 7);
--#
-- source: suite/group_replication/t/gr_multi_unique_key_conflict.test:154
INSERT INTO t1 VALUES(7, 6, 8);
--#
-- source: suite/group_replication/t/gr_multiple_groups_with_same_name.test:26
SELECT CHANNEL_NAME, MEMBER_STATE, COUNT(*) AS COUNT from performance_schema.replication_group_members GROUP BY CHANNEL_NAME, MEMBER_STATE;
--#
-- source: suite/group_replication/t/gr_multiple_starts_after_clone.test:214
call mtr.add_suppression("Due to the number of missing transactions being higher than the configured threshold of*");
--#
-- source: suite/group_replication/t/gr_multiple_starts_after_clone.test:217
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Relay log read failure: Could not parse relay log event entry.*");
--#
-- source: suite/group_replication/t/gr_multiple_version_members.test:56
SET @debug_saved_s1= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_multiple_version_members.test:76
SET @debug_saved_s2= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_multiple_version_members.test:134
SET @debug_saved_s4= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_mysql_thread_queued_task_psi_memory.test:49
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_mysql_thread_dispatcher_before_pop_reached";
--#
-- source: suite/group_replication/t/gr_mysql_thread_queued_task_psi_memory.test:56
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_mysql_thread_dispatcher_before_pop_continue";
--#
-- source: suite/group_replication/t/gr_mysql_thread_queued_task_psi_memory.test:75
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/mysql_thread_queued_task';
--#
-- source: suite/group_replication/t/gr_mysql_thread_queued_task_psi_memory.test:79
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/mysql_thread_queued_task';
--#
-- source: suite/group_replication/t/gr_network_partition_handling.test:190
call mtr.add_suppression("'This member could not reach a majority of the members for more than.*");
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:28
CREATE TABLE test.tmp_user AS SELECT * FROM mysql.user;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:29
INSERT INTO tmp_user SELECT * FROM mysql.user;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:31
CREATE TABLE tmp_global_grants AS SELECT * FROM mysql.global_grants;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:32
INSERT INTO tmp_global_grants SELECT * FROM mysql.global_grants;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:34
DROP USER "mysql.session"@"localhost";
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:79
INSERT IGNORE INTO mysql.user SELECT * FROM tmp_user;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:83
INSERT IGNORE INTO mysql.global_grants SELECT * FROM tmp_global_grants;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:84
DROP TABLE tmp_global_grants;
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:89
INSERT IGNORE INTO mysql.db VALUES ('localhost', 'performance_schema', 'mysql.session','Y','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N','N');
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:99
call mtr.add_suppression("There was an error when trying to access the server with user: mysql.session.*");
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:101
call mtr.add_suppression("It was not possible to establish a connection to server SQL service");
--#
-- source: suite/group_replication/t/gr_no_user_start_failure.test:102
call mtr.add_suppression("On plugin shutdown it was not possible to reset the server read mode settings.");
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:68
CREATE TABLE test.gms_listener_example(log_message TEXT);
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:159
call mtr.add_suppression("Table 'tab1' already exists");
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:160
call mtr.add_suppression("The applier thread execution was aborted. Unable to process more transactions, this member will now leave the group");
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:168
CREATE TABLE test.tab1 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:206
DROP TABLE test.tab1;
--#
-- source: suite/group_replication/t/gr_notifications_join_leave.test:236
DROP TABLE gms_listener_example;
--#
-- source: suite/group_replication/t/gr_notifications_mode_change.test:169
DROP TABLE test.gms_listener_example;
--#
-- source: suite/group_replication/t/gr_notifications_quorum.test:76
call mtr.add_suppression("Timeout while waiting for the group communication");
--#
-- source: suite/group_replication/t/gr_notifications_quorum.test:158
TRUNCATE gms_listener_example;
--#
-- source: suite/group_replication/t/gr_nullable_unique_key_conflict.test:41
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT UNIQUE KEY);
--#
-- source: suite/group_replication/t/gr_nullable_unique_key_conflict.test:117
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, c3 INT, UNIQUE KEY(c2,c3));
--#
-- source: suite/group_replication/t/gr_nullable_unique_key_conflict.test:206
RENAME TABLE t2 TO t4;
--#
-- source: suite/group_replication/t/gr_operation_ignore_super_read_only.test:39
SET @saved_value_super= @@GLOBAL.super_read_only;
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes.test:144
UPDATE t1 SET c1=5 WHERE c1=4;
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes.test:160
UPDATE t1 SET c1=7 WHERE c1=6;
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_commit_order.test:42
call mtr.add_suppression("Plugin group_replication reported: 'Group contains 3 members which is greater than group_replication_auto_increment_increment value of 1. This can lead to a higher transactional abort rate.");
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_commit_order.test:48
call mtr.add_suppression("Plugin group_replication reported: 'Group contains 2 members which is greater than group_replication_auto_increment_increment value of 1. This can lead to a higher transactional abort rate.");
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_commit_order.test:56
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_empty_transactions.test:27
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:foo:1';
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_empty_transactions.test:34
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:2';
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_empty_transactions.test:45
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:3';
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_empty_transactions.test:56
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:4';
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_empty_transactions.test:63
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:5';
--#
-- source: suite/group_replication/t/gr_parallel_applier_indexes_filtered_transactions.test:63
CREATE TABLE t0 (c1 INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_parallel_applier_sequential_indexes.test:40
CREATE USER user@nohost1;
--#
-- source: suite/group_replication/t/gr_parallel_applier_sequential_indexes.test:94
DROP USER user@nohost1;
--#
-- source: suite/group_replication/t/gr_parallel_inserts_same_server.test:19
CREATE TABLE t1 (a INT AUTO_INCREMENT, PRIMARY KEY (a), b int) engine=InnoDB;
--#
-- source: suite/group_replication/t/gr_parallel_start_stop.test:47
SET DEBUG_SYNC='now wait_for signal.start_waiting';
--#
-- source: suite/group_replication/t/gr_parallel_start_stop.test:55
SET DEBUG_SYNC='now signal signal.start_continue';
--#
-- source: suite/group_replication/t/gr_parallel_start_stop.test:75
SET DEBUG_SYNC='now wait_for signal.stopping_before_leave_the_group';
--#
-- source: suite/group_replication/t/gr_parallel_start_stop.test:84
SET DEBUG_SYNC='now signal signal.resume_stop_before_leave_the_group';
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:37
SET @saved_group_replication_group_seeds = @@GLOBAL.group_replication_group_seeds;
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:38
SET @saved_group_replication_local_address = @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:111
SET @saved_group_replication_recovery_reconnect_interval = @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:112
SET @saved_gr_recovery_retry_count = @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:179
call mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Fatal error: Invalid .* username when attempting to connect to the source server.*");
--#
-- source: suite/group_replication/t/gr_parallel_start_uninstall.test:190
call mtr.add_suppression("Plugin 'group_replication' has ref_count=1 after deinitialization.");
--#
-- source: suite/group_replication/t/gr_parallel_stop_dml.test:27
call mtr.add_suppression("Transaction cannot be executed while Group Replication is stopping.");
--#
-- source: suite/group_replication/t/gr_parallel_stop_dml.test:57
SET DEBUG_SYNC= "now SIGNAL signal.termination_continue";
--#
-- source: suite/group_replication/t/gr_parallel_update_same_server.test:40
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_parallel_update_same_server.test:41
INSERT INTO t1 (c1,c2) VALUES (0,0);
--#
-- source: suite/group_replication/t/gr_partial_trx_in_applier_relay_log.test:52
call mtr.add_suppression("Fatal error during execution on the Applier process of Group Replication.");
--#
-- source: suite/group_replication/t/gr_partial_trx_in_applier_relay_log.test:56
call mtr.add_suppression("The replica coordinator and worker threads are stopped");
--#
-- source: suite/group_replication/t/gr_partial_trx_in_applier_relay_log.test:74
INSERT INTO t1 values (12);
--#
-- source: suite/group_replication/t/gr_partial_trx_in_applier_relay_log.test:105
INSERT INTO t1 values (13);
--#
-- source: suite/group_replication/t/gr_perfschema_group_communication_information.test:157
SELECT group_replication_set_communication_protocol("8.0.21");
--#
-- source: suite/group_replication/t/gr_perfschema_group_member_stats.test:133
call mtr.add_suppression("The requested GTID 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa:1' was already used, the transaction will rollback");
--#
-- source: suite/group_replication/t/gr_perfschema_group_member_stats_bad_alloc.test:44
SET SESSION DEBUG='+d,flow_control_simulate_bad_alloc_exception';
--#
-- source: suite/group_replication/t/gr_perfschema_group_member_stats_bad_alloc.test:53
SELECT COUNT(*) from performance_schema.replication_group_member_stats;
--#
-- source: suite/group_replication/t/gr_perfschema_group_member_stats_bad_alloc.test:58
SET SESSION DEBUG='-d,flow_control_simulate_bad_alloc_exception';
--#
-- source: suite/group_replication/t/gr_perfschema_group_members_number.test:95
SELECT CHANNEL_NAME, MEMBER_ID, MEMBER_HOST, MEMBER_PORT, MEMBER_STATE FROM performance_schema.replication_group_members;
--#
-- source: suite/group_replication/t/gr_persist_only_variables.test:38
CREATE TABLE grvars (id INT PRIMARY KEY AUTO_INCREMENT, varname VARCHAR(64), varvalue VARCHAR(256));
--#
-- source: suite/group_replication/t/gr_persist_only_variables.test:39
INSERT INTO grvars (varname, varvalue)
 SELECT * FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE 'group_replication%'
 AND VARIABLE_NAME NOT LIKE 'group_replication_force_members'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_persist_only_variables.test:127
DROP TABLE grvars;
--#
-- source: suite/group_replication/t/gr_persist_variables.test:39
INSERT INTO grvars (varname, varvalue)
 SELECT * FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE '%group_replication%'
 AND VARIABLE_NAME NOT LIKE 'group_replication_force_members'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_persisted_variables_without_plugin.test:47
call mtr.add_suppression("unknown variable 'loose_group_replication");
--#
-- source: suite/group_replication/t/gr_pipeline_applier_error.test:32
call mtr.add_suppression("Failed to fetch transaction data containing required transaction info for applier");
--#
-- source: suite/group_replication/t/gr_poll_spin_loops.test:16
SET @group_replication_poll_spin_loops_save= @@GLOBAL.group_replication_poll_spin_loops;
--#
-- source: suite/group_replication/t/gr_poll_spin_loops.test:51
SELECT @@GLOBAL.group_replication_poll_spin_loops IN (4294967296,4294967295);
--#
-- source: suite/group_replication/t/gr_poll_spin_loops.test:56
SELECT @@GLOBAL.group_replication_poll_spin_loops IN (12345678901,4294967295);
--#
-- source: suite/group_replication/t/gr_preemptive_garbage_collection_different_value.test:25
SET @group_replication_preemptive_garbage_collection_saved= @@GLOBAL.group_replication_preemptive_garbage_collection;
--#
-- source: suite/group_replication/t/gr_preemptive_garbage_collection_different_value.test:41
call mtr.add_suppression("The member is configured with a group_replication_preemptive_garbage_collection option value '0' different from the group '1'. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_preemptive_garbage_collection_rows_threshold_mpm.test:39
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY AUTO_INCREMENT);
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:26
PREPARE stmt1 FROM "CREATE TABLE t1 (a INT PRIMARY KEY)";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:29
PREPARE stmt2 FROM "INSERT INTO t1(a) value (?)";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:31
SET @val=1;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:32
EXECUTE stmt2 USING @val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:33
SET @val=2;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:35
SET @val=3;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:38
PREPARE stmt3 FROM "SELECT * FROM t1 WHERE a>?";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:39
SET @val=0;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:40
EXECUTE stmt3 USING @val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:61
PREPARE stmt4 FROM "INSERT INTO t1(a) value (?)";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:63
SET @val=4;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:64
EXECUTE stmt4 USING @val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:65
SET @val=5;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:67
SET @val=6;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:73
PREPARE stmt5 FROM "UPDATE t1 SET a=a+?";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:74
SET @val=10;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:75
EXECUTE stmt5 USING@val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:77
PREPARE stmt FROM "UPDATE t1 SET a=11 WHERE a=?";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:78
SET @val=12;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:80
EXECUTE stmt USING@val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:83
PREPARE stmt6 FROM "DELETE from t1 WHERE a=?";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:84
SET @val=11;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:85
EXECUTE stmt6 USING @val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:89
PREPARE stmt7 FROM "SELECT * FROM t1 WHERE a>?";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:91
EXECUTE stmt7 USING @val;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:109
PREPARE stmt8 FROM "SELECT * FROM t1";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:110
EXECUTE stmt8;
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:115
PREPARE stmt9 FROM "DROP TABLE t1";
--#
-- source: suite/group_replication/t/gr_prepared_statements.test:116
EXECUTE stmt9;
--#
-- source: suite/group_replication/t/gr_prerequisite_variables.test:19
SELECT MEMBER_STATE FROM performance_schema.replication_group_members;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:55
SHOW GLOBAL VARIABLES LIKE 'group_replication_consistency';
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:60
SHOW STATUS;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:64
SHOW ENGINE INNODB STATUS;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:66
SHOW ENGINE INNODB MUTEX;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:72
SHOW CHARACTER SET;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:74
SHOW COLLATION;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:78
SHOW OPEN TABLES;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:88
SHOW ENGINES;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:92
SHOW PROCEDURE STATUS;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:94
SHOW FUNCTION STATUS;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:130
SELECT COUNT(*) from performance_schema.replication_group_members;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:136
SELECT COUNT(*)=0 FROM INFORMATION_SCHEMA.PROCESSLIST WHERE STATE='debug sync point: now';
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_cmd_not_hold.test:141
SELECT COUNT(*)=1 FROM sys.version;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_elected_state_error.test:36
call mtr.add_suppression("The appointed primary for election left the group, this operation will be aborted and if present the old primary member will be re-elected.");
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_elected_state_error.test:52
call mtr.add_suppression("A critical error occurred during the local execution of this action. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_elected_state_error.test:53
call mtr.add_suppression("The member will now leave the group as its configuration may have diverged.");
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_exceed_wait_timeout.test:88
SET @@SESSION.wait_timeout = 5;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_exceed_wait_timeout.test:129
SET @group_replication_consistency_save= @@SESSION.group_replication_consistency;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_exceed_wait_timeout.test:132
SET @@SESSION.group_replication_consistency= @group_replication_consistency_save;
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_hold_from_master.test:88
CREATE TABLE test.t2 (a int primary key);
--#
-- source: suite/group_replication/t/gr_primary_failover_consistency_hold_from_master.test:261
STOP REPLICA FOR CHANNEL 'ch3_2';
--#
-- source: suite/group_replication/t/gr_primary_key_conflict_xa.test:140
XA START 'trx2';
--#
-- source: suite/group_replication/t/gr_primary_key_conflict_xa.test:142
XA END 'trx2';
--#
-- source: suite/group_replication/t/gr_primary_key_conflict_xa.test:179
XA COMMIT 'trx2';
--#
-- source: suite/group_replication/t/gr_primary_key_on_invisible_column_conflict.test:29
CREATE TABLE t1 (c1 INT PRIMARY KEY INVISIBLE, c2 INT);
--#
-- source: suite/group_replication/t/gr_primary_key_on_invisible_column_conflict.test:33
SELECT c1, c2 FROM t1;
--#
-- source: suite/group_replication/t/gr_primary_key_unique_conflict.test:81
call mtr.add_suppression("Table t1_null does not have any PRIMARY KEY. This is not compatible with Group Replication.");
--#
-- source: suite/group_replication/t/gr_primary_key_unique_conflict.test:84
CREATE TABLE t1_null (c1 INT UNIQUE KEY);
--#
-- source: suite/group_replication/t/gr_primary_key_unique_conflict.test:87
INSERT INTO t1_null values (5);
--#
-- source: suite/group_replication/t/gr_primary_key_unique_conflict.test:93
DROP TABLE t1_null;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_01.test:229
call mtr.add_suppression("Could not execute Write_rows event on table test.t1");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_02.test:24
CREATE USER 'group_rpl_user1' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_02.test:26
CREATE USER 'group_rpl_user2' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_02.test:27
GRANT GROUP_REPLICATION_ADMIN ON *.* TO 'group_rpl_user2';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_02.test:80
DROP USER group_rpl_user1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_02.test:81
DROP USER group_rpl_user2;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:84
SELECT group_replication_switch_to_single_primary_mode("not an uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:88
SELECT group_replication_switch_to_single_primary_mode("aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:92
SELECT group_replication_switch_to_single_primary_mode(NULL);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:96
SELECT group_replication_set_as_primary("");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:115
SELECT group_replication_set_as_primary("not an uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:119
SELECT group_replication_set_as_primary("aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:123
SELECT group_replication_set_as_primary(NULL);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:131
SELECT group_replication_set_as_primary();
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:137
SELECT group_replication_switch_to_multi_primary_mode("extra", "arguments");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:141
SELECT group_replication_switch_to_multi_primary_mode("not an uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:145
SELECT group_replication_switch_to_multi_primary_mode("aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:149
SELECT group_replication_switch_to_multi_primary_mode(NULL);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:153
SELECT group_replication_switch_to_multi_primary_mode("");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:157
SELECT group_replication_switch_to_multi_primary_mode("$server1_uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:167
CREATE TABLE test.t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT, b CHAR(36));
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:169
INSERT INTO test.t1 VALUES (1, "Not a valid uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:170
INSERT INTO test.t1 VALUES (2, "aaaaaaaa-bbbb-aaaa-aaaa-aaaaaaaaaaaa");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:171
INSERT INTO test.t1 VALUES (3, NULL);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:172
INSERT INTO test.t1 VALUES (4, "");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:182
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:186
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=2;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:190
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=3;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:194
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=4;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:197
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=5;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:200
SELECT group_replication_switch_to_single_primary_mode(b) FROM test.t1 WHERE a=6;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:205
SELECT group_replication_switch_to_multi_primary_mode(b) FROM test.t1 ORDER BY a LIMIT 1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:212
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:216
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=2;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:220
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=3;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:224
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=4;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:227
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=5;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_03.test:231
SELECT group_replication_set_as_primary(b) FROM test.t1 WHERE a=6;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_06.test:44
CREATE TABLE test.t2 (a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_06.test:132
SET @group_replication_consistency_save2= @@SESSION.group_replication_consistency;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_06.test:137
SET @@SESSION.group_replication_consistency = @group_replication_consistency_save2;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_06.test:163
SET @group_replication_consistency_save2_1= @@SESSION.group_replication_consistency;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_06.test:202
SET @@SESSION.group_replication_consistency = @group_replication_consistency_save2_1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_10.test:35
call mtr.add_suppression("Error while executing a group configuration operation: A member is joining the group, wait for it to be ONLINE.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_10.test:51
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. A member is joining the group.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_11.test:79
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. There is*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_11.test:88
SET DEBUG_SYNC= "now SIGNAL signal.action_continue";
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_11_1.test:110
call mtr.add_suppression("The function 'group_replication_switch_to_multi_primary_mode' failed. There is*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_11_1.test:111
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. There is*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_13.test:80
STOP REPLICA FOR CHANNEL 'ch3_1';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_13.test:84
call mtr.add_suppression("Error while executing a group configuration operation: The requested primary is not valid as a replica channel is running on member*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_13.test:85
call mtr.add_suppression("Error while executing a group configuration operation: There is a replica channel running in the group's current primary member.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_13.test:93
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. The requested primary is not valid as a replica channel is running on member*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_13.test:94
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. There is a replica channel running in the group's current primary member.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_14.test:81
call mtr.add_suppression("Error while executing a group configuration operation: There is more than a member in the group with running replica channels*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_14.test:86
STOP REPLICA FOR CHANNEL 'ch4_2';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_14.test:90
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. There is more than a member in the group with running replica channels*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_16.test:30
call mtr.add_suppression("Can't start IO THREAD for channel 'ch3_1' when group replication is running a group configuration operation 'Change to single primary mode'*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_16.test:32
call mtr.add_suppression("Replica I/O for channel 'ch3_1': Fatal error: Failed to run 'thread_start' hook, Error_code:*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_16.test:33
call mtr.add_suppression("Can't start SQL THREAD for channel 'ch3_1' when group replication is running a group configuration operation 'Change to single primary mode'*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_16.test:35
call mtr.add_suppression("Replica SQL for channel 'ch3_1': Fatal error: Failed to run 'applier_start' hook, Error_code:*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_16.test:80
START REPLICA FOR CHANNEL 'ch3_1';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_26.test:57
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. Primary assigned for election left the group, this operation will be aborted*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_26.test:70
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. Primary assigned for election left the group, this operation will be aborted.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_26.test:122
call mtr.add_suppression("Error while executing a group configuration operation: Primary assigned for election left the group, this operation will be aborted.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_26_1.test:54
call mtr.add_suppression("Error while executing a group configuration operation: This operation was locally aborted and for that reason terminated.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_27_1.test:68
call mtr.add_suppression("Error while executing a group configuration operation: The appointed primary for election left the group, this operation will be aborted.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_28.test:55
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. The appointed primary for election left the group, this operation will be aborted*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_29_1.test:45
call mtr.add_suppression("Error while executing a group configuration operation: This operation was locally aborted and for that reason terminated. However the*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_34.test:54
SET DEBUG_SYNC = "now WAIT_FOR signal.action_stopping";
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_35.test:30
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. This operation was locally killed and for that reason terminated*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_35_1.test:33
call mtr.add_suppression("The function 'group_replication_switch_to_multi_primary_mode' failed. This operation was locally killed and for that reason terminated.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_36.test:40
call mtr.add_suppression("The function 'group_replication_switch_to_multi_primary_mode' failed. Member has left the group. This operation was locally aborted and for that reason terminated.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_37.test:57
call mtr.add_suppression("Error while executing a group configuration operation: This operation ended in error as it was not possible to wait for the execution of the plugin queued transactions. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_41_1.test:127
SET DEBUG_SYNC= "now SIGNAL signal.primary_action_continue";
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_43_1.test:38
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error during a Group Replication configuration change. *");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_43_1.test:39
call mtr.add_suppression("Error while executing a group configuration operation: This operation ended in error as it was not possible to wait for the execution of the plugin queued transactions");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_44_1.test:44
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error during the primary election process:*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_44_1_offline_mode.test:65
SET @saved_member_weight = @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_45.test:84
call mtr.add_suppression("The plugin encountered a critical error and will abort: Cannot enable the super read only mode on a secondary member.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_45.test:87
call mtr.add_suppression("There was an issue on the primary election process.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_45.test:90
call mtr.add_suppression("Error while executing a group configuration operation: This operation was locally aborted and for that reason terminated.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_48.test:57
call mtr.add_suppression("The function 'group_replication_switch_to_multi_primary_mode' failed. A primary election is occurring in the group. Wait for it to end.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:29
CREATE TABLE tp1 (c1 char(10) NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:30
CREATE TABLE tc1 (c1 char(10) NOT NULL PRIMARY KEY,
                  FOREIGN KEY (c1) REFERENCES tp1(c1) ON DELETE CASCADE ON UPDATE RESTRICT);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:48
INSERT INTO tp1 VALUES('a');
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:49
INSERT INTO tp1 VALUES('b');
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:50
INSERT INTO tc1 VALUES('a');
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:51
UPDATE tc1 SET c1 = 'b';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:118
DROP TABLE tc1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_cascade_fk.test:119
DROP TABLE tp1;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_channel_stop_on_error.test:36
call mtr.add_suppression("'There was an issue on the primary election process: Could not wait for the execution of remote transactions. The member will now leave the group.'");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_channel_stop_on_error.test:37
call mtr.add_suppression("'A configuration change was killed in this member. The member will now leave the group as its configuration may have diverged.'");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_channel_stop_on_error.test:38
call mtr.add_suppression("'The server was automatically set into read only mode after an error was detected.'");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_channel_stop_on_error.test:40
call mtr.add_suppression("'Error while executing a group configuration operation: A critical error occurred during the local execution of this action.*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_channel_stop_on_error.test:41
call mtr.add_suppression("'Skipping leave operation: concurrent attempt to leave the group is on-going.'");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:83
call mtr.add_suppression("Error running internal SQL query: SET PERSIST_ONLY group_replication_enforce_update_everywhere_checks = OFF. Internal failure.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:84
call mtr.add_suppression("Internal query: SET PERSIST_ONLY group_replication_enforce_update_everywhere_checks = OFF result in error. Error number: -2");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:87
call mtr.add_suppression("Error running internal SQL query: SET PERSIST_ONLY group_replication_single_primary_mode = ON. Internal failure.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:88
call mtr.add_suppression("Internal query: SET PERSIST_ONLY group_replication_single_primary_mode = ON result in error. Error number: -2");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:89
call mtr.add_suppression("Error running internal SQL query: SELECT @@GLOBAL.super_read_only. Internal failure.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:90
call mtr.add_suppression("Unable to read the server value for the super_read_only variable.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:91
call mtr.add_suppression("The plugin encountered a critical error and will abort: Cannot enable the super read only mode on a secondary member.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:96
call mtr.add_suppression("Error while executing a group configuration operation: Mode switched to single-primary with reported warnings: *");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:100
call mtr.add_suppression("Error while executing a group configuration operation: Mode switched to single-primary successfully. This information is local, the operation coordinator is terminating and no status is known about other members termination.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_shutdown.test:101
call mtr.add_suppression("Error running internal SQL query: SET SESSION group_replication_consistency= EVENTUAL;. Internal failure.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_stop.test:98
call mtr.add_suppression("Error while executing a group configuration operation: This operation was locally aborted and for that reason terminated");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_concurrent_member_stop.test:99
call mtr.add_suppression("Error while executing a group configuration operation: Mode switched to multi-primary successfully. This information is local, the operation coordinator is terminating and no status is known about other members termination.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_invalid_action.test:67
call mtr.add_suppression("On shutdown there was a timeout receiving a view change. This can lead to a possible inconsistent state. Check the log for more details");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_invalid_action.test:69
call mtr.add_suppression("Error while executing a group configuration operation: This member received an unknown action for execution.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_invalid_action.test:70
call mtr.add_suppression("The plugin encountered a critical error and will abort: Fatal error during a Group Replication configuration change. This member received an unknown action for execution.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:44
call mtr.add_suppression("For details please check performance_schema.replication_connection_status table*");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:47
CREATE TABLE test.t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:50
CREATE USER 'recovery_user'@'%' IDENTIFIED BY 'rpl';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:78
GRANT REPLICATION SLAVE ON *.* TO 'recovery_user'@'%';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:107
CHANGE REPLICATION SOURCE TO SOURCE_USER='recovery_user', SOURCE_PASSWORD='rpl' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_joining_during_election.test:203
DROP USER recovery_user;
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_local_election_error.test:39
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. A critical error occurred during the local execution of this action. The member will now leave the group");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_local_election_error.test:40
call mtr.add_suppression("Plugin group_replication reported: 'A configuration change was killed in this member. The member will now leave the group as its configuration may have diverged.'");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_net_partition.test:36
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. Member has left the group. This operation was locally aborted and for that reason terminated.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_return_messages.test:171
SELECT group_replication_set_as_primary("$server2_uuid");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_stress_concurrency.test:64
call mtr.add_suppression("The function 'group_replication_switch_to_multi_primary_mode' failed. There is already a configuration action being proposed locally. Wait for it to finish.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_stress_concurrency.test:65
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. There is already a configuration action being proposed locally. Wait for it to finish.");
--#
-- source: suite/group_replication/t/gr_primary_mode_group_operations_stress_concurrency.test:66
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. There is already a configuration action being proposed locally. Wait for it to finish.");
--#
-- source: suite/group_replication/t/gr_provisioning_logical_backup.test:75
UPDATE t2 SET c1=2 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_provisioning_mysqldump_backup.test:36
CREATE DATABASE db;
--#
-- source: suite/group_replication/t/gr_provisioning_mysqldump_backup.test:37
USE db;
--#
-- source: suite/group_replication/t/gr_provisioning_mysqldump_backup.test:102
DROP DATABASE db;
--#
-- source: suite/group_replication/t/gr_ps_applying_trx_recovery_channel.test:28
SET @replica_parallel_workers_saved= @@GLOBAL.REPLICA_PARALLEL_WORKERS;
--#
-- source: suite/group_replication/t/gr_ps_applying_trx_recovery_channel.test:29
SET @slave_preserver_commit_order_saved= @@GLOBAL.REPLICA_PRESERVE_COMMIT_ORDER;
--#
-- source: suite/group_replication/t/gr_random_password.test:38
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO usr1@localhost;
--#
-- source: suite/group_replication/t/gr_random_password.test:39
GRANT GROUP_REPLICATION_ADMIN ON *.* TO usr1@localhost;
--#
-- source: suite/group_replication/t/gr_random_password.test:40
GRANT REPLICATION_SLAVE_ADMIN ON *.* TO usr1@localhost;
--#
-- source: suite/group_replication/t/gr_random_password.test:58
SELECT user FROM mysql.user WHERE user LIKE '%usr%';
--#
-- source: suite/group_replication/t/gr_random_password.test:66
SET @@SESSION.generated_random_password_length = 30;
--#
-- source: suite/group_replication/t/gr_random_password.test:69
CREATE USER usr2@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/group_replication/t/gr_random_password.test:103
CREATE USER usr3@localhost IDENTIFIED BY RANDOM PASSWORD;
--#
-- source: suite/group_replication/t/gr_random_password.test:133
SET @@SESSION.generated_random_password_length = DEFAULT;
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:36
INSERT INTO t1 VALUES (01, 'test partioning of tables', '2013-03-01');
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:39
INSERT INTO t1 VALUES (10, 'test partioning of tables', '2012-12-10');
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:42
INSERT INTO t1 VALUES (12, 'test partioning of tables', '2011-11-13');
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:45
INSERT INTO t1 VALUES (100, 'test partioning of tables', '2011-10-13');
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:75
DELETE FROM t1 WHERE id=12;
--#
-- source: suite/group_replication/t/gr_range_partition_tables.test:78
INSERT INTO t1 values (7, 'test partioning of tables', '2016-08-15');
--#
-- source: suite/group_replication/t/gr_reach_max_connections_during_start.test:25
call mtr.add_suppression("Failed to establish an internal server connection to execute plugin operations.*");
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:46
SET @transaction_isolation_global_orig = @@global.transaction_isolation;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:48
SET @transaction_isolation_session_orig = @@global.transaction_isolation;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:49
SET SESSION transaction_isolation= 'READ-COMMITTED';
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:63
INSERT INTO t1 VALUES (10),(20);
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:101
UPDATE t1 SET a=3 WHERE a=10;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:102
DELETE FROM t1 where a=20;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:130
UPDATE t1 set a= 30 where a= 3;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:138
UPDATE t1 SET a=10 WHERE a=3;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:191
UPDATE t1 SET a=1 where a=10;
--#
-- source: suite/group_replication/t/gr_read_committed_isolation.test:244
SET SESSION transaction_isolation= @transaction_isolation_session_orig;
--#
-- source: suite/group_replication/t/gr_read_uncommitted_isolation.test:49
SET SESSION transaction_isolation= 'READ-UNCOMMITTED';
--#
-- source: suite/group_replication/t/gr_readmode_on_autostart.test:43
call mtr.add_suppression("Error when activating super_read_only mode on start. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_readmode_on_autostart.test:44
call mtr.add_suppression("Transaction cannot be executed while Group Replication is on ERROR state.*");
--#
-- source: suite/group_replication/t/gr_readmode_on_autostart.test:45
call mtr.add_suppression("Run function 'before_commit' in plugin 'group_replication' failed*");
--#
-- source: suite/group_replication/t/gr_readmode_on_autostart.test:47
call mtr.add_suppression("The group replication user is not present in the server. The user will be recreated, please do not remove it");
--#
-- source: suite/group_replication/t/gr_readmode_on_autostart.test:49
call mtr.add_suppression("On plugin shutdown it was not possible to enable the server read only mode.*");
--#
-- source: suite/group_replication/t/gr_recovery_change_master.test:50
CHANGE REPLICATION SOURCE TO SOURCE_USER='MANISH', SOURCE_PASSWORD='abc_manish_abc', SOURCE_PORT=13000 FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_channel.test:77
SELECT COUNT(*)=1 FROM performance_schema.replication_connection_status where CHANNEL_NAME="group_replication_recovery" and SERVICE_STATE="ON";
--#
-- source: suite/group_replication/t/gr_recovery_channel.test:205
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0 FOR CHANNEL "channel_1";
--#
-- source: suite/group_replication/t/gr_recovery_channel_compression.test:28
call mtr.add_suppression("Invalid compression level found while reading connection metadata repository. Resetting level to default.");
--#
-- source: suite/group_replication/t/gr_recovery_channel_compression.test:29
call mtr.add_suppression("Plugin group_replication reported: 'Error while creating the group replication recovery channel with donor .*");
--#
-- source: suite/group_replication/t/gr_recovery_channel_compression.test:30
call mtr.add_suppression("Plugin group_replication reported: 'Error when configuring the asynchronous recovery channel connection to the donor.");
--#
-- source: suite/group_replication/t/gr_recovery_channel_compression.test:31
call mtr.add_suppression("Plugin group_replication reported: 'Maximum number of retries when trying to connect to a donor reached. Aborting group replication incremental recovery.");
--#
-- source: suite/group_replication/t/gr_recovery_channel_compression.test:32
call mtr.add_suppression("Plugin group_replication reported: 'Fatal error during the incremental recovery process of Group Replication. The server will leave the group.");
--#
-- source: suite/group_replication/t/gr_recovery_clone_activation_threshold.test:35
call mtr.add_suppression("The integer component of the GTID number is high");
--#
-- source: suite/group_replication/t/gr_recovery_clone_activation_threshold.test:60
call mtr.add_suppression("Plugin group_replication reported.*");
--#
-- source: suite/group_replication/t/gr_recovery_completion_mode_failure.test:52
call mtr.add_suppression("It is not possible to ensure the execution of group*");
--#
-- source: suite/group_replication/t/gr_recovery_completion_mode_failure.test:53
call mtr.add_suppression("Unable to ensure the execution of group*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:62
CREATE TABLE lost_test_table (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:65
INSERT INTO lost_test_table VALUES (1);
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:94
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Error 'Table 'lost_test_table'*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:95
call mtr.add_suppression("Replica: Table 'lost_test_table' already exists Error_code:*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:96
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Worker .* failed executing transaction .*; Error 'Table 'lost_test_table' already exists' on query.");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:97
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': ... The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:103
call mtr.add_suppression("The member contains transactions not present in the group. It is only allowed to *.*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:106
SET @debug_save_rec_int= @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failover.test:161
DROP TABLE lost_test_table;
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failure.test:52
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Error 'Table 't1' already exists'*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failure.test:53
call mtr.add_suppression("Replica: Table 't1' already exists*");
--#
-- source: suite/group_replication/t/gr_recovery_conflicting_data_failure.test:54
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Worker .* failed executing transaction .*; Error 'Table 't1' already exists' on query.");
--#
-- source: suite/group_replication/t/gr_recovery_connection_options.test:112
CHANGE REPLICATION SOURCE TO SOURCE_USER='$recovery_user', SOURCE_PASSWORD='$recovery_bad_password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_connection_options.test:139
CHANGE REPLICATION SOURCE TO SOURCE_USER= '', SOURCE_PASSWORD= '' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_connection_options.test:160
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'parveez', SOURCE_PASSWORD= 'me' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:38
GRANT REPLICATION SLAVE ON *.* TO 'u1_caching_sha2_password'@'127.0.0.1';
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:50
SET @group_replication_recovery_get_public_key= @@GLOBAL.group_replication_recovery_get_public_key;
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:51
SET @group_replication_recovery_public_key_path= @@GLOBAL.group_replication_recovery_public_key_path;
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:55
SET @group_replication_recovery_use_ssl= @@GLOBAL.group_replication_recovery_use_ssl;
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:59
SET @group_replication_recovery_retry_count= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:62
CHANGE REPLICATION SOURCE TO SOURCE_USER='u1_caching_sha2_password', SOURCE_PASSWORD='pwd' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:70
call mtr.add_suppression("Can't locate server public key '.*mysql-test/std_data/invalid_rsa_public_key.pem'");
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:71
call mtr.add_suppression("Public key is not in Privacy Enhanced Mail format: '.*mysql-test/std_data/invalid_rsa_public_key.pem'");
--#
-- source: suite/group_replication/t/gr_recovery_donor_public_key.test:130
DROP USER 'u1_caching_sha2_password'@'127.0.0.1';
--#
-- source: suite/group_replication/t/gr_recovery_double_view_update.test:47
SET @debug_save_ret_count= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_recovery_double_view_update.test:50
CHANGE REPLICATION SOURCE TO SOURCE_PASSWORD='bad_password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_double_view_update.test:75
call mtr.add_suppression("All donors left. Aborting group replication incremental recovery.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_invalid_conf.test:178
call mtr.add_suppression("Invalid input value for recovery socket endpoints '127.0.0.1:3600a'.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_invalid_conf.test:179
call mtr.add_suppression("The server is not listening on endpoint '127.0.0.1:0'.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_invalid_donor.test:52
INSERT INTO test.t1 (b) VALUES (2);
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_invalid_donor.test:163
call mtr.add_suppression("Failed to shutdown components infrastructure.");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_invalid_donor.test:164
call mtr.add_suppression("Received invalid recovery endpoints configuration from donor. This member is not a valid donor for recovery, so it will be skipped.");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_ipv6_ipv4.test:171
call mtr.add_suppression(".*SET GLOBAL clone_valid_donor_list = '::1:.*' result in error.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_ipv6_ipv4.test:172
call mtr.add_suppression("There was an issue when configuring the remote cloning process: Error while updating the clone donor list. Error number: 3869.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_iterate_list_clone.test:187
call mtr.add_suppression("Internal query: CLONE INSTANCE FROM 'root'@'127.0.0.1':.*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_iterate_list_clone.test:188
call mtr.add_suppression("There was an issue when cloning from another server: Error number: 3862*");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_iterate_list_incremental.test:47
call mtr.add_suppression("Failed to initialize TLS for channel: mysql_admin");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_iterate_list_incremental.test:91
CHANGE REPLICATION SOURCE TO SOURCE_USER='rpl_user' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_retry_clone.test:179
call mtr.add_suppression("Applier metadata information for channel '' was found after a clone operation. Relay log recovery");
--#
-- source: suite/group_replication/t/gr_recovery_endpoints_retry_clone.test:187
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION= 0 FOR CHANNEL '';
--#
-- source: suite/group_replication/t/gr_recovery_errors_report.test:39
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Worker [0-9] failed executing transaction .*; Error 'Table 't1' already exists' on query.*");
--#
-- source: suite/group_replication/t/gr_recovery_errors_report.test:40
call mtr.add_suppression("Replica SQL for channel 'group_replication_recovery': Error 'Table 't1' already exists' on query.*");
--#
-- source: suite/group_replication/t/gr_recovery_errors_report.test:41
call mtr.add_suppression("Replica: Table 't1' already exists Error_code: MY-001050");
--#
-- source: suite/group_replication/t/gr_recovery_errors_report.test:47
SET @group_replication_recovery_reconnect_interval_save= @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:62
CALL mtr.add_suppression("Error while creating the group replication recovery channel with donor");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:63
CALL mtr.add_suppression("Maximum number of retries when trying to connect to a donor reached");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:64
CALL mtr.add_suppression("Fatal error during the incremental recovery process of Group Replication. The server will leave the group.");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:65
CALL mtr.add_suppression("Already leaving or joining a group");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:66
CALL mtr.add_suppression("Error leaving the group");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:67
CALL mtr.add_suppression("Table 't1' already exists");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:68
CALL mtr.add_suppression("Error while starting the group replication incremental recovery receiver/applier threads");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:74
SET @saved_reconnect_interval= @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:76
SET @saved_retry_count= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:134
CALL mtr.add_suppression("Cannot replicate to server with server_uuid*");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:143
CALL mtr.add_suppression("Replica I/O for channel 'group_replication_recovery': Got fatal error 1236*");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:148
CALL mtr.add_suppression("Error while starting the group replication incremental recovery");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:151
call mtr.add_suppression("There was an issue when configuring the remote cloning process: The clone plugin is not present or active in this server.");
--#
-- source: suite/group_replication/t/gr_recovery_fails_to_detect_thread_stop.test:152
call mtr.add_suppression("No valid or ONLINE members exist to get the missing data from the group. For cloning check if donors of the same version and with clone plugin installed exist. For incremental recovery check.*");
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:32
CREATE USER 'user_with_no_priv_s1'@'%';
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:33
GRANT GROUP_REPLICATION_STREAM ON *.* TO 'user_with_no_priv_s1'@'%';
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:50
SET @recovery_reconnect_interval_save= @@GLOBAL.GROUP_REPLICATION_RECOVERY_RECONNECT_INTERVAL;
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:51
SET @recovery_retry_count_save= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:58
CHANGE REPLICATION SOURCE TO SOURCE_USER="user_with_no_priv_s1" FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:77
SET DEBUG_SYNC= "now WAIT_FOR signal.connection_attempt_3";
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:81
SET DEBUG_SYNC= "now SIGNAL signal.reset_recovery_retry_count_done";
--#
-- source: suite/group_replication/t/gr_recovery_lower_max_retry_count.test:117
DROP USER user_with_no_priv_s1;
--#
-- source: suite/group_replication/t/gr_recovery_metadata_all_donor_left.test:82
call mtr.add_suppression("Error fetching the Recovery Metadata by the Recovery thread. The Recovery will be terminated.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_all_donor_left.test:87
call mtr.add_suppression("No donor available to provide the certification information, part of the required information to the new member join the group*");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_all_donor_left_unreachable_state.test:64
call mtr.add_suppression("Error fetching AFTER_GTIDS from Recovery Metadata by Recovery thread. The Recovery thread timeout after waiting for 300 seconds. The Recovery will be terminated.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_certification_info_payload_error_on_sender.test:37
call mtr.add_suppression("Error while encoding Certification Information for the Recovery Metadata Message.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_certification_info_payload_error_on_sender.test:41
CREATE TABLE t1 (a INT PRIMARY KEY AUTO_INCREMENT NOT NULL);
--#
-- source: suite/group_replication/t/gr_recovery_metadata_certification_info_payload_error_on_sender.test:46
INSERT INTO test.t1 values (NULL);
--#
-- source: suite/group_replication/t/gr_recovery_metadata_certification_info_payload_error_on_sender.test:68
call mtr.add_suppression("The group was unable to send the Recovery Metadata to a joining member.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_certification_info_payload_error_on_sender.test:69
call mtr.add_suppression("Error received while the Recovery thread was waiting for the Recovery Metadata. The Recovery will be terminated.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_cleaned_when_joiner_receives_metadata.test:56
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_recovery_metadata_module_delete_one_stored_metadata_reached";
--#
-- source: suite/group_replication/t/gr_recovery_metadata_gcs_send_failure.test:39
call mtr.add_suppression("Error while sending message. Context: Failed to send the recovery metadata. Sending ERROR message to the joiner to leave the group.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_gcs_send_failure.test:40
call mtr.add_suppression("The certification information, part of the required information to the new member join the group, is too big and cannot be send.*");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_gcs_send_failure.test:58
call mtr.add_suppression("Error the group was unable to send Recovery Metadata to joining member.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_gcs_send_failure.test:62
call mtr.add_suppression("While leaving the group due to a stop, shutdown or failure there was a timeout receiving a view change.*");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_joiner_recovery_timeout.test:56
call mtr.add_suppression("Error fetching AFTER_GTIDS from Recovery Metadata by Recovery thread. The Recovery thread timeout after waiting for 10 seconds. The Recovery will be terminated.");
--#
-- source: suite/group_replication/t/gr_recovery_metadata_joiner_recovery_timeout.test:73
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_recovery_metadata_send";
--#
-- source: suite/group_replication/t/gr_recovery_metadata_joiner_recovery_timeout.test:101
SET DEBUG_SYNC= "now SIGNAL signal.send_the_recovery_metadata";
--#
-- source: suite/group_replication/t/gr_recovery_metadata_member_leaves_cleanup_check.test:132
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_recovery_metadata_module_delete_all_stored_metadata_reached";
--#
-- source: suite/group_replication/t/gr_recovery_metadata_member_leaves_cleanup_check.test:141
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_recovery_metadata_message_member_is_being_deleted_reached";
--#
-- source: suite/group_replication/t/gr_recovery_no_donors.test:38
call mtr.add_suppression("On shutdown there was a timeout on the Group Replication recovery module termination. Check the log for more details");
--#
-- source: suite/group_replication/t/gr_recovery_no_donors.test:44
call mtr.add_suppression("This member has more executed transactions *.*");
--#
-- source: suite/group_replication/t/gr_recovery_no_donors.test:53
call mtr.add_suppression("On shutdown there was a timeout on the Group Replication applier termination.");
--#
-- source: suite/group_replication/t/gr_recovery_no_more_donors.test:92
call mtr.add_suppression("No suitable donor found, group replication recovery aborting.");
--#
-- source: suite/group_replication/t/gr_recovery_purged_donor_failover.test:112
call mtr.add_suppression("Error while creating the group replication recovery channel with donor.*");
--#
-- source: suite/group_replication/t/gr_recovery_purged_donor_failover.test:113
call mtr.add_suppression("Error when configuring the asynchronous recovery channel connection to the donor.*");
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:70
call mtr.add_suppression("Replica channel 'group_replication_recovery' does not exist.*");
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:79
CHANGE REPLICATION SOURCE TO SOURCE_HOST="localhost", SOURCE_PORT=10 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:82
CHANGE REPLICATION SOURCE TO SOURCE_TLS_CIPHERSUITES="foo" FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:85
CHANGE REPLICATION SOURCE TO SOURCE_CONNECTION_AUTO_FAILOVER=1 FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:90
STOP REPLICA FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:95
START REPLICA FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:100
STOP REPLICA IO_THREAD FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:105
START REPLICA IO_THREAD FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:110
STOP REPLICA SQL_THREAD FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:115
START REPLICA SQL_THREAD FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:125
SHOW RELAYLOG EVENTS  FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:130
FLUSH RELAY LOGS FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:172
STOP REPLICA FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:305
START REPLICA SQL_THREAD UNTIL SQL_AFTER_GTIDS='11111111-1111-1111-1111-111111111111:1-23' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_slave_commands.test:310
START REPLICA SQL_THREAD UNTIL RELAY_LOG_FILE = 'server-relay-log-group_replication_recovery.000001', RELAY_LOG_POS = 854 FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_recovery_ssl_and_ssl_mode.test:29
CREATE USER 'rec_ssl_user'@'%' REQUIRE SSL;
--#
-- source: suite/group_replication/t/gr_recovery_ssl_and_ssl_mode.test:30
GRANT replication slave ON *.* TO 'rec_ssl_user'@'%';
--#
-- source: suite/group_replication/t/gr_recovery_ssl_and_ssl_mode.test:31
GRANT GROUP_REPLICATION_STREAM ON *.* TO 'rec_ssl_user'@'%';
--#
-- source: suite/group_replication/t/gr_recovery_ssl_and_ssl_mode.test:46
CHANGE REPLICATION SOURCE TO SOURCE_USER="rec_ssl_user" FOR CHANNEL "group_replication_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_ssl_and_ssl_mode.test:123
DROP USER 'rec_ssl_user';
--#
-- source: suite/group_replication/t/gr_recovery_super_read_only.test:50
CREATE TABLE t1 (i INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_recovery_super_read_only.test:78
CREATE TABLE t2 (i INT NOT NULL PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13.test:32
SET @tls_version_saved= @@GLOBAL.tls_version;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13.test:35
SET @conf_rec_ssl_mode= @@GLOBAL.group_replication_ssl_mode;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13.test:66
SET @group_replication_recovery_use_ssl_saved= @@GLOBAL.group_replication_recovery_use_ssl;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13_empty_ciphersuites.test:58
call mtr.add_suppression("Plugin group_replication reported: 'For details please check performance_schema.replication_connection_status table and error log messages of Replica I/O for channel group_replication_recovery.");
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13_empty_ciphersuites.test:72
SET @group_replication_recovery_tls_ciphersuites_saved= @@GLOBAL.group_replication_recovery_tls_ciphersuites;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13_empty_ciphersuites.test:75
SET @group_replication_recovery_retry_count_saved= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13_incompatible_ciphersuites.test:35
SET @tls_ciphersuites_saved= @@GLOBAL.tls_ciphersuites;
--#
-- source: suite/group_replication/t/gr_recovery_tlsv13_incompatible_version.test:69
SET @group_replication_recovery_tls_version_saved= @@GLOBAL.group_replication_recovery_tls_version;
--#
-- source: suite/group_replication/t/gr_recovery_txn_arrived_during_recovery.test:92
SET DEBUG_SYNC = "now WAIT_FOR signal.recovery_thread_wait_after_wait_for_applier_module_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_txn_arrived_during_recovery.test:118
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_before_commit_hook_wait_reached";
--#
-- source: suite/group_replication/t/gr_recovery_txn_arrived_during_recovery.test:124
SET DEBUG_SYNC= "now SIGNAL signal.recovery_thread_resume_after_wait_for_applier_module_recovery";
--#
-- source: suite/group_replication/t/gr_recovery_txn_arrived_during_recovery.test:134
SET DEBUG_SYNC= "now SIGNAL continue_commit";
--#
-- source: suite/group_replication/t/gr_relay_log_recovery.test:31
call mtr.add_suppression("Relay log recovery on channel with GTID_ONLY=1.*");
--#
-- source: suite/group_replication/t/gr_relay_log_recovery.test:89
CREATE TABLE t1 (i INT PRIMARY KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_relay_rotate_and_garbage_collect.test:53
CREATE TABLE t1(c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 BLOB);
--#
-- source: suite/group_replication/t/gr_relay_rotate_and_garbage_collect.test:66
INSERT INTO t1 (c2) VALUES ('a');
--#
-- source: suite/group_replication/t/gr_relay_rotate_and_garbage_collect.test:74
INSERT INTO t1 (c2) VALUES (repeat('a',4096));
--#
-- source: suite/group_replication/t/gr_repeatable_read_isolation.test:49
SET SESSION transaction_isolation= 'REPEATABLE-READ';
--#
-- source: suite/group_replication/t/gr_replica_generate_invisible_primary_key.test:89
CREATE TABLE test.t2 (c1 INT);
--#
-- source: suite/group_replication/t/gr_replica_max_allowed_packet_dependency.test:42
SET @debug_save_replica_max_allowed_packet= @@GLOBAL.replica_max_allowed_packet;
--#
-- source: suite/group_replication/t/gr_replica_max_allowed_packet_dependency.test:134
call mtr.add_suppression("The certification information could not be set in this server: 'Certification information is too large for transmission.'");
--#
-- source: suite/group_replication/t/gr_replica_max_allowed_packet_dependency.test:135
call mtr.add_suppression("Error when processing certification information in the incremental recovery process");
--#
-- source: suite/group_replication/t/gr_replicate_group_to_server.test:30
CREATE TABLE test.t1 (i INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_replicate_group_to_server.test:55
INSERT INTO test.t1 VALUES(2);
--#
-- source: suite/group_replication/t/gr_replicate_group_to_server.test:82
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION=0;
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:123
SET @server1_debug_save= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:129
UPDATE t1 SET c1=3 WHERE c1=0;
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:158
SET DEBUG_SYNC= 'now SIGNAL signal.resume_after_set_snapshot_version_on_transaction_context_log_event';
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:170
call mtr.add_suppression("Replica SQL for channel '': Error in Xid_log_event: Commit could not be completed, 'Plugin instructed the server to rollback the current transaction.', Error_code:.*");
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:171
call mtr.add_suppression("Replica: Plugin instructed the server to rollback the current transaction. Error_code:.*");
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:172
call mtr.add_suppression("Replica SQL for channel '': Worker.* failed executing transaction");
--#
-- source: suite/group_replication/t/gr_replicate_server_to_group_conflict.test:173
call mtr.add_suppression(".*The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/group_replication/t/gr_replication_timestamps.test:98
CREATE TABLE db1.t1(a INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_replication_timestamps.test:100
UPDATE db1.t1 SET a= 2;
--#
-- source: suite/group_replication/t/gr_replication_timestamps.test:101
DELETE FROM db1.t1 WHERE a= 1;
--#
-- source: suite/group_replication/t/gr_replication_timestamps.test:275
CHANGE REPLICATION SOURCE TO SOURCE_AUTO_POSITION= 0;
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag.test:51
SET @autorejoin_retry= @@global.group_replication_autorejoin_tries;
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag.test:52
SET @quarantine_time= @@global.group_replication_resource_manager.quarantine_time;
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag.test:61
call mtr.add_suppression("Member threshold exceeded: applier channel lag.*. However, the group has less than 3 members, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag.test:79
call mtr.add_suppression("Member exiting group: applier channel lag.*");
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag.test:98
SET @queue_lag= @@global.group_replication_resource_manager.applier_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag_rejoin.test:58
call mtr.add_suppression("Member threshold exceeded: applier channel lag of 1000 seconds exceeded tolerance threshold configured to 1 seconds. However, since it joined .* seconds ago and the quarantine period is configured to 3600 seconds, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_applier_lag_rejoin.test:93
SET @channel_lag= @@global.group_replication_resource_manager.applier_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_memory_used_limit.test:58
call mtr.add_suppression("Member threshold exceeded: memory used.*. However, the group has less than 3 members, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_memory_used_limit.test:76
call mtr.add_suppression("Member exiting group: memory used.*");
--#
-- source: suite/group_replication/t/gr_resource_manager_memory_used_limit.test:93
SET @memory_limit= @@global.group_replication_resource_manager.memory_used_limit;
--#
-- source: suite/group_replication/t/gr_resource_manager_memory_used_limit_rejoin.test:56
call mtr.add_suppression("Member threshold exceeded: memory used of .*% exceeded tolerance threshold configured to 1%. However, since it joined .* seconds ago and the quarantine period is configured to 3600 seconds, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_persist_variables.test:39
INSERT INTO grvars (varname, varvalue)
 SELECT * FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE 'group_replication_resource_manager%'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_resource_manager_persist_variables.test:44
SELECT * FROM performance_schema.global_variables
WHERE VARIABLE_NAME LIKE 'group_replication_resource_manager%'
ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_resource_manager_persisted_variables_without_component.test:25
call mtr.add_suppression("Currently unknown variable 'group_replication_resource_manager.applier_channel_lag' was read from the persisted config file.");
--#
-- source: suite/group_replication/t/gr_resource_manager_persisted_variables_without_component.test:26
call mtr.add_suppression("Currently unknown variable 'group_replication_resource_manager.recovery_channel_lag' was read from the persisted config file.");
--#
-- source: suite/group_replication/t/gr_resource_manager_persisted_variables_without_component.test:27
call mtr.add_suppression("Currently unknown variable 'group_replication_resource_manager.quarantine_time' was read from the persisted config file.");
--#
-- source: suite/group_replication/t/gr_resource_manager_persisted_variables_without_component.test:28
call mtr.add_suppression("Currently unknown variable 'group_replication_resource_manager.memory_used_limit' was read from the persisted config file.");
--#
-- source: suite/group_replication/t/gr_resource_manager_recovery_lag.test:61
call mtr.add_suppression("Member threshold exceeded: recovery channel lag.*. However, the group has less than 3 members, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_recovery_lag.test:79
call mtr.add_suppression("Member exiting group: recovery channel lag.*");
--#
-- source: suite/group_replication/t/gr_resource_manager_recovery_lag.test:98
SET @queue_lag= @@global.group_replication_resource_manager.recovery_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_recovery_lag_rejoin.test:58
call mtr.add_suppression("Member threshold exceeded: recovery channel lag of 1000 seconds exceeded tolerance threshold configured to 1 seconds. However, since it joined .* seconds ago and the quarantine period is configured to 3600 seconds, the member will not leave the group.");
--#
-- source: suite/group_replication/t/gr_resource_manager_recovery_lag_rejoin.test:93
SET @channel_lag= @@global.group_replication_resource_manager.recovery_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_variable_default_values.test:9
SET @saved_applier_channel_lag= @@global.group_replication_resource_manager.applier_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_variable_default_values.test:10
SET @saved_memory_used_limit= @@global.group_replication_resource_manager.memory_used_limit;
--#
-- source: suite/group_replication/t/gr_resource_manager_variable_default_values.test:11
SET @saved_quarantine_time= @@global.group_replication_resource_manager.quarantine_time;
--#
-- source: suite/group_replication/t/gr_resource_manager_variable_default_values.test:12
SET @saved_recovery_channel_lag= @@global.group_replication_resource_manager.recovery_channel_lag;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:30
CREATE USER 'no_priv_user'@localhost IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:31
GRANT ALL ON *.* TO 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:33
REVOKE SUPER, SYSTEM_VARIABLES_ADMIN, SESSION_VARIABLES_ADMIN ON *.* FROM 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:43
CREATE TABLE gr_vars (id INT PRIMARY KEY AUTO_INCREMENT, var_name VARCHAR(64), var_value VARCHAR(256));
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:44
INSERT INTO gr_vars (var_name, var_value)
 SELECT * FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE 'group_replication_resource_manager%'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:72
GRANT SYSTEM_VARIABLES_ADMIN, SESSION_VARIABLES_ADMIN ON *.* TO 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:94
DROP TABLE gr_vars;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:95
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_resource_manager_variables_privileges.test:96
DROP USER 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_roles.test:33
CREATE ROLE 'gr_user','gr_recovery_user';
--#
-- source: suite/group_replication/t/gr_roles.test:35
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO 'gr_user';
--#
-- source: suite/group_replication/t/gr_roles.test:36
GRANT REPLICATION SLAVE ON *.* TO 'gr_recovery_user';
--#
-- source: suite/group_replication/t/gr_roles.test:37
CREATE USER 'alpha' IDENTIFIED BY 'alpha';
--#
-- source: suite/group_replication/t/gr_roles.test:38
GRANT gr_user TO alpha;
--#
-- source: suite/group_replication/t/gr_roles.test:68
ALTER USER alpha DEFAULT ROLE 'gr_user';
--#
-- source: suite/group_replication/t/gr_roles.test:95
GRANT GROUP_REPLICATION_ADMIN ON *.* TO 'gr_user';
--#
-- source: suite/group_replication/t/gr_roles.test:116
SET @group_replication_recovery_retry_count_save= @@GLOBAL.group_replication_recovery_retry_count;
--#
-- source: suite/group_replication/t/gr_roles.test:120
call mtr.add_suppression(".*Replica I/O for channel 'group_replication_recovery': Source command COM_REGISTER_REPLICA failed.*");
--#
-- source: suite/group_replication/t/gr_roles.test:121
call mtr.add_suppression(".*Replica I/O thread couldn't register on source");
--#
-- source: suite/group_replication/t/gr_roles.test:147
CHANGE REPLICATION SOURCE TO SOURCE_USER='alpha', SOURCE_PASSWORD='alpha' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_roles.test:172
GRANT gr_recovery_user TO alpha;
--#
-- source: suite/group_replication/t/gr_roles.test:173
ALTER USER alpha DEFAULT ROLE ALL;
--#
-- source: suite/group_replication/t/gr_roles.test:176
SELECT DEFAULT_ROLE_USER FROM mysql.default_roles WHERE USER='alpha';
--#
-- source: suite/group_replication/t/gr_roles.test:177
SELECT FROM_USER FROM mysql.role_edges WHERE TO_USER='alpha';
--#
-- source: suite/group_replication/t/gr_roles.test:186
CREATE DATABASE newtest;
--#
-- source: suite/group_replication/t/gr_roles.test:201
GRANT ALL ON newtest.* TO gr_recovery_user;
--#
-- source: suite/group_replication/t/gr_roles.test:208
use newtest;
--#
-- source: suite/group_replication/t/gr_roles.test:211
UPDATE t1 SET a=4 WHERE a=1;
--#
-- source: suite/group_replication/t/gr_roles.test:225
DROP TABLE newtest.t1;
--#
-- source: suite/group_replication/t/gr_roles.test:226
DROP DATABASE newtest;
--#
-- source: suite/group_replication/t/gr_roles.test:227
DROP ROLE gr_user, gr_recovery_user;
--#
-- source: suite/group_replication/t/gr_roles.test:228
DROP USER alpha;
--#
-- source: suite/group_replication/t/gr_row_implicit_commit_binlog.test:242
DROP TABLE nt_1;
--#
-- source: suite/group_replication/t/gr_rpco_cert_order.test:45
call mtr.add_suppression("The transaction '[a-z0-9\-]*:[0-9]*' will commit out of order with respect to its source to follow the group global order.");
--#
-- source: suite/group_replication/t/gr_rpco_cert_order.test:73
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 LONGTEXT);
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:68
call mtr.add_suppression("Table .* does not use the InnoDB storage engine. This is not compatible with Group Replication.");
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:72
CREATE TABLE t1 (c1 char(50)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:75
CREATE TABLE t2 (c1 char(50) NOT NULL PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:78
CREATE TABLE t3 (c1 char(50)) ENGINE=MyISAM;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:81
CREATE TABLE t4 (c1 char(50) NOT NULL PRIMARY KEY) ENGINE=Blackhole;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:84
CREATE TABLE tn (cn char(50) NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:87
CREATE TABLE t5 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES tn(cn) ON UPDATE CASCADE) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:90
CREATE TABLE t6 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                 tn(cn) ON UPDATE CASCADE ON DELETE RESTRICT) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:94
CREATE TABLE t7 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES tn(cn) ON DELETE CASCADE) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:97
CREATE TABLE t8 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                 tn(cn) ON DELETE CASCADE ON UPDATE RESTRICT) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:101
CREATE TABLE t9 (c1 char(50), c2 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                 tn(cn) ON DELETE SET NULL) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:105
CREATE TABLE t10 (c1 char(50), c2 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                 tn(cn) ON UPDATE SET NULL) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:204
INSERT INTO tn VALUES ('a');
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:208
INSERT INTO tn VALUES ('hash');
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:251
DROP TABLE t1, tn;
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:253
call mtr.add_suppression("Table.*is not transactional. This is not compatible with Group Replication");
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:254
call mtr.add_suppression("Table.*does not have any PRIMARY KEY. This is not compatible with Group Replication.");
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:255
call mtr.add_suppression("Table.*has a foreign key with 'CASCADE', 'SET NULL' or 'SET DEFAULT' clause. This is not compatible with Group Replication.");
--#
-- source: suite/group_replication/t/gr_runtime_verifications.test:256
call mtr.add_suppression("Binlog format should be ROW for Group Replication");
--#
-- source: suite/group_replication/t/gr_savepoint_crash.test:34
CREATE TABLE table1(a int primary key);
--#
-- source: suite/group_replication/t/gr_savepoint_crash.test:36
INSERT INTO table1 values (1),(2);
--#
-- source: suite/group_replication/t/gr_savepoint_crash.test:46
INSERT INTO table1 VALUES (3);
--#
-- source: suite/group_replication/t/gr_savepoint_crash.test:48
UPDATE table1 SET a= -1 where a=1;
--#
-- source: suite/group_replication/t/gr_savepoint_crash.test:49
SAVEPOINT s2;
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:27
CALL mtr.add_suppression("Transaction isolation level \\(tx_isolation\\) is set to SERIALIZABLE, which is not compatible with Group Replication");
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:34
CREATE TEMPORARY TABLE temp1 (c1 INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:39
SET @transaction_isolation_orig = @@session.transaction_isolation;
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:40
SET SESSION transaction_isolation='SERIALIZABLE';
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:52
UPDATE t1 SET c1=c1+1;
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:60
INSERT INTO temp1 VALUES (2);
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:63
UPDATE temp1 SET c1=c1+1;
--#
-- source: suite/group_replication/t/gr_serializable_isolation.test:66
DELETE FROM temp1;
--#
-- source: suite/group_replication/t/gr_server_id_0.test:29
call mtr.add_suppression("For the creation of replication channels the server id must be different from 0");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:30
call mtr.add_suppression("Failure during Group Replication handler initialization");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:31
call mtr.add_suppression("Plugin 'group_replication' init function returned error.");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:33
call mtr.add_suppression("Failure when cleaning Group Replication server state");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:34
call mtr.add_suppression("Failure when unregistering the server state observers");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:35
call mtr.add_suppression("Failure when unregistering the transactions state observers");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:36
call mtr.add_suppression("Failure when unregistering the binlog state observers");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:38
call mtr.add_suppression("Group Replication plugin is not installed");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:40
call mtr.add_suppression("Unable to start Group Replication. Replication applier infrastructure is not initialized since the server was started with server_id=0. Please, restart the server with server_id larger than 0.");
--#
-- source: suite/group_replication/t/gr_server_id_0.test:42
call mtr.add_suppression("Could not uninstall Group Replication UDF functions. Try to remove them manually if present.");
--#
-- source: suite/group_replication/t/gr_server_uuid_matches_group_name.test:43
call mtr.add_suppression("Member server_uuid is incompatible with the group.*");
--#
-- source: suite/group_replication/t/gr_server_uuid_matches_group_name.test:66
SET @debug_group_replication_start_on_boot= @@GLOBAL.group_replication_start_on_boot;
--#
-- source: suite/group_replication/t/gr_server_uuid_matches_group_name_bootstrap.test:41
SET @debug_group_replication_local_address= @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/gr_server_uuid_matches_group_name_non_bootstrap.test:43
SET @debug_group_replication_group_seeds= @@GLOBAL.group_replication_group_seeds;
--#
-- source: suite/group_replication/t/gr_server_uuid_matches_other_server_uuid.test:48
call mtr.add_suppression("There is already a member with server_uuid cccccccc-cccc-cccc-cccc-cccccccccccc. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_set_debug_options.test:55
call mtr.add_suppression("\\[ERROR\\] \\[MY-[^]]*\\] \\[Repl\] Plugin group_replication reported: 'Some debug options in '.*' are not valid.'");
--#
-- source: suite/group_replication/t/gr_set_debug_options.test:188
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Plugin group_replication reported: 'Some debug options in '.*' are not valid.'");
--#
-- source: suite/group_replication/t/gr_set_gtid_mode.test:109
call mtr.add_suppression("Gtid mode should be ON for Group Replication");
--#
-- source: suite/group_replication/t/gr_set_gtid_next_rollback_on_certification.test:54
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1';
--#
-- source: suite/group_replication/t/gr_set_gtid_next_rollback_on_certification.test:93
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2';
--#
-- source: suite/group_replication/t/gr_set_gtid_next_rollback_on_certification.test:101
SET GTID_NEXT= 'aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:3';
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:60
CREATE TABLE gr_options_that_cannot_be_change (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(64) UNIQUE KEY);
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:61
INSERT INTO gr_options_that_cannot_be_change (name)
 SELECT VARIABLE_NAME FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE 'group_replication_%'
 AND VARIABLE_NAME != 'group_replication_bootstrap_group'
 AND VARIABLE_NAME != 'group_replication_communication_stack'
 AND VARIABLE_NAME != 'group_replication_consistency'
 AND VARIABLE_NAME != 'group_replication_exit_state_action'
 AND VARIABLE_NAME NOT LIKE 'group_replication_flow_control_%'
 AND VARIABLE_NAME != 'group_replication_group_seeds'
 AND VARIABLE_NAME != 'group_replication_local_address'
 AND VARIABLE_NAME != 'group_replication_poll_spin_loops'
 AND VARIABLE_NAME != 'group_replication_ssl_mode'
 AND VARIABLE_NAME != 'group_replication_start_on_boot'
 AND VARIABLE_NAME != 'group_replication_tls_source'
 AND VARIABLE_NAME != 'group_replication_transaction_size_limit'
 AND VARIABLE_NAME != 'group_replication_preemptive_garbage_collection_rows_threshold'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:98
CREATE TABLE gr_options_that_can_be_change (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(64) UNIQUE KEY);
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:99
INSERT INTO gr_options_that_can_be_change (name)
 SELECT gb.VARIABLE_NAME FROM performance_schema.global_variables gb
 WHERE gb.VARIABLE_NAME LIKE 'group_replication_%'
 AND gb.VARIABLE_NAME NOT IN (SELECT name FROM gr_options_that_cannot_be_change)
 ORDER BY gb.VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:152
DROP TABLE gr_options_that_cannot_be_change;
--#
-- source: suite/group_replication/t/gr_set_option_during_stop.test:153
DROP TABLE gr_options_that_can_be_change;
--#
-- source: suite/group_replication/t/gr_set_super_read_only_before_leave_group.test:23
SET @saved_super_read_only= @@GLOBAL.super_read_only;
--#
-- source: suite/group_replication/t/gr_set_super_read_only_before_leave_group.test:24
SET @saved_read_only= @@GLOBAL.read_only;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:32
SET @binlog_checksum_save= @@GLOBAL.binlog_checksum;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:57
SET @saved_gtid_mode = @@GLOBAL.gtid_mode;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:58
SET @saved_gtid_executed_compression_period = @@GLOBAL.gtid_executed_compression_period;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:59
SET @saved_binlog_checksum = @@GLOBAL.binlog_checksum;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:60
SET @saved_binlog_cache_size = @@GLOBAL.binlog_cache_size;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:61
SET @saved_binlog_direct_non_transactional_updates = @@GLOBAL.binlog_direct_non_transactional_updates;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:62
SET @saved_binlog_error_action = @@GLOBAL.binlog_error_action;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:63
SET @saved_binlog_format = @@GLOBAL.binlog_format;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:64
SET @saved_binlog_group_commit_sync_delay = @@GLOBAL.binlog_group_commit_sync_delay;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:65
SET @saved_binlog_group_commit_sync_no_delay_count = @@GLOBAL.binlog_group_commit_sync_no_delay_count;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:66
SET @saved_binlog_order_commits = @@GLOBAL.binlog_order_commits;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:67
SET @saved_binlog_rows_query_log_events = @@GLOBAL.binlog_rows_query_log_events;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:68
SET @saved_binlog_stmt_cache_size = @@GLOBAL.binlog_stmt_cache_size;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:70
SET @saved_gr_auto_increment_increment = @@GLOBAL.group_replication_auto_increment_increment;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:71
SET @saved_gr_bootstrap_group = @@GLOBAL.group_replication_bootstrap_group;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:72
SET @saved_gr_components_stop_timeout = @@GLOBAL.group_replication_components_stop_timeout;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:73
SET @saved_gr_compression_threshold = @@GLOBAL.group_replication_compression_threshold;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:74
SET @saved_gr_force_members = @@GLOBAL.group_replication_force_members;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:75
SET @saved_gr_group_name = @@GLOBAL.group_replication_group_name;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:76
SET @saved_gr_gtid_assignment_block_size = @@GLOBAL.group_replication_gtid_assignment_block_size;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:77
SET @saved_gr_ip_allowlist = @@GLOBAL.group_replication_ip_allowlist;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:78
SET @saved_gr_local_address = @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:79
SET @saved_gr_group_seeds = @@GLOBAL.group_replication_group_seeds;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:80
SET @saved_gr_poll_spin_loops = @@GLOBAL.group_replication_poll_spin_loops;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:81
SET @saved_gr_recovery_reconnect_interval = @@GLOBAL.group_replication_recovery_reconnect_interval;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:83
SET @saved_gr_recovery_ssl_ca = @@GLOBAL.group_replication_recovery_ssl_ca;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:84
SET @saved_gr_recovery_ssl_capath = @@GLOBAL.group_replication_recovery_ssl_capath;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:85
SET @saved_gr_recovery_ssl_cert = @@GLOBAL.group_replication_recovery_ssl_cert;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:86
SET @saved_gr_recovery_ssl_cipher = @@GLOBAL.group_replication_recovery_ssl_cipher;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:87
SET @saved_gr_recovery_ssl_crl = @@GLOBAL.group_replication_recovery_ssl_crl;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:88
SET @saved_gr_recovery_ssl_crlpath = @@GLOBAL.group_replication_recovery_ssl_crlpath;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:89
SET @saved_gr_recovery_ssl_key = @@GLOBAL.group_replication_recovery_ssl_key;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:90
SET @saved_gr_recovery_ssl_verify_server_cert = @@GLOBAL.group_replication_recovery_ssl_verify_server_cert;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:91
SET @saved_gr_recovery_use_ssl = @@GLOBAL.group_replication_recovery_use_ssl;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:92
SET @saved_gr_single_primary_mode = @@GLOBAL.group_replication_single_primary_mode;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:93
SET @saved_gr_ssl_mode = @@GLOBAL.group_replication_ssl_mode;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:94
SET @saved_gr_start_on_boot = @@GLOBAL.group_replication_start_on_boot;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:95
SET @saved_gr_transaction_size_limit = @@GLOBAL.group_replication_transaction_size_limit;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:96
SET @saved_gr_unreachable_majority_timeout = @@GLOBAL.group_replication_unreachable_majority_timeout;
--#
-- source: suite/group_replication/t/gr_set_variable_in_read_only.test:97
SET @saved_gr_member_weight = @@GLOBAL.group_replication_member_weight;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:98
SET @@SESSION.group_replication_auto_increment_increment= 7;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:100
SET @@SESSION.group_replication_bootstrap_group= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:102
SET @@SESSION.group_replication_components_stop_timeout= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:104
SET @@SESSION.group_replication_compression_threshold= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:106
SET @@SESSION.group_replication_enforce_update_everywhere_checks= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:108
SET @@SESSION.group_replication_force_members= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:110
SET @@SESSION.group_replication_group_name= "aaaaaaaa-cccc-bbbb-cccc-aaaaaaaaaaaa";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:112
SET @@SESSION.group_replication_gtid_assignment_block_size= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:114
SET @@SESSION.group_replication_ip_allowlist= "AUTOMATIC";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:116
SET @@SESSION.group_replication_local_address= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:118
SET @@SESSION.group_replication_group_seeds= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:120
SET @@SESSION.group_replication_poll_spin_loops= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:122
SET @@SESSION.group_replication_recovery_reconnect_interval= 10;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:124
SET @@SESSION.group_replication_recovery_retry_count= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:126
SET @@SESSION.group_replication_recovery_ssl_ca= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:128
SET @@SESSION.group_replication_recovery_ssl_capath= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:130
SET @@SESSION.group_replication_recovery_ssl_cert= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:132
SET @@SESSION.group_replication_recovery_ssl_cipher= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:134
SET @@SESSION.group_replication_recovery_ssl_crl= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:136
SET @@SESSION.group_replication_recovery_ssl_crlpath= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:138
SET @@SESSION.group_replication_recovery_ssl_key= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:140
SET @@SESSION.group_replication_recovery_ssl_verify_server_cert= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:142
SET @@SESSION.group_replication_recovery_use_ssl= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:144
SET @@SESSION.group_replication_single_primary_mode= 0;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:146
SET @@SESSION.group_replication_ssl_mode= "REQUIRED";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:148
SET @@SESSION.group_replication_start_on_boot= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:150
SET @@SESSION.group_replication_transaction_size_limit= 10240;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:152
SET @@SESSION.group_replication_communication_debug_options= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:154
SET @@SESSION.group_replication_unreachable_majority_timeout= 10240;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:156
SET @@SESSION.group_replication_member_weight= 80;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:158
SET @@SESSION.group_replication_recovery_public_key_path= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:160
SET @@SESSION.group_replication_recovery_get_public_key= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:162
SET @@SESSION.group_replication_exit_state_action= "READ_ONLY";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:164
SET @@SESSION.group_replication_member_expel_timeout= 120;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:166
SET @@SESSION.group_replication_communication_max_message_size= 2048;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:168
SET @@SESSION.group_replication_autorejoin_tries = 3;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:170
SET @@SESSION.group_replication_message_cache_size= 10000000000;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:172
SET @@SESSION.group_replication_clone_threshold= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:174
SET @@SESSION.group_replication_recovery_tls_version= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:176
SET @@SESSION.group_replication_recovery_tls_ciphersuites= "";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:178
SET @@SESSION.group_replication_view_change_uuid= "AUTOMATIC";
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:180
SET @@SESSION.group_replication_paxos_single_leader= 1;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:182
SET @@SESSION.group_replication_preemptive_garbage_collection= ON;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:184
SET @@SESSION.group_replication_preemptive_garbage_collection_rows_threshold= 100000;
--#
-- source: suite/group_replication/t/gr_show_global_and_session_variables.test:239
SET @@SESSION.group_replication_consistency= "EVENTUAL";
--#
-- source: suite/group_replication/t/gr_show_slave_hosts.test:26
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_show_slave_hosts.test:42
SET @restore_replica_net_timeout=@@global.replica_net_timeout;
--#
-- source: suite/group_replication/t/gr_show_status_on_start.test:47
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_group_replication_wait_on_before_gcs_join";
--#
-- source: suite/group_replication/t/gr_show_status_on_start.test:50
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME='Uptime';
--#
-- source: suite/group_replication/t/gr_show_status_on_start.test:51
SHOW STATUS LIKE 'Uptime';
--#
-- source: suite/group_replication/t/gr_show_status_on_start.test:54
SELECT * FROM performance_schema.global_status WHERE VARIABLE_NAME LIKE 'Gr_%';
--#
-- source: suite/group_replication/t/gr_show_status_on_start.test:60
SET DEBUG_SYNC= 'now SIGNAL signal.resume_group_replication_wait_on_before_gcs_join';
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:48
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Could not execute Write_rows event on table test.table1; Duplicate entry '1'");
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:49
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker .* failed executing transaction .*; Could not execute Write_rows event on table test.table1; Duplicate entry '1' for key 'table1.PRIMARY'.*");
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:52
call mtr.add_suppression("Fatal error during execution on the Applier process of Group Replication. The server will now leave the group");
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:53
call mtr.add_suppression("The server was automatically set into read only mode after an error was detected");
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:82
CREATE TABLE `table1`(`id` INT PRIMARY KEY AUTO_INCREMENT, `value` VARCHAR(50));
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:88
INSERT INTO `table1`(`id`, `value`) VALUES(1, "First element");
--#
-- source: suite/group_replication/t/gr_single_primary_and_leader_election_on_error.test:133
DROP TABLE `table1`;
--#
-- source: suite/group_replication/t/gr_single_primary_async_after_gr_primary.test:47
INSERT INTO test.t2 VALUES (1);
--#
-- source: suite/group_replication/t/gr_single_primary_async_after_gr_secondary.test:63
CREATE TABLE test.t2 (c1 INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_async_after_gr_secondary.test:86
START REPLICA FOR CHANNEL 'ch3_2';
--#
-- source: suite/group_replication/t/gr_single_primary_async_after_gr_secondary.test:92
START REPLICA IO_THREAD FOR CHANNEL 'ch3_2';
--#
-- source: suite/group_replication/t/gr_single_primary_async_after_gr_secondary.test:97
START REPLICA SQL_THREAD FOR CHANNEL 'ch3_2';
--#
-- source: suite/group_replication/t/gr_single_primary_double_change.test:76
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_double_change.test:139
SET @group_replication_consistency_save_auto_failover_inc= @@SESSION.group_replication_consistency;
--#
-- source: suite/group_replication/t/gr_single_primary_double_change.test:142
INSERT INTO t1 VALUES(1,2);
--#
-- source: suite/group_replication/t/gr_single_primary_double_change.test:143
SET @@SESSION.group_replication_consistency= @group_replication_consistency_save_auto_failover_inc;
--#
-- source: suite/group_replication/t/gr_single_primary_foreign_keys.test:50
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, KEY(c2));
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:30
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[\\], group configuration option: \\[group_replication_single_primary_mode\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:31
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[group_replication_enforce_update_everywhere_checks\\], group configuration option: \\[group_replication_single_primary_mode\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:32
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[\\], group configuration option: \\[group_replication_enforce_update_everywhere_checks\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:33
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[group_replication_single_primary_mode\\], group configuration option: \\[group_replication_enforce_update_everywhere_checks\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:34
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[group_replication_enforce_update_everywhere_checks\\], group configuration option: \\[\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_mixed_configuration.test:35
call mtr.add_suppression("The member configuration is not compatible with the group configuration. .* .member configuration option: \\[group_replication_single_primary_mode\\], group configuration option: \\[\\].");
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:105
INSERT INTO test1(`name`) VALUES("First ROW created in third query"), ("Second ROW created in third query");
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:106
INSERT INTO test1(`name`) VALUES("First ROW created in fourth query"), ("Second ROW created in fourth query");
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:107
UPDATE test1 SET `name`="3 query" WHERE `name` LIKE '%third query%';
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:108
UPDATE test1 SET `name`="Second ROW" WHERE `name` LIKE '%2 ROW%';
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:123
TRUNCATE TABLE `test1`;
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:134
SELECT * FROM test1;
--#
-- source: suite/group_replication/t/gr_single_primary_read_write_auto_setting.test:163
DROP TABLE `test1`;
--#
-- source: suite/group_replication/t/gr_single_primary_super_read_at_exit.test:35
CREATE TABLE first(c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_single_primary_super_read_at_exit.test:36
INSERT INTO first(c1) VALUES(2),(4);
--#
-- source: suite/group_replication/t/gr_single_primary_super_read_at_exit.test:41
SELECT * FROM first;
--#
-- source: suite/group_replication/t/gr_single_primary_super_read_at_exit.test:60
DROP TABLE first;
--#
-- source: suite/group_replication/t/gr_single_primary_var_checks.test:29
call mtr.add_suppression("It is not allowed to run single primary mode with 'group_replication_enforce_update_everywhere_checks' enabled.");
--#
-- source: suite/group_replication/t/gr_single_primary_with_foreign_key_cascade.test:54
CREATE TABLE tp1 (c1 char(50) NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_with_foreign_key_cascade.test:57
CREATE TABLE tc1 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES tp1(c1) ON UPDATE CASCADE) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_with_foreign_key_cascade.test:60
CREATE TABLE tc2 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                  tp1(c1) ON UPDATE CASCADE ON DELETE RESTRICT) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_with_foreign_key_cascade.test:64
CREATE TABLE tc3 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES tp1(c1) ON DELETE CASCADE) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_with_foreign_key_cascade.test:67
CREATE TABLE tc4 (c1 char(50) NOT NULL PRIMARY KEY, FOREIGN KEY (c1) REFERENCES
                  tp1(c1) ON DELETE CASCADE ON UPDATE RESTRICT) ENGINE = InnoDB;
--#
-- source: suite/group_replication/t/gr_single_primary_with_transaction_isolation.test:11
call mtr.add_suppression("Transaction isolation level .tx_isolation. is set to SERIALIZABLE, which is not compatible with Group Replication");
--#
-- source: suite/group_replication/t/gr_singlewriter_enabled_on_mode_switch.test:41
call mtr.add_suppression("A member is joining the group while a group configuration operation is occurring*");
--#
-- source: suite/group_replication/t/gr_singlewriter_option.test:41
call mtr.add_suppression("This member is configured with a group_replication_paxos_single_leader option value of*");
--#
-- source: suite/group_replication/t/gr_singlewriter_paxos_single_writer_and_communication_protocol_version.test:36
call mtr.add_suppression("This member is configured with a group_replication_paxos_single_leader option value of 1 and it is trying to join a group with Communication Protocol Version below 8.0.27.*");
--#
-- source: suite/group_replication/t/gr_singlewriter_paxos_single_writer_and_communication_protocol_version.test:37
call mtr.add_suppression("This member is configured with a group_replication_paxos_single_leader option value of.*");
--#
-- source: suite/group_replication/t/gr_singlewriter_perfschema.test:156
SELECT group_replication_set_communication_protocol("8.0.27");
--#
-- source: suite/group_replication/t/gr_skip_performance_schema_dml.test:21
UPDATE performance_schema.setup_instruments SET ENABLED='YES', TIMED='YES' WHERE name='wait/lock/metadata/sql/mdl';
--#
-- source: suite/group_replication/t/gr_skip_wait_for_view_modification.test:36
call mtr.add_suppression("Timeout while waiting for the group communication engine to exit*.*");
--#
-- source: suite/group_replication/t/gr_skip_wait_for_view_modification.test:37
call mtr.add_suppression("The member has failed to gracefully leave the group*.*");
--#
-- source: suite/group_replication/t/gr_sql_api_max_connections.test:25
SET @max_connections_saved = @@GLOBAL.max_connections;
--#
-- source: suite/group_replication/t/gr_sql_service_command_data_psi_memory.test:48
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_session_plugin_handler_before_pop_reached";
--#
-- source: suite/group_replication/t/gr_sql_service_command_data_psi_memory.test:55
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_session_plugin_handler_before_pop_continue";
--#
-- source: suite/group_replication/t/gr_sql_service_command_data_psi_memory.test:74
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/sql_service_command_data';
--#
-- source: suite/group_replication/t/gr_sql_service_command_data_psi_memory.test:78
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/sql_service_command_data';
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:56
CREATE TABLE t1 (c1 INT NOT NULL PRIMARY KEY, hash CHAR(64)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:59
INSERT INTO t1 VALUES (2, SHA2(8,224));
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:79
SET @group_replication_recovery_use_ssl_save= @@GLOBAL.group_replication_recovery_use_ssl;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:80
SET @group_replication_recovery_ssl_ca_save= @@GLOBAL.group_replication_recovery_ssl_ca;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:81
SET @group_replication_recovery_ssl_cert_save= @@GLOBAL.group_replication_recovery_ssl_cert;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:82
SET @group_replication_recovery_ssl_key_save= @@GLOBAL.group_replication_recovery_ssl_key;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:83
SET @group_replication_recovery_ssl_cipher_save= @@GLOBAL.group_replication_recovery_ssl_cipher;
--#
-- source: suite/group_replication/t/gr_ssl_fips_mode.test:118
INSERT INTO t1 VALUES (3, 'three');
--#
-- source: suite/group_replication/t/gr_ssl_mode.test:32
SET @group_replication_ssl_mode_save= @@GLOBAL.group_replication_ssl_mode;
--#
-- source: suite/group_replication/t/gr_ssl_on_admin_interface.test:47
GRANT SERVICE_CONNECTION_ADMIN ON *.* TO 'rec_ssl_user'@'%';
--#
-- source: suite/group_replication/t/gr_ssl_options.test:158
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'rec_ssl_user', SOURCE_PASSWORD='' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:64
SET @tls_version_save= @@GLOBAL.tls_version;
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:65
SET @tls_ciphersuites_save= @@GLOBAL.tls_ciphersuites;
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:66
SET @ssl_cipher_save= @@GLOBAL.ssl_cipher;
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:68
SET @group_replication_recovery_tls_version_save= @@GLOBAL.group_replication_recovery_tls_version;
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:69
SET @group_replication_recovery_tls_ciphersuites_save= @@GLOBAL.group_replication_recovery_tls_ciphersuites;
--#
-- source: suite/group_replication/t/gr_ssl_tls13_runtime_valid_configuration.test:89
call mtr.add_suppression("Error connecting to the local group communication engine instance");
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:34
CREATE USER 'regular_user_p' IDENTIFIED BY 'password';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:35
CREATE USER 'regular_user_wp' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:37
GRANT REPLICATION SLAVE ON *.* TO "regular_user_p";
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:38
GRANT REPLICATION SLAVE ON *.* TO "regular_user_wp";
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:256
INSERT INTO t1 VALUES (14);
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:292
DROP USER 'regular_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials.test:293
DROP USER 'regular_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:50
CREATE USER 'proxy_user_p' IDENTIFIED BY 'password';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:51
CREATE USER 'proxy_user_wp' IDENTIFIED BY '';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:53
GRANT ALL PRIVILEGES ON *.* TO 'proxy_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:54
GRANT ALL PRIVILEGES ON *.* TO 'proxy_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:55
GRANT PROXY ON 'proxy_user_p' to 'plug_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:56
GRANT PROXY ON 'proxy_user_wp' to 'plug_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:57
GRANT REPLICATION SLAVE ON *.* TO 'plug_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:58
GRANT REPLICATION SLAVE ON *.* TO 'plug_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:66
SET @old_log_output= @@log_output;
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:432
call mtr.add_suppression("Wrong password supplied for proxy_user_p");
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:433
call mtr.add_suppression("Wrong password supplied for proxy_user_wp");
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:435
DROP USER 'plug_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:436
DROP USER 'plug_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:437
DROP USER 'proxy_user_p';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_2.test:438
DROP USER 'proxy_user_wp';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_3.test:44
CREATE USER 'regular_user_p' IDENTIFIED BY '012345678901234567890123456789ab';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_3.test:120
START GROUP_REPLICATION USER;
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_3.test:300
CHANGE REPLICATION SOURCE TO SOURCE_USER='plug_user_p' , SOURCE_PASSWORD='proxy_user_p' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_mysql_connections.test:40
GRANT GROUP_REPLICATION_STREAM ON *.* TO "regular_user_p";
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_mysql_connections.test:41
GRANT GROUP_REPLICATION_STREAM ON *.* TO "regular_user_wp";
--#
-- source: suite/group_replication/t/gr_start_gr_with_credentials_mysql_connections.test:162
call mtr.add_suppression("\\[GCS\\] The group communication engine could not set up its internal event notification mechanism.*");
--#
-- source: suite/group_replication/t/gr_start_group_without_boot_node.test:31
call mtr.add_suppression("Plugin group_replication reported: 'read failed'");
--#
-- source: suite/group_replication/t/gr_start_group_without_boot_node.test:32
call mtr.add_suppression("Plugin group_replication reported: '\\[GCS\\] read failed'");
--#
-- source: suite/group_replication/t/gr_start_group_without_boot_node.test:33
call mtr.add_suppression("Plugin group_replication reported: 'Timeout on wait for view after joining group'");
--#
-- source: suite/group_replication/t/gr_start_on_boot.test:17
CALL mtr.add_suppression("The group_replication_group_name option is mandatory");
--#
-- source: suite/group_replication/t/gr_start_on_boot.test:18
CALL mtr.add_suppression("Unable to start Group Replication on boot");
--#
-- source: suite/group_replication/t/gr_start_on_boot_with_invalid_group_name.test:26
call mtr.add_suppression("The group_replication_group_name '' is not a valid UUID");
--#
-- source: suite/group_replication/t/gr_start_replication_auto.test:20
SELECT @@group_replication_group_name;
--#
-- source: suite/group_replication/t/gr_start_replication_auto.test:31
SELECT @@group_replication_start_on_boot;
--#
-- source: suite/group_replication/t/gr_start_replication_auto_with_ssl_recovery.test:89
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'rec_ssl_user' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_start_slave_gr_on_boot_on_rejoining_node.test:124
INSERT INTO test.t1 VALUES (3);
--#
-- source: suite/group_replication/t/gr_start_slave_gr_on_boot_on_rejoining_node.test:141
SET DEBUG_SYNC= "now SIGNAL signal.continue_applier_thread";
--#
-- source: suite/group_replication/t/gr_start_slave_gr_on_boot_on_rejoining_node.test:166
INSERT INTO test.t2 VALUES (2);
--#
-- source: suite/group_replication/t/gr_start_slave_gr_on_boot_on_rejoining_node.test:171
INSERT INTO test.t1 VALUES (4);
--#
-- source: suite/group_replication/t/gr_start_slave_gr_on_boot_on_rejoining_node_error.test:254
call mtr.add_suppression("Skipping leave operation: concurrent attempt to leave the group is on-going");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:25
call mtr.add_suppression("Unblocking the group replication thread waiting for applier to start, as the start group replication was killed.");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:27
call mtr.add_suppression("Failed to setup the group replication applier thread.");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:30
call mtr.add_suppression("Info table is not ready to be used.*");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:32
call mtr.add_suppression("Error writing source configuration");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:33
call mtr.add_suppression("Error reading source configuration");
--#
-- source: suite/group_replication/t/gr_start_stop_applier_thd_crash.test:100
SET DEBUG_SYNC= "now SIGNAL signal.gr_applier_init_signal";
--#
-- source: suite/group_replication/t/gr_start_stop_behaviour.test:228
CALL mtr.add_suppression("Failed to extract the set of items written");
--#
-- source: suite/group_replication/t/gr_start_stop_behaviour.test:229
CALL mtr.add_suppression("Run function 'before_commit' in plugin 'group_replication' failed");
--#
-- source: suite/group_replication/t/gr_start_stop_behaviour.test:230
CREATE TABLE t_without_primary_key(i INT);
--#
-- source: suite/group_replication/t/gr_start_stop_behaviour.test:235
INSERT INTO t_without_primary_key VALUES (1);
--#
-- source: suite/group_replication/t/gr_start_stop_behaviour.test:250
DROP TABLE t_without_primary_key;
--#
-- source: suite/group_replication/t/gr_start_stop_no_autocommit.test:50
SET @saved_autocommit = @@SESSION.autocommit;
--#
-- source: suite/group_replication/t/gr_start_stop_no_autocommit.test:51
SET @@SESSION.autocommit = 0;
--#
-- source: suite/group_replication/t/gr_start_stop_no_autocommit.test:137
SET @@SESSION.autocommit = @saved_autocommit;
--#
-- source: suite/group_replication/t/gr_start_stop_parallel_applier.test:34
SET @replica_preserve_commit_order_saved= @@GLOBAL.REPLICA_PRESERVE_COMMIT_ORDER;
--#
-- source: suite/group_replication/t/gr_start_stop_recovery.test:45
call mtr.add_suppression("Error while sending stats message");
--#
-- source: suite/group_replication/t/gr_start_stop_stress.test:67
start group_replication;
--#
-- source: suite/group_replication/t/gr_start_stop_stress.test:68
stop group_replication;
--#
-- source: suite/group_replication/t/gr_start_timeout_set_super_read_only.test:63
call mtr.add_suppression("Could not enable the server read only mode and guarantee a safe recovery execution");
--#
-- source: suite/group_replication/t/gr_start_with_persisted_variables.test:41
SELECT variable_name, variable_source FROM performance_schema.variables_info WHERE variable_source IN ('PERSISTED');
--#
-- source: suite/group_replication/t/gr_startup_verifications.test:44
SET @replica_preserve_commit_order= @@GLOBAL.REPLICA_PRESERVE_COMMIT_ORDER;
--#
-- source: suite/group_replication/t/gr_startup_verifications.test:58
call mtr.add_suppression("Group Replication requires replica-preserve-commit-order to be set to ON when using more than 1 applier threads.");
--#
-- source: suite/group_replication/t/gr_startup_verifications_not_binlog.test:42
call mtr.add_suppression("Binlog must be enabled for Group Replication");
--#
-- source: suite/group_replication/t/gr_startup_verifications_not_binlog.test:43
call mtr.add_suppression("You need to use --log-bin");
--#
-- source: suite/group_replication/t/gr_startup_verifications_not_binlog.test:44
call mtr.add_suppression("replica_preserve_commit_order is not supported unless both log_bin and log_replica_updates are enabled.");
--#
-- source: suite/group_replication/t/gr_startup_verifications_not_log_replica_updates.test:21
call mtr.add_suppression("LOG_REPLICA_UPDATES should be ON for Group Replication");
--#
-- source: suite/group_replication/t/gr_stop_during_pfs.test:43
SET DEBUG_SYNC= "now WAIT_FOR signal.stopping_before_leave_the_group";
--#
-- source: suite/group_replication/t/gr_stop_during_pfs.test:60
SET DEBUG_SYNC= "now WAIT_FOR signal.reached_get_group_member_stats";
--#
-- source: suite/group_replication/t/gr_stop_during_pfs.test:71
SET DEBUG_SYNC= "now SIGNAL signal.resume_get_group_member_stats";
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:43
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': Worker . failed executing transaction .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:44
call mtr.add_suppression("Replica SQL for channel 'group_replication_applier': ... The replica coordinator and worker threads are stopped, .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:45
call mtr.add_suppression("Replica: Duplicate entry '.' for key 't1.PRIMARY' Error_code: MY-001062");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:46
call mtr.add_suppression("The applier thread execution was aborted. .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:47
call mtr.add_suppression("Error running query, replica SQL thread aborted. .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:54
CREATE TABLE test.t1 (a INT PRIMARY KEY NOT NULL);
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:72
call mtr.add_suppression("Error reading packet from server for channel 'ch3_1': .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:92
call mtr.add_suppression("Error reading packet from server for channel 'ch4_1': .*");
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:114
INSERT INTO test.t1 values (2);
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:135
INSERT INTO test.t1 values (3);
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:195
DELETE FROM test.t1 WHERE a=3;
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:205
DELETE FROM test.t1 WHERE a=2;
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:241
INSERT INTO test.t1 values (4);
--#
-- source: suite/group_replication/t/gr_stop_gr_kills_binlog_dump.test:286
DELETE FROM test.t1 WHERE a=4;
--#
-- source: suite/group_replication/t/gr_stop_wait_udf_finish.test:37
call mtr.add_suppression("The function 'group_replication_switch_to_single_primary_mode' failed. The group coordination process is terminating.");
--#
-- source: suite/group_replication/t/gr_stop_wait_udf_finish.test:57
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_resume_udf";
--#
-- source: suite/group_replication/t/gr_stop_wait_udf_finish.test:89
SET DEBUG_SYNC = "now SIGNAL signal.group_replication_resume_udf_continue";
--#
-- source: suite/group_replication/t/gr_stop_with_gtid_gaps.test:93
INSERT INTO t1 VALUES(6);
--#
-- source: suite/group_replication/t/gr_stop_with_gtid_gaps.test:107
INSERT INTO t1 VALUES(8);
--#
-- source: suite/group_replication/t/gr_stop_with_gtid_gaps_applier.test:81
SET GTID_NEXT="AUTOMATIC";
--#
-- source: suite/group_replication/t/gr_stop_with_gtid_gaps_applier_no_vcle.test:123
CREATE TABLE t2 (i INT PRIMARY KEY);
--#
-- source: suite/group_replication/t/gr_stop_with_running_channel.test:34
call mtr.add_suppression("Replica SQL for channel 'ch1': Worker 1 failed executing transaction.*");
--#
-- source: suite/group_replication/t/gr_stop_with_running_channel.test:35
call mtr.add_suppression("Replica SQL for channel 'ch1': ... The replica coordinator and worker threads are stopped.*");
--#
-- source: suite/group_replication/t/gr_stop_with_running_channel.test:36
call mtr.add_suppression("Replica SQL for channel 'ch1': Error 'Error on observer while running replication hook 'before_commit'.'.*");
--#
-- source: suite/group_replication/t/gr_storage_engines.test:26
CREATE TABLE tn (c1 int PRIMARY KEY, c2 int) ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:29
CREATE TABLE t1 (c1 int not null, c2 int not null) ENGINE=CSV;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:32
CREATE TABLE t2 (c1 int PRIMARY KEY, c2 int) ENGINE=MyISAM;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:35
CREATE TABLE t3 (c1 int PRIMARY KEY, c2 int) ENGINE=MEMORY;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:38
CREATE TABLE t4 (c1 int, c2 int) ENGINE=ARCHIVE;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:41
CREATE TABLE t5 (c1 int PRIMARY KEY, c2 int) ENGINE=BLACKHOLE;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:92
INSERT INTO tn (c1) SELECT (t2.c1) FROM t2;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:95
ALTER TABLE t2 ENGINE=INNODB;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:99
DROP TABLE tn;
--#
-- source: suite/group_replication/t/gr_storage_engines.test:109
call mtr.add_suppression("Table.*does not use the InnoDB storage engine. This is not compatible with Group Replication.");
--#
-- source: suite/group_replication/t/gr_suspect_member_resumes_after_expel.test:62
call mtr.add_suppression("\\[GCS\\] Unable to resolve peer address");
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_begin_transactions_rollback.test:36
CREATE TABLE t1(c1 int primary key);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_begin_transactions_rollback.test:82
INSERT INTO t1 values(1);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_begin_transactions_rollback.test:85
CREATE TABLE t2(c1 int primary key);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_begin_transactions_rollback.test:94
DO group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION");
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_channel_data.test:94
SET DEBUG_SYNC= "now wait_for signal.group_replication_wait_on_observer_trans_waiting";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_channel_data.test:106
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_wait_on_observer_trans_continue";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_channel_data.test:130
INSERT INTO t1 values(2);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_client_disconnect.test:74
SET DEBUG_SYNC = "now SIGNAL signal.primary_action_continue";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_node_kill.test:175
SET @@SESSION.sql_log_bin= 1;
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:116
CREATE TABLE test.t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT, b INT);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:118
INSERT INTO test.t1 VALUES (1, -1);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:119
INSERT INTO test.t1 VALUES (2, 3601);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:121
INSERT INTO test.t1 VALUES (4, 10000);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:122
INSERT INTO test.t1 VALUES (5, 0);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_running_transactions_timeout_option.test:123
INSERT INTO test.t1 VALUES (6, 3600);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_select_not_killed.test:39
CREATE TABLE test.t1(c1 int primary key);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_timer_check.test:40
CREATE TABLE t1 (c1 int primary key);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_timer_check.test:117
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_wait_on_transaction_monitor_end";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transaction_monitor_stop_gr.test:40
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. Member has left the group. This operation was locally aborted and for that reason terminated.");
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transaction_monitor_stop_gr.test:41
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. Primary assigned for election left the group, this operation will be aborted. No primary election was invoked under this operation.");
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback.test:66
SET DEBUG_SYNC= "now WAIT_FOR signal.trans_delegate_before_commit_before_before_call_observers_reached";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback.test:90
SET DEBUG_SYNC= "now SIGNAL signal.trans_delegate_before_commit_before_before_call_observers_waiting";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:35
CREATE TABLE t1(c1 int primary key, c2 varchar(1));
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:36
CREATE TABLE t2(c1 int primary key, c2 varchar(1));
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:85
INSERT INTO t1 VALUES (1, '');
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:236
CREATE INDEX idx1 ON t1 (c2);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:237
CREATE INDEX idx2 ON t2 (c2);
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_commit_rollback_ddl.test:304
DROP INDEX idx2 ON t2;
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_post_begin_pre_commit_committed.test:38
SET @debug_save_m1= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_post_begin_pre_commit_committed.test:48
SET @debug_save_m2= @@GLOBAL.DEBUG;
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_start_transaction_commit_rollback.test:80
SET DEBUG_SYNC="after_implicit_pre_commit SIGNAL reached_after_implicit_pre_commit WAIT_FOR continue_from_after_implicit_pre_commit";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_start_transaction_commit_rollback.test:86
SET DEBUG_SYNC= "now WAIT_FOR reached_after_implicit_pre_commit";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_transactions_start_transaction_commit_rollback.test:123
SET DEBUG_SYNC= "now SIGNAL continue_from_after_implicit_pre_commit";
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_udf_failure.test:29
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. The appointed primary for election left the group, this operation will be aborted and if present the old primary member will be re-elected. Check the group member list to see who is the primary.");
--#
-- source: suite/group_replication/t/gr_switch_primary_timeout_udf_failure.test:44
call mtr.add_suppression("Error while executing a group configuration operation: A critical error occurred during the local execution of this action. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_switch_primary_transaction_monitor_thread_fail.test:39
call mtr.add_suppression("The function 'group_replication_set_as_primary' failed. A critical error occurred during the local execution of this action. This operation ended in error as it was not possible to stop the ongoing transactions. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_switch_primary_transaction_monitor_thread_fail.test:52
call mtr.add_suppression("Error while executing a group configuration operation: A critical error occurred during the local execution of this action. This operation ended in error as it was not possible to stop the ongoing transactions. The member will now leave the group.");
--#
-- source: suite/group_replication/t/gr_table_without_primary_key.test:26
CREATE TABLE `t1` (
  `col_bit_64` bit(64),
  `col_varchar_255_utf8mb3_key` varchar(255) CHARACTER SET utf8mb3,
  `col_bigint` bigint,
  `col_varchar_255_binary_key` varchar(255) CHARACTER SET binary,
  `col_varchar_255_utf8` varchar(255) CHARACTER SET utf8mb3,
  `col_text_utf8` text CHARACTER SET utf8mb3,
  `col_set_binary_key` set ('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z')  CHARACTER SET binary,
  `col_text_binary` text CHARACTER SET binary,
  `col_varchar_255_binary` varchar(255) CHARACTER SET binary,
  `col_bigint_key` bigint,
  `col_set_utf8` set ('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') CHARACTER SET utf8mb3,
  `col_text_binary_key` text CHARACTER SET binary,
  `col_set_binary` set ('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') CHARACTER SET binary,
  `col_set_utf8mb3_key` set ('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') CHARACTER SET utf8mb3,
  `col_text_utf8mb3_key` text CHARACTER SET utf8mb3,
  `col_bit_64_key` bit(64),
  key (`col_varchar_255_utf8mb3_key`),
  key (`col_varchar_255_binary_key`),
  key (`col_set_binary_key`),
  key (`col_bigint_key`),
  key (`col_text_binary_key`(255)),
  key (`col_set_utf8mb3_key`),
  key (`col_text_utf8mb3_key` (255)),
  key (`col_bit_64_key`)
) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_table_without_primary_key.test:61
call mtr.add_suppression("Plugin group_replication reported: 'Table t1 does not have any PRIMARY KEY. This is not compatible with Group Replication.'");
--#
-- source: suite/group_replication/t/gr_table_without_primary_key.test:65
INSERT /*! IGNORE */ INTO t1 VALUES (NULL, NULL, -1188668826649100288, 'x', NULL, 'can\'t', 'p', 'didn\'t', 'we', 8, 'what', 'who', NULL, 'can', 'not', 1);
--#
-- source: suite/group_replication/t/gr_to_binlogless_slave.test:51
call mtr.add_suppression("You need to use --log-bin to make");
--#
-- source: suite/group_replication/t/gr_to_binlogless_slave.test:86
call mtr.add_suppression("\\[ERROR\\] \\[MY-[^]]*\\] \\[Repl\\] Plugin group_replication reported: 'Binlog must be enabled for Group Replication'");
--#
-- source: suite/group_replication/t/gr_transaction_data_psi_memory.test:34
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/transaction_data';
--#
-- source: suite/group_replication/t/gr_transaction_data_psi_memory.test:38
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/transaction_data';
--#
-- source: suite/group_replication/t/gr_transaction_data_psi_memory.test:55
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_apply_data_packet_after_inject_reached";
--#
-- source: suite/group_replication/t/gr_transaction_data_psi_memory.test:62
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_apply_data_packet_after_inject_continue";
--#
-- source: suite/group_replication/t/gr_transaction_data_psi_memory.test:86
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/transaction_data';
--#
-- source: suite/group_replication/t/gr_transaction_in_remote_applier_recovery.test:25
CREATE TABLE test.t1 (c1 int primary key);
--#
-- source: suite/group_replication/t/gr_transaction_limit.test:58
call mtr.add_suppression("Error on session .*. Transaction of size .* exceeds specified limit 9. To increase the limit please adjust group_replication_transaction_size_limit option.");
--#
-- source: suite/group_replication/t/gr_transaction_limit.test:59
call mtr.add_suppression("Error on session .*. Transaction of size .* exceeds specified limit 808. To increase the limit please adjust group_replication_transaction_size_limit option.");
--#
-- source: suite/group_replication/t/gr_transaction_limit.test:67
call mtr.add_suppression("Error on session .*. Transaction of size .* exceeds specified limit 1024. To increase the limit please adjust group_replication_transaction_size_limit option.");
--#
-- source: suite/group_replication/t/gr_transaction_limit.test:409
SET @group_replication_transaction_size_limit_save= @@GLOBAL.group_replication_transaction_size_limit;
--#
-- source: suite/group_replication/t/gr_udfs.test:63
SELECT group_replication_get_write_concurrency();
--#
-- source: suite/group_replication/t/gr_udfs.test:66
SELECT group_replication_set_write_concurrency(10);
--#
-- source: suite/group_replication/t/gr_udfs.test:69
SELECT group_replication_get_group_communication_protocol();
--#
-- source: suite/group_replication/t/gr_udfs.test:72
SELECT group_replication_set_group_communication_protocol("5.7.14");
--#
-- source: suite/group_replication/t/gr_udfs_charset.test:22
SELECT CHARSET(group_replication_set_communication_protocol("8.0.19"));
--#
-- source: suite/group_replication/t/gr_udfs_charset.test:23
SELECT CHARSET(group_replication_get_communication_protocol());
--#
-- source: suite/group_replication/t/gr_udfs_charset.test:24
SELECT CHARSET(group_replication_set_write_concurrency(15));
--#
-- source: suite/group_replication/t/gr_udfs_charset.test:41
SELECT CHARSET(group_replication_switch_to_multi_primary_mode());
--#
-- source: suite/group_replication/t/gr_udfs_charset.test:45
SELECT CHARSET(group_replication_get_write_concurrency());
--#
-- source: suite/group_replication/t/gr_uninstall_while_network_blocked.test:68
call mtr.add_suppression("Group Replication plugin is busy, it cannot be uninstalled. To force");
--#
-- source: suite/group_replication/t/gr_uninstall_while_network_blocked.test:74
call mtr.add_suppression("Plugin group_replication reported: 'Error while waiting for conflict detection procedure to finish on session.*");
--#
-- source: suite/group_replication/t/gr_unique_key_table_requirements.test:49
CREATE TABLE t1 (c1 INT UNIQUE KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_unique_key_table_requirements.test:52
CREATE TABLE t2 (c1 INT, KEY `c1` (`c1`)) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_unique_key_table_requirements.test:55
CREATE TABLE t3 (c1 INT UNIQUE NULL) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_user.test:25
call mtr.add_suppression(".*The group replication user is not present in the server *.*");
--#
-- source: suite/group_replication/t/gr_user.test:103
call mtr.add_suppression("On plugin shutdown it was not possible to reset the server read mode settings. Try to reset it manually.");
--#
-- source: suite/group_replication/t/gr_user_admin.test:24
create user 'foo'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:26
create user 'foo'@'fakehost', 'bar'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:35
select Host,User from mysql.user where Host='fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:39
rename user 'foo'@'fakehost' to 'foofoo'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:41
rename user 'not_exist_user1'@'fakehost' to 'foobar'@'fakehost', 'bar'@'fakehost' to 'barbar'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:43
rename user 'not_exist_user1'@'fakehost' to 'foobar'@'fakehost', 'not_exist_user2'@'fakehost' to 'barfoo'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:50
drop user 'foofoo'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:51
drop user 'foo1'@'fakehost', 'foo2'@'fakehost', 'foo3'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:53
drop user 'not_exist_user1'@'fakehost', 'barbar'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:55
drop user 'not_exist_user1'@'fakehost', 'not_exist_user2'@'fakehost';
--#
-- source: suite/group_replication/t/gr_user_admin.test:66
CREATE USER must_change2@localhost IDENTIFIED BY 'aha';
--#
-- source: suite/group_replication/t/gr_user_admin.test:67
ALTER USER must_change2@localhost PASSWORD EXPIRE;
--#
-- source: suite/group_replication/t/gr_user_admin.test:69
select Host,User,password_expired from mysql.user where user='must_change2';
--#
-- source: suite/group_replication/t/gr_user_admin.test:96
DROP USER must_change2@localhost;
--#
-- source: suite/group_replication/t/gr_validate_removed_options.test:20
SELECT @@GLOBAL.group_replication_allow_local_disjoint_gtids_join;
--#
-- source: suite/group_replication/t/gr_validate_removed_options.test:23
SET SESSION group_replication_allow_local_disjoint_gtids_join= ON;
--#
-- source: suite/group_replication/t/gr_validate_removed_options.test:26
SELECT @@SESSION.group_replication_allow_local_disjoint_gtids_join;
--#
-- source: suite/group_replication/t/gr_variables_privileges.test:33
REVOKE SUPER, SYSTEM_VARIABLES_ADMIN, SESSION_VARIABLES_ADMIN, GROUP_REPLICATION_ADMIN
 ON *.* FROM 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_variables_privileges.test:44
INSERT INTO gr_vars (var_name, var_value)
 SELECT * FROM performance_schema.global_variables
 WHERE VARIABLE_NAME LIKE '%group_replication%'
 ORDER BY VARIABLE_NAME;
--#
-- source: suite/group_replication/t/gr_variables_privileges.test:70
SET SESSION group_replication_consistency = @@SESSION.group_replication_consistency;
--#
-- source: suite/group_replication/t/gr_variables_privileges.test:107
GRANT GROUP_REPLICATION_ADMIN ON *.* TO 'no_priv_user'@localhost;
--#
-- source: suite/group_replication/t/gr_view_change_order.test:26
CREATE TABLE t1 (c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/group_replication/t/gr_view_change_uuid.test:60
SET @group_replication_view_change_uuid_save= @@GLOBAL.group_replication_view_change_uuid;
--#
-- source: suite/group_replication/t/gr_view_change_uuid_check_configuration.test:26
call mtr.add_suppression("Invalid input value for group_replication_view_change_uuid ''. Please, provide a valid UUID.");
--#
-- source: suite/group_replication/t/gr_view_change_uuid_check_configuration.test:27
call mtr.add_suppression("group_replication_group_name '.*', which is the same as group_replication_view_change_uuid. Please change group_replication_view_change_uuid to AUTOMATIC");
--#
-- source: suite/group_replication/t/gr_view_change_uuid_check_configuration.test:28
call mtr.add_suppression("group_replication_view_change_uuid is incompatible with group. group_replication_view_change_uuid.*matches server_uuid.*.");
--#
-- source: suite/group_replication/t/gr_view_change_uuid_equal_all_members.test:64
call mtr.add_suppression(".*The member is configured with a group_replication_view_change_uuid option value .* different from the group .*. The member will now exit the group.");
--#
-- source: suite/group_replication/t/gr_view_change_uuid_validation_with_anonymous_server.test:293
CALL mtr.add_suppression("Replication channel '' is configured with ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS");
--#
-- source: suite/group_replication/t/gr_view_change_uuid_validation_with_anonymous_server.test:294
CALL mtr.add_suppression("The group_replication_view_change_uuid .*. is the same as");
--#
-- source: suite/group_replication/t/gr_view_changes.test:154
INSERT INTO t1 SET c1=1;
--#
-- source: suite/group_replication/t/gr_view_changes.test:203
INSERT INTO t1 SET c1=2;
--#
-- source: suite/group_replication/t/gr_wait_for_executed_gtid_set_no_timeout.test:30
CREATE USER `ABC`;
--#
-- source: suite/group_replication/t/gr_wait_for_executed_gtid_set_no_timeout.test:56
DROP USER `ABC`;
--#
-- source: suite/group_replication/t/gr_with_credential_and_channel.test:62
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'invalid', SOURCE_PASSWORD='wrong' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_with_credential_and_channel.test:103
CHANGE REPLICATION SOURCE TO SOURCE_USER= 'regular_user_p', SOURCE_PASSWORD='password' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_with_credential_and_channel.test:131
CHANGE REPLICATION SOURCE TO SOURCE_USER = 'root' , SOURCE_PASSWORD = '' FOR CHANNEL 'group_replication_recovery';
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:28
CREATE TABLE t1 (i INT, v INT, PRIMARY KEY (i));
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:30
INSERT INTO t1 VALUES (2, 9);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:31
INSERT INTO t1 VALUES (3, 42);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:32
INSERT INTO t1 VALUES (4, 201);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:53
call mtr.add_suppression("Could not execute Write_rows event on table test.t2; Duplicate entry '11'*");
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:127
SELECT group_replication_get_write_concurrency(1);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:130
SELECT group_replication_get_write_concurrency(1.1);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:133
SELECT group_replication_get_write_concurrency("hehe");
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:136
SELECT group_replication_get_write_concurrency(NULL);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:141
SELECT group_replication_set_write_concurrency();
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:144
SELECT group_replication_set_write_concurrency(NULL);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:147
SELECT group_replication_set_write_concurrency(1.1);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:150
SELECT group_replication_set_write_concurrency("hehe");
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:154
SELECT group_replication_set_write_concurrency(9);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:157
SELECT group_replication_set_write_concurrency(4097);
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:163
SELECT group_replication_set_write_concurrency(v) FROM test.t1 WHERE i=1;
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:167
SELECT group_replication_set_write_concurrency(v) FROM test.t1 WHERE i=2;
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:170
SELECT group_replication_set_write_concurrency(v) FROM test.t1 WHERE i=3;
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:174
SELECT group_replication_set_write_concurrency(v) FROM test.t1 WHERE i=4;
--#
-- source: suite/group_replication/t/gr_write_concurrency.test:226
INSERT INTO t2 values(11);
--#
-- source: suite/group_replication/t/gr_write_concurrency_privilege.test:38
SELECT group_replication_set_write_concurrency(42);
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:33
SELECT * FROM performance_schema.setup_instruments WHERE NAME LIKE 'memory/group_rpl/write_set_encoded';
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:37
SELECT EVENT_NAME FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/write_set_encoded';
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:54
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_after_add_write_set_reached";
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:62
SET DEBUG_SYNC= "now SIGNAL signal.group_replication_after_add_write_set_continue";
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:63
SET DEBUG_SYNC= "now WAIT_FOR signal.group_replication_after_before_commit_hook_reached";
--#
-- source: suite/group_replication/t/gr_write_set_encoded_psi_memory.test:95
SELECT EVENT_NAME, CURRENT_NUMBER_OF_BYTES_USED FROM performance_schema.memory_summary_global_by_event_name WHERE EVENT_NAME LIKE 'memory/group_rpl/write_set_encoded';
--#
-- source: suite/group_replication/t/gr_xa.test:81
XA PREPARE 'trx2';
--#
-- source: suite/group_replication/t/gr_xa.test:83
XA ROLLBACK 'trx2';
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:119
SET @group_replication_auto_increment_increment_save= @@GLOBAL.group_replication_auto_increment_increment;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:120
SET @group_replication_components_stop_timeout_save= @@GLOBAL.group_replication_components_stop_timeout;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:121
SET @group_replication_compression_threshold_save= @@GLOBAL.group_replication_compression_threshold;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:122
SET @group_replication_enforce_update_everywhere_checks_save= @@GLOBAL.group_replication_enforce_update_everywhere_checks;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:126
SET @group_replication_group_name_save= @@GLOBAL.group_replication_group_name;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:128
SET @group_replication_group_seeds_save= @@GLOBAL.group_replication_group_seeds;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:129
SET @group_replication_local_address_save= @@GLOBAL.group_replication_local_address;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:134
SET @group_replication_recovery_ssl_capath_save= @@GLOBAL.group_replication_recovery_ssl_capath;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:137
SET @group_replication_recovery_ssl_crl_save= @@GLOBAL.group_replication_recovery_ssl_crl;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:138
SET @group_replication_recovery_ssl_crlpath_save= @@GLOBAL.group_replication_recovery_ssl_crlpath;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:140
SET @group_replication_recovery_ssl_verify_server_cert_save= @@GLOBAL.group_replication_recovery_ssl_verify_server_cert;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:142
SET @group_replication_single_primary_mode_save= @@GLOBAL.group_replication_single_primary_mode;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:144
SET @group_replication_start_on_boot_save= @@GLOBAL.group_replication_start_on_boot;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:145
SET @group_replication_recovery_public_key_path_save= @@GLOBAL.group_replication_recovery_public_key_path;
--#
-- source: suite/group_replication/t/gr_xplugin_global_variables.test:146
SET @group_replication_recovery_get_public_key_save= @@GLOBAL.group_replication_recovery_get_public_key;
--#
-- source: suite/group_replication/t/group_replication.test:28
call mtr.add_suppression("The group_replication_group_name *.*");
--#
-- source: suite/group_replication/t/ssl_dynamic_gr.test:14
SET @orig_group_replication_recovery_ssl_ca= @@global.group_replication_recovery_ssl_ca;
--#
-- source: suite/group_replication/t/ssl_dynamic_gr.test:15
SET @orig_group_replication_recovery_ssl_cert= @@global.group_replication_recovery_ssl_cert;
--#
-- source: suite/group_replication/t/ssl_dynamic_gr.test:16
SET @orig_group_replication_recovery_ssl_key= @@global.group_replication_recovery_ssl_key;
--#
-- source: suite/group_replication/t/ssl_dynamic_gr.test:29
SELECT @@global.group_replication_recovery_ssl_ca = @orig_group_replication_recovery_ssl_ca,
       @@global.group_replication_recovery_ssl_cert = @orig_group_replication_recovery_ssl_cert,
       @@global.group_replication_recovery_ssl_key = @orig_group_replication_recovery_ssl_key;
--#
-- source: suite/group_replication/t/utf8alias.test:49
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 NOT NULL PRIMARY KEY,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/group_replication/t/utf8alias.test:85
CREATE TABLE t2(
  a CHAR(42) CHARACTER SET UTF8 NOT NULL PRIMARY KEY,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--#
-- source: suite/information_schema/t/applicable_roles.test:6
SET @save_activate_mandatory_roles = @@global.activate_mandatory_roles;
--#
-- source: suite/information_schema/t/applicable_roles.test:18
SELECT
  USER,            
  HOST,            
  GRANTEE,         
  GRANTEE_HOST,    
  ROLE_NAME,       
  ROLE_HOST,       
  IS_GRANTABLE,    
  IS_DEFAULT,      
  IS_MANDATORY     
FROM INFORMATION_SCHEMA.APPLICABLE_ROLES;
--#
-- source: suite/information_schema/t/applicable_roles.test:29
SELECT * FROM INFORMATION_SCHEMA.ADMINISTRABLE_ROLE_AUTHORIZATIONS;
--#
-- source: suite/information_schema/t/applicable_roles.test:92
SET DEFAULT ROLE hr_access TO lead_user2;
--#
-- source: suite/information_schema/t/applicable_roles.test:99
SET DEFAULT ROLE NONE TO lead_user1;
--#
-- source: suite/information_schema/t/applicable_roles.test:131
INSERT INTO mysql.role_edges (FROM_USER,FROM_HOST,TO_USER,TO_HOST)
  VALUES('project_lead','%','updater','%');
--#
-- source: suite/information_schema/t/applicable_roles.test:142
REVOKE project_lead FROM updater;
--#
-- source: suite/information_schema/t/applicable_roles.test:148
CREATE USER u1 IDENTIFIED BY 'foo';
--#
-- source: suite/information_schema/t/applicable_roles.test:151
GRANT SELECT ON test.* TO u1;
--#
-- source: suite/information_schema/t/applicable_roles.test:154
GRANT r1 TO u1 WITH ADMIN OPTION;
--#
-- source: suite/information_schema/t/applicable_roles.test:159
SELECT * FROM INFORMATION_SCHEMA.APPLICABLE_ROLES;
--#
-- source: suite/information_schema/t/applicable_roles_debug.test:17
SELECT * FROM INFORMATION_SCHEMA.ENABLED_ROLES;
--#
-- source: suite/information_schema/t/applicable_roles_debug.test:22
SELECT * FROM INFORMATION_SCHEMA.APPLICABLE_ROLES ORDER BY GRANTEE, ROLE_NAME;
--#
-- source: suite/information_schema/t/enabled_roles.test:67
CREATE USER lead_user3 IDENTIFIED BY 'foo' DEFAULT ROLE task2;
--#
-- source: suite/information_schema/t/enabled_roles.test:68
GRANT SELECT ON test.* TO lead_user3;
--#
-- source: suite/information_schema/t/enabled_roles.test:69
GRANT task2 TO lead_user3;
--#
-- source: suite/information_schema/t/enabled_roles.test:74
ALTER USER lead_user3 DEFAULT ROLE NONE;
--#
-- source: suite/information_schema/t/enabled_roles.test:76
ALTER USER lead_user3 DEFAULT ROLE task2;
--#
-- source: suite/information_schema/t/enabled_roles.test:78
DROP USER lead_user3;
--#
-- source: suite/information_schema/t/information_schema_db.test:11
drop view if exists v1,v2;
--#
-- source: suite/information_schema/t/information_schema_db.test:19
show tables where Tables_in_INFORMATION_SCHEMA NOT LIKE 'INNODB%' and Tables_in_INFORMATION_SCHEMA NOT LIKE 'ndb%';
--#
-- source: suite/information_schema/t/information_schema_db.test:22
show tables from INFORMATION_SCHEMA like 'T%';
--#
-- source: suite/information_schema/t/information_schema_db.test:23
create database `inf%`;
--#
-- source: suite/information_schema/t/information_schema_db.test:24
create database mbase;
--#
-- source: suite/information_schema/t/information_schema_db.test:25
use `inf%`;
--#
-- source: suite/information_schema/t/information_schema_db.test:38
grant all privileges on `inf%`.* to 'mysqltest_1'@'localhost';
--#
-- source: suite/information_schema/t/information_schema_db.test:39
grant all privileges on `mbase`.* to 'mysqltest_1'@'localhost';
--#
-- source: suite/information_schema/t/information_schema_db.test:42
create function func1(curr_int int) returns int
begin
  declare ret_val int;
  select max(f1) from t1 into ret_val;
  return ret_val;
end|
delimiter ;|
create view v1 as select f1 from t1 where f1 = func1(f1);
create function func2() returns int return 1;

use mbase;
delimiter;
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:8
CREATE TABLE t1 (c1 INT, c2 TEXT);
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:9
INSERT INTO t1 VALUES (1, "one"), (2, "two"), (3, "three");
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:10
SET DEBUG_SYNC = 'alter_table_inplace_after_lock_downgrade SIGNAL downgraded WAIT_FOR can_go';
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:13
SET DEBUG_SYNC = 'now WAIT_FOR downgraded';
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:15
SET DEBUG_SYNC = 'now SIGNAL can_go';
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:33
call mtr.add_suppression("\\[Warning\\] \\[MY-011996\\] \\[InnoDB\\] Tablespace for table `[^`]*`.`t1` is set as discarded.");
--#
-- source: suite/innodb/t/accessing_table_during_fulltext_creation.test:36
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot add field.*");
--#
-- source: suite/innodb/t/add_foreign_key.test:7
CREATE TABLE `parent` (`parent_id` INT, PRIMARY KEY (`parent_id`));
--#
-- source: suite/innodb/t/add_foreign_key.test:8
CREATE TABLE `child1` (`id` INT ,`child1_fk1` INT, `child1_fk2` INT,
PRIMARY KEY (`id`));
--#
-- source: suite/innodb/t/add_foreign_key.test:10
CREATE TABLE `child2` (`id` INT, `child2_fk1` INT, `child2_fk2` INT,
PRIMARY KEY (`id`));
--#
-- source: suite/innodb/t/add_foreign_key.test:12
CREATE TABLE `child3` (`id` INT , `child3_fk1` INT, PRIMARY KEY (`id`));
--#
-- source: suite/innodb/t/add_foreign_key.test:13
ALTER TABLE `child1` ADD FOREIGN KEY (`child1_fk1`) REFERENCES `parent`
(`parent_id`);
--#
-- source: suite/innodb/t/add_foreign_key.test:17
ALTER TABLE `child1` ADD FOREIGN KEY (`child1_fk2`) REFERENCES `parent`
(`parent_id`);
--#
-- source: suite/innodb/t/add_foreign_key.test:20
ALTER TABLE `child2` ADD FOREIGN KEY (`child2_fk1`) REFERENCES `parent`
(`parent_id`);
--#
-- source: suite/innodb/t/add_foreign_key.test:23
ALTER TABLE `child2` ADD FOREIGN KEY (`child2_fk2`) REFERENCES `parent`
(`parent_id`);
--#
-- source: suite/innodb/t/add_foreign_key.test:26
ALTER TABLE `child3` ADD FOREIGN KEY (`child3_fk1`) REFERENCES `parent`
(`parent_id`);
--#
-- source: suite/innodb/t/add_foreign_key.test:37
drop table child3, child2, child1, parent;
--#
-- source: suite/innodb/t/ahi_persist_during_buf_pool_resize.test:11
SET @old_debug = @@global.debug;
--#
-- source: suite/innodb/t/ahi_persist_during_buf_pool_resize.test:12
SET @old_innodb_adaptive_hash_index = @@global.innodb_adaptive_hash_index;
--#
-- source: suite/innodb/t/ahi_persist_during_buf_pool_resize.test:13
SET @old_innodb_buffer_pool_size = @@global.innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/ahi_persist_during_buf_pool_resize.test:14
SET @new_innodb_buffer_pool_size = 2 * @old_innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/alter-compressed.test:7
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 varchar(20)) KEY_BLOCK_SIZE=1 ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/alter-compressed.test:20
ALTER TABLE t1 ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:5
SET SESSION optimizer_switch =
  'engine_condition_pushdown=off,index_condition_pushdown=off,mrr=off,batched_key_access=on';
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:9
CREATE TABLE t0 (
  a INT
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:26
INSERT INTO t1 VALUES (0,1),(1,1),(2,0),(1500,1);
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:33
EXPLAIN SELECT   1
  FROM t0 STRAIGHT_JOIN t1 ON (t1.c0 = 0)
 WHERE t1.c1;
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:37
SELECT   1
  FROM t0 STRAIGHT_JOIN t1 ON (t1.c0 = 0)
 WHERE t1.c1;
--#
-- source: suite/innodb/t/alter_add_pk_pq_crash.test:41
ALTER TABLE t1 ADD PRIMARY KEY (c0);
--#
-- source: suite/innodb/t/alter_crash.test:8
call mtr.add_suppression(' Cannot find a free slot for an undo log');
--#
-- source: suite/innodb/t/alter_crash.test:9
call mtr.add_suppression(' ddl_rename_index_to_add failed with error 47');
--#
-- source: suite/innodb/t/alter_crash.test:10
call mtr.add_suppression(' Flagged corruption of `c[23]`');
--#
-- source: suite/innodb/t/alter_crash.test:11
call mtr.add_suppression(' Index `c[23]` .*is corrupted');
--#
-- source: suite/innodb/t/alter_crash.test:18
CREATE TABLE t1(c1 INT PRIMARY KEY, c2 CHAR(1), c3 INT UNSIGNED) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_crash.test:20
SET DEBUG='+d,ib_create_table_fail_too_many_trx';
--#
-- source: suite/innodb/t/alter_crash.test:22
ALTER TABLE t1 ADD INDEX (c2), ADD INDEX (c3);
--#
-- source: suite/innodb/t/alter_crash.test:24
SET DEBUG='-d,ib_create_table_fail_too_many_trx';
--#
-- source: suite/innodb/t/alter_crash.test:28
SET DEBUG='+d,dict_set_index_corrupted';
--#
-- source: suite/innodb/t/alter_crash.test:34
ALTER TABLE t1 DROP INDEX c2;
--#
-- source: suite/innodb/t/alter_crash.test:39
ALTER TABLE t1 ADD INDEX (c2,c3);
--#
-- source: suite/innodb/t/alter_crash.test:41
ALTER TABLE t1 CHANGE c3 c3 INT NOT NULL;
--#
-- source: suite/innodb/t/alter_crash.test:56
CREATE TABLE t1 (f1 INT NOT NULL, f2 INT NOT NULL) ENGINE=innodb;
--#
-- source: suite/innodb/t/alter_crash.test:58
SET DEBUG='d,innodb_alter_commit_crash_after_commit';
--#
-- source: suite/innodb/t/alter_datadir_path.test:63
CREATE DATABASE dbtest;
--#
-- source: suite/innodb/t/alter_datadir_path.test:64
USE dbtest;
--#
-- source: suite/innodb/t/alter_datadir_path.test:67
CREATE TABLE `t1a` (`c1` INT);
--#
-- source: suite/innodb/t/alter_datadir_path.test:68
CREATE TABLE `t1b` (`c1` INT);
--#
-- source: suite/innodb/t/alter_datadir_path.test:69
CREATE TABLE `t1c` (`c1` INT);
--#
-- source: suite/innodb/t/alter_datadir_path.test:147
ALTER TABLE dbtest.t1a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:148
ALTER TABLE dbtest.t1b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:149
ALTER TABLE dbtest.t1c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:151
ALTER TABLE dbtest.t2a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:152
ALTER TABLE dbtest.t2b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:153
ALTER TABLE dbtest.t2c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:155
ALTER TABLE dbtest.t3a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:156
ALTER TABLE dbtest.t3b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:157
ALTER TABLE dbtest.t3c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:159
ALTER TABLE dbtest.t4a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:160
ALTER TABLE dbtest.t4b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:161
ALTER TABLE dbtest.t4c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:163
ALTER TABLE dbtest.t5a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:164
ALTER TABLE dbtest.t5b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:165
ALTER TABLE dbtest.t5c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:167
ALTER TABLE dbtest.t6a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:168
ALTER TABLE dbtest.t6b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:169
ALTER TABLE dbtest.t6c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:214
DROP TABLE dbtest.t1a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:215
DROP TABLE dbtest.t1b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:216
DROP TABLE dbtest.t1c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:217
DROP TABLE dbtest.t2a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:218
DROP TABLE dbtest.t2b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:219
DROP TABLE dbtest.t2c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:220
DROP TABLE dbtest.t3a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:221
DROP TABLE dbtest.t3b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:222
DROP TABLE dbtest.t3c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:223
DROP TABLE dbtest.t4a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:224
DROP TABLE dbtest.t4b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:225
DROP TABLE dbtest.t4c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:226
DROP TABLE dbtest.t5a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:227
DROP TABLE dbtest.t5b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:228
DROP TABLE dbtest.t5c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:229
DROP TABLE dbtest.t6a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:230
DROP TABLE dbtest.t6b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:231
DROP TABLE dbtest.t6c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:268
ALTER TABLE dbtest.t7a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:269
ALTER TABLE dbtest.t7b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:270
ALTER TABLE dbtest.t7c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:281
DROP TABLE dbtest.t7a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:282
DROP TABLE dbtest.t7b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:283
DROP TABLE dbtest.t7c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:325
ALTER TABLE dbtest.t8a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:326
ALTER TABLE dbtest.t8b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:327
ALTER TABLE dbtest.t8c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:328
ALTER TABLE dbtest.t8d FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:383
DROP TABLE dbtest.t8a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:384
DROP TABLE dbtest.t8b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:385
DROP TABLE dbtest.t8c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:386
DROP TABLE dbtest.t8d;
--#
-- source: suite/innodb/t/alter_datadir_path.test:425
ALTER TABLE dbtest.t9a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:426
ALTER TABLE dbtest.t9b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path.test:427
ALTER TABLE dbtest.t9c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_datadir_path.test:438
DROP TABLE dbtest.t9a;
--#
-- source: suite/innodb/t/alter_datadir_path.test:439
DROP TABLE dbtest.t9b;
--#
-- source: suite/innodb/t/alter_datadir_path.test:440
DROP TABLE dbtest.t9c;
--#
-- source: suite/innodb/t/alter_datadir_path.test:441
DROP DATABASE dbtest;
--#
-- source: suite/innodb/t/alter_datadir_path_on_upgrade.test:56
ALTER TABLE test_upgsc.t7a FORCE;
--#
-- source: suite/innodb/t/alter_datadir_path_on_upgrade.test:57
ALTER TABLE test_upgsc.t7b FORCE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_datadir_path_on_upgrade.test:58
ALTER TABLE test_upgsc.t7c FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:8
call mtr.add_suppression("Failed to load table");
--#
-- source: suite/innodb/t/alter_foreign_crash.test:10
create database bug;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:11
use bug;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:13
create table parent(a serial) engine=innodb;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:16
insert into parent values(1);
--#
-- source: suite/innodb/t/alter_foreign_crash.test:17
insert into child values(1);
--#
-- source: suite/innodb/t/alter_foreign_crash.test:20
SET DEBUG_SYNC='innodb_rename_table_ready SIGNAL s1 WAIT_FOR s2 EXECUTE 2';
--#
-- source: suite/innodb/t/alter_foreign_crash.test:24
SET DEBUG_SYNC='now SIGNAL s2 WAIT_FOR s1';
--#
-- source: suite/innodb/t/alter_foreign_crash.test:29
alter table parent row_format=dynamic;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:31
drop table child;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:32
drop table parent;
--#
-- source: suite/innodb/t/alter_foreign_crash.test:33
drop database bug;
--#
-- source: suite/innodb/t/alter_kill.test:10
call mtr.add_suppression("innodb_force_recovery is on.");
--#
-- source: suite/innodb/t/alter_kill.test:11
call mtr.add_suppression("Tablespace open failed for.*bug16720368");
--#
-- source: suite/innodb/t/alter_kill.test:12
call mtr.add_suppression("Failed to find tablespace.*bug16720368");
--#
-- source: suite/innodb/t/alter_kill.test:13
call mtr.add_suppression("Header page contains inconsistent data in .*bug16720368.ibd");
--#
-- source: suite/innodb/t/alter_kill.test:14
call mtr.add_suppression("Corrupted page.*could not be found in the doublewrite buffer");
--#
-- source: suite/innodb/t/alter_kill.test:15
call mtr.add_suppression("Could not find.*test/bug16720368");
--#
-- source: suite/innodb/t/alter_kill.test:16
call mtr.add_suppression(".*test.*bug16720368.*missing");
--#
-- source: suite/innodb/t/alter_kill.test:17
call mtr.add_suppression("Ignoring tablespace `test/bug16720368` because it could not be opened");
--#
-- source: suite/innodb/t/alter_kill.test:19
call mtr.add_suppression("Operating system error.*in a file operation");
--#
-- source: suite/innodb/t/alter_kill.test:20
call mtr.add_suppression("Error number 22 means 'Invalid argument'");
--#
-- source: suite/innodb/t/alter_kill.test:21
call mtr.add_suppression("\(The error means\|If you are\)");
--#
-- source: suite/innodb/t/alter_kill.test:22
call mtr.add_suppression("Skip re-populating collations and character sets tables in InnoDB read-only mode.");
--#
-- source: suite/innodb/t/alter_kill.test:23
call mtr.add_suppression("Error number [0-9]* means 'Resource temporarily unavailable'");
--#
-- source: suite/innodb/t/alter_kill.test:24
call mtr.add_suppression("Skip updating information_schema metadata in InnoDB read-only mode.");
--#
-- source: suite/innodb/t/alter_kill.test:25
call mtr.add_suppression(".*MY-\d+.* Tablespace [0-9]+, name 'test.*bug16720368', unable to open file '.*test.*bug16720368.ibd' - Data structure corruption");
--#
-- source: suite/innodb/t/alter_kill.test:26
call mtr.add_suppression("Skipped updating resource group metadata in InnoDB read only mode.");
--#
-- source: suite/innodb/t/alter_kill.test:35
CREATE TABLE bug16720368_1 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_kill.test:38
CREATE TABLE bug16720368 (a INT PRIMARY KEY, b INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_kill.test:39
INSERT INTO bug16720368 (a) VALUES (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: suite/innodb/t/alter_kill.test:64
SELECT COUNT(*) FROM bug16720368;
--#
-- source: suite/innodb/t/alter_kill.test:66
INSERT INTO bug16720368_1 VALUES(1);
--#
-- source: suite/innodb/t/alter_kill.test:75
INSERT INTO bug16720368 VALUES(0,1);
--#
-- source: suite/innodb/t/alter_kill.test:111
INSERT INTO bug16720368 VALUES(9,1);
--#
-- source: suite/innodb/t/alter_kill.test:114
DROP TABLE bug16720368, bug16720368_1;
--#
-- source: suite/innodb/t/alter_kill.test:123
CREATE TEMPORARY TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_kill.test:125
INSERT INTO t1 VALUES(42);
--#
-- source: suite/innodb/t/alter_kill.test:129
CREATE TABLE bug16735660 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_kill.test:132
INSERT INTO bug16735660 VALUES(1),(2),(3);
--#
-- source: suite/innodb/t/alter_kill.test:156
SELECT * FROM bug16735660;
--#
-- source: suite/innodb/t/alter_kill.test:162
DROP TABLE bug16735660;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:8
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:9
INSERT INTO t1 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:11
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:12
INSERT INTO t2 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:14
CREATE TABLE t3 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:15
INSERT INTO t3 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:17
CREATE TABLE t4 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:18
INSERT INTO t4 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:21
CREATE TABLE `t_.._a` (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:22
INSERT INTO `t_.._a` VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:24
CREATE TABLE `t_.._b` (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:25
INSERT INTO `t_.._b` VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:35
ALTER TABLE t3 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:36
ALTER TABLE t4 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:37
ALTER TABLE `t_.._b` DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:57
SELECT * FROM `t_.._a`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:60
SELECT * FROM `t_.._b`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:67
ALTER TABLE t1 TABLESPACE innodb_system, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:70
ALTER TABLE t2 TABLESPACE innodb_system, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:73
ALTER TABLE t3 TABLESPACE innodb_system, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:76
ALTER TABLE t4 TABLESPACE innodb_system, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:84
ALTER TABLE t1 TABLESPACE ts1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:87
ALTER TABLE t2 TABLESPACE ts1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:90
ALTER TABLE t3 TABLESPACE ts1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:93
ALTER TABLE t4 TABLESPACE ts1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:100
ALTER TABLE t1 ADD INDEX (a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:103
ALTER TABLE t2 ADD INDEX (a), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:106
ALTER TABLE t3 ADD INDEX (a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:109
ALTER TABLE t4 ADD INDEX (a), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:116
ALTER TABLE t1 DROP INDEX c2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:119
ALTER TABLE t2 DROP INDEX c2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:122
ALTER TABLE t3 DROP INDEX c2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:125
ALTER TABLE t4 DROP INDEX c2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:132
ALTER TABLE t1 ADD COLUMN c3 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:135
ALTER TABLE t2 ADD COLUMN c3 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:138
ALTER TABLE t3 ADD COLUMN c3 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:141
ALTER TABLE t4 ADD COLUMN c3 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:148
ALTER TABLE t1 DROP COLUMN ct, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:151
ALTER TABLE t2 DROP COLUMN ct, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:154
ALTER TABLE t3 DROP COLUMN ct, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:157
ALTER TABLE t4 DROP COLUMN ct, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:164
ALTER TABLE t1 ALTER c2 DROP DEFAULT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:167
ALTER TABLE t2 ALTER c2 DROP DEFAULT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:170
ALTER TABLE t3 ALTER c2 DROP DEFAULT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:173
ALTER TABLE t4 ALTER c2 DROP DEFAULT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:180
ALTER TABLE t1 ALTER c2 SET DEFAULT 42, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:183
ALTER TABLE t2 ALTER c2 SET DEFAULT 42, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:186
ALTER TABLE t3 ALTER c2 SET DEFAULT 42, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:189
ALTER TABLE t4 ALTER c2 SET DEFAULT 42, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:197
ALTER TABLE t1 ADD FULLTEXT INDEX (ct), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:200
ALTER TABLE t2 ADD FULLTEXT INDEX (ct), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:203
ALTER TABLE t3 ADD FULLTEXT INDEX (ct), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:206
ALTER TABLE t4 ADD FULLTEXT INDEX (ct), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:213
ALTER TABLE t1 CHANGE c2 c2 INT AFTER c1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:216
ALTER TABLE t2 CHANGE c2 c2 INT AFTER c1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:219
ALTER TABLE t3 CHANGE c2 c2 INT AFTER c1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:222
ALTER TABLE t4 CHANGE c2 c2 INT AFTER c1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:229
ALTER TABLE t1 CHANGE c1 c1 INT FIRST, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:232
ALTER TABLE t2 CHANGE c1 c1 INT FIRST, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:235
ALTER TABLE t3 CHANGE c1 c1 INT FIRST, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:238
ALTER TABLE t4 CHANGE c1 c1 INT FIRST, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:245
ALTER TABLE t1 CHANGE c2 c3 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:248
ALTER TABLE t2 CHANGE c2 c3 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:251
ALTER TABLE t3 CHANGE c2 c3 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:254
ALTER TABLE t4 CHANGE c2 c3 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:261
ALTER TABLE t1 ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:264
ALTER TABLE t2 ROW_FORMAT=REDUNDANT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:267
ALTER TABLE t3 ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:270
ALTER TABLE t4 ROW_FORMAT=REDUNDANT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:277
ALTER TABLE t1 RENAME TO t11, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:280
ALTER TABLE t2 RENAME TO t22, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:283
ALTER TABLE t3 RENAME TO t33, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:284
ALTER TABLE t33 RENAME TO t3, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:287
ALTER TABLE t4 RENAME TO t44, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:305
SHOW CREATE TABLE `t_.._a`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:307
SHOW CREATE TABLE `t_.._b`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:316
DROP TABLE `t_.._a`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:317
DROP TABLE `t_.._b`;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:327
CREATE TABLE t5 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:328
CREATE TABLE t6 (c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT, INDEX(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:333
INSERT INTO t5 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:334
INSERT INTO t6 VALUES (1, 1, 'one'), (2, 2, 'two'), (3, 3, 'three');
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:335
CREATE TABLE t1p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:336
CREATE TABLE t2p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:337
CREATE TABLE t3p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:338
CREATE TABLE t4p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:339
CREATE TABLE t5p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:340
CREATE TABLE t6p LIKE t1;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:355
CREATE TABLE t1c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t1c2 FOREIGN KEY (c2) REFERENCES t1(c2),
		  CONSTRAINT t1c3 FOREIGN KEY (c3) REFERENCES t1p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:358
CREATE TABLE t2c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t2c2 FOREIGN KEY (c2) REFERENCES t2(c2),
		  CONSTRAINT t2c3 FOREIGN KEY (c3) REFERENCES t2p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:361
CREATE TABLE t3c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t3c2 FOREIGN KEY (c2) REFERENCES t3(c2),
		  CONSTRAINT t3c3 FOREIGN KEY (c3) REFERENCES t3p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:364
CREATE TABLE t4c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t4c2 FOREIGN KEY (c2) REFERENCES t4(c2),
		  CONSTRAINT t4c3 FOREIGN KEY (c3) REFERENCES t4p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:367
CREATE TABLE t5c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t5c2 FOREIGN KEY (c2) REFERENCES t5(c2),
		  CONSTRAINT t5c3 FOREIGN KEY (c3) REFERENCES t5p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:370
CREATE TABLE t6c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t6c2 FOREIGN KEY (c2) REFERENCES t6(c2),
		  CONSTRAINT t6c3 FOREIGN KEY (c3) REFERENCES t6p(c2));
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:388
ALTER TABLE t5 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:394
ALTER TABLE t1c DROP FOREIGN KEY t1c2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:395
ALTER TABLE t2c DROP FOREIGN KEY t2c2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:396
ALTER TABLE t3c DROP FOREIGN KEY t3c2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:397
ALTER TABLE t4c DROP FOREIGN KEY t4c2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:398
ALTER TABLE t5c DROP FOREIGN KEY t5c2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:399
ALTER TABLE t6c DROP FOREIGN KEY t6c2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:411
DROP TABLE t1c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:412
DROP TABLE t2c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:413
DROP TABLE t3c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:414
DROP TABLE t4c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:415
DROP TABLE t5c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:416
DROP TABLE t6c;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:417
DROP TABLE t1p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:418
DROP TABLE t2p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:419
DROP TABLE t3p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:420
DROP TABLE t4p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:421
DROP TABLE t5p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:422
DROP TABLE t6p;
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:427
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace for table `test`.`.*` is set as discarded");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:429
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot calculate statistics for table `test`\.`.*` because the \.ibd file is missing");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:430
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot delete tablespace [0-9]+ in DISCARD TABLESPACE: Tablespace not found");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:431
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Ignoring tablespace .* because it could not be opened");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:432
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot delete tablespace [0-9]+ because it is not found in the tablespace memory cache");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:433
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot open datafile for read-only:");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:434
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Could not find a valid tablespace file for");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:435
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to find tablespace for table `test`.`.*` in the cache");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:436
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* If you are installing InnoDB, remember that you must create directories yourself, InnoDB does not create them.");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:437
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Operating system error number 2 in a file operation.");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:438
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Tablespace open failed for `test`\.`t`, ignored");
--#
-- source: suite/innodb/t/alter_missing_tablespace.test:439
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The error means the system cannot find the path specified.");
--#
-- source: suite/innodb/t/alter_multivalue.test:1
SET @@cte_max_recursion_depth := 10000;
--#
-- source: suite/innodb/t/alter_multivalue.test:3
DROP TABLE IF EXISTS test;
--#
-- source: suite/innodb/t/alter_multivalue.test:5
CREATE TABLE test (id INT, json_value JSON);
--#
-- source: suite/innodb/t/alter_multivalue.test:8
INSERT INTO test (id, json_value)
WITH RECURSIVE cte AS (
    SELECT 1 id
UNION ALL
SELECT 1 + id FROM cte WHERE id < @@cte_max_recursion_depth
)
SELECT id,
       JSON_ARRAY(CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED),
                  CAST(@seed := (@seed * 73127 + 36671) % 99053 AS UNSIGNED))
FROM cte
WHERE (@seed := 0) = 0
ORDER BY id;
--#
-- source: suite/innodb/t/alter_multivalue.test:29
SELECT id, CAST(json_value AS CHAR) json_value FROM test ORDER BY id LIMIT 20;
--#
-- source: suite/innodb/t/alter_multivalue.test:32
SET @random_value := 37947;
