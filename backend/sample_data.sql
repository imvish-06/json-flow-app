-- ============================================
-- Sample Data Insertion Script
-- Generated from Sample_JSON.json (Job ID: 68)
-- ============================================

USE media_processing_db;

-- Disable foreign key checks for easier insertion
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- 1. Input Group Configuration
-- ============================================

-- Input Group
INSERT INTO pfmt_input_group (pfmt_input_group_id, num_input, pfmt_input_id) 
VALUES (68, 1, '77');

-- Input
INSERT INTO pfmt_input (pfmt_input_id, pfmt_input_group_id, num_stream, num_track, track_name, pfmt_input_stream_id, pfmt_input_switcher_id)
VALUES (77, 68, 1, 2, '1_Video,1_Audio', 78, 77);

-- Input Switcher
INSERT INTO pfmt_input_switcher (pfmt_input_switcher_id, active_id, failure_type, failure_timeout, switch_revert, switch_schedule, pf_reserved_param_id, active_index)
VALUES (77, 78, 'UNDERFLOW', 3, 0, 0, 0, 0);

-- Video Info
INSERT INTO gstaf_video_info (gstaf_video_info_id) VALUES (73);

-- Audio Info
INSERT INTO gstaf_audio_info (gstaf_audio_info_id, audio_rate, audio_channel, audio_format)
VALUES (53, 48000, 2, 'S16LE');

-- Source - Multi Test Pattern
INSERT INTO gstaf_src (gstaf_src_id, src_type, src_name, src_id, reconnect_interval, reconnect_count, initial_reconnect_count)
VALUES (180, 'MULTI_TEST', 'test_pattern_1', 53, 3000, 0, 0);

INSERT INTO gstaf_src_multi (gstaf_src_multi_id, num_src, gstaf_src_id)
VALUES (53, 2, '178,179');

-- Video Test Pattern Source
INSERT INTO gstaf_src (gstaf_src_id, src_type, src_name, src_id, reconnect_interval, reconnect_count)
VALUES (178, 'VIDEO_TEST_PATTERN', 'test_pattern_1', 53, 3000, 0);

INSERT INTO gstaf_src_raw_video_test_pattern (gstaf_src_raw_video_test_pattern_id, gstaf_src_id, video_mode, video_pattern, video_speed, gstaf_video_info_id, gstaf_video_overlay_id)
VALUES (53, 178, '1080@50i', 'smpte', 0, 73, 0);

-- Audio Test Pattern Source
INSERT INTO gstaf_src (gstaf_src_id, src_type, src_name, src_id, reconnect_interval, reconnect_count)
VALUES (179, 'RAW_AUDIO_TEST_PATTERN', 'test_pattern_1', 53, 3000, 0);

INSERT INTO gstaf_src_raw_audio_test_pattern (gstaf_src_raw_audio_test_pattern_id, gstaf_src_id, audio_pattern, gstaf_audio_info_id)
VALUES (53, 179, 'sine', 53);

-- Format Depacketizer
INSERT INTO gstaf_format_depacketizer (gstaf_format_depacketizer_id, depacketizer_type, depacketizer_specific_id)
VALUES (78, 'NONE', 0);

-- Format Demux
INSERT INTO gstaf_format_demux (gstaf_format_demux_id, demux_format, jitter_correction, num_program, enable_hw_decode, gstaf_format_demux_program_id)
VALUES (78, 'NONE', 0, 1, 0, 78);

INSERT INTO gstaf_format_demux_program (gstaf_format_demux_program_id, gstaf_format_demux_id, program_number, program_name, sync_type, latency, cc_error_threshold, cc_error_window, num_demux_track, gstaf_format_demux_pes_id)
VALUES (78, 78, 'NA', 'NA1', 'PCR', 700, 50, -1, 2, '155,156');

-- Video Track
INSERT INTO gstaf_format_demux_pes (gstaf_format_demux_pes_id, gstaf_format_demux_program_id, track_pid, passthrough, sync_offset, track_name, track_type)
VALUES (155, 78, 'NA', 0, 0, '1_Video', 'VIDEO');

-- Audio Track
INSERT INTO gstaf_format_demux_pes (gstaf_format_demux_pes_id, gstaf_format_demux_program_id, track_pid, passthrough, sync_offset, track_name, track_type)
VALUES (156, 78, 'NA', 0, 0, '1_Audio', 'AUDIO');

-- Video Pre Thumbnail
INSERT INTO gstaf_video_pre_thumbnail (gstaf_video_pre_thumbnail_id, enable_status, width, height, period, sink, max_files)
VALUES (78, 1, 320, 180, 3000, '/storage/device/RS_ACCOUNT_NAME/RS_NODE_NAME/thumbnail/preview_78/inputpreview.jpeg', 2);

INSERT INTO gstaf_video_stat_processing (gstaf_video_stat_processing_id, gstaf_video_pre_thumbnail_id)
VALUES (78, 78);

-- Video Statistics Config
INSERT INTO pfmt_video_stat_config (pfmt_video_stat_config_id, stat_interval, media_stat, enable_psnr, enable_last_key_frame, enable_possible_frame_dropped, enable_definite_frame_dropped, enable_framerate_monitor, gstaf_video_stat_processing_id)
VALUES (191, 5000, 1, 0, 0, 1, 1, 0, 78);

INSERT INTO pfmt_video_stat_data (pfmt_video_stat_data_id) VALUES (191);

-- Audio Pre Level
INSERT INTO gstaf_audio_pre_level (gstaf_audio_pre_level_id, enable_audio_pre_level)
VALUES (78, 1);

INSERT INTO gstaf_audio_stat_processing (gstaf_audio_stat_processing_id, gstaf_audio_pre_level_id)
VALUES (78, 78);

-- Audio Statistics Config
INSERT INTO pfmt_audio_stat_config (pfmt_audio_stat_config_id, stat_interval, media_stat, gstaf_audio_stat_processing_id)
VALUES (191, 5000, 1, 78);

INSERT INTO pfmt_audio_stat_data (pfmt_audio_stat_data_id) VALUES (191);

-- Stream Statistics
INSERT INTO pfmt_stream_stat_config (pfmt_stream_stat_config_id, stat_interval, media_stat, enable_percentage_completion, enable_media_info, enable_uptime)
VALUES (116, 5000, 1, 1, 1, 1);

INSERT INTO pfmt_stream_stat_data (pfmt_stream_stat_data_id, last_cue_duration) VALUES (116, 0);

-- Input Stream
INSERT INTO pfmt_input_stream (pfmt_input_stream_id, pfmt_input_id, input_stream_name, mode, buffer, overflow_timeout, num_loopout, gstaf_sink_id, gstaf_format_typefinder_id, gstaf_format_decryptor_id, gstaf_format_depacketizer_id, gstaf_format_ec_decoder_id, gstaf_format_demux_id, input_stream_loop, gstaf_src_id, pfmt_stream_stat_data_id, pfmt_stream_stat_config_id, pfmt_video_stat_config_id, pfmt_video_stat_data_id, pfmt_audio_stat_config_id, pfmt_audio_stat_data_id, app_source, pfas_row_info_id, preset, input_stream_loop_cnt, detect_freeze_frame, freeze_threshold)
VALUES (78, 77, 'test_pattern_1', 'HOT', 0, 3000, 0, 0, 0, 0, 78, 0, 78, 0, 180, 116, 116, 191, 191, 191, 191, 0, 0, 0, 1, 0, 0);

-- ============================================
-- 2. Process Group Configuration
-- ============================================

INSERT INTO pfmt_process_group (pfmt_process_group_id, num_track_mixer, pfmt_mixer_id)
VALUES (68, 2, '153,154');

-- Video Processing Components
INSERT INTO gstaf_video_format_converter (gstaf_video_format_converter_id, enable_status, video_format, chroma_filter)
VALUES (190, 1, 'I420', 1);

INSERT INTO gstaf_video_framerate_converter (gstaf_video_framerate_converter_id, enable_status, framerate_preset)
VALUES (190, 0, 'Source_rate');

INSERT INTO gstaf_video_scaler (gstaf_video_scaler_id, enable_status, resolution, width, height, resizer_method)
VALUES (190, 0, 'Custom', 0, 0, 'NORMAL');

INSERT INTO gstaf_video_crop (gstaf_video_crop_id, enable_status, crop_left, crop_right, crop_top, crop_bottom)
VALUES (190, 0, 0, 0, 0, 0);

INSERT INTO gstaf_video_letterbox (gstaf_video_letterbox_id, enable_status, box_offset_left, box_offset_right, box_offset_top, box_offset_bottom)
VALUES (190, 0, 0, 0, 0, 0);

INSERT INTO gstaf_video_rotate (gstaf_video_rotate_id, enable_status, rotate_method)
VALUES (190, 0, 'CLOCKWISE');

INSERT INTO gstaf_video_denoiser (gstaf_video_denoiser_id, enable_status)
VALUES (190, 0);

INSERT INTO gstaf_video_balance (gstaf_video_balance_id, enable_status, brightness, contrast, hue, saturation, gamma)
VALUES (190, 0, 50, 50, 50, 50, 100);

INSERT INTO gstaf_video_deinterlace (gstaf_video_deinterlace_id, enable_status, deinterlace_mode, deinterlace_method, field_layout, deinterlace_field)
VALUES (190, 1, 'CONTENT_BASED', 'CAVT', 'AUTO', 'TOP');

-- Video Overlay Base configurations
INSERT INTO gstaf_video_overlay_base (gstaf_video_overlay_base_id, enable_status, overlay_position, overlay_corner_offset_x, overlay_corner_offset_y)
VALUES (493, 0, 'TOP_LEFT', 0, 0);

INSERT INTO gstaf_video_overlay_base (gstaf_video_overlay_base_id, enable_status, overlay_position, reset_on_reconf, overlay_corner_offset_x, overlay_corner_offset_y, overlay_scroll, overlay_scroll_time, overlay_color, overlay_font_size, overlay_enable_outline, overlay_outline_color, overlay_enable_outline_box, overlay_enable_shadow)
VALUES (494, 0, 'TOP_RIGHT', 0, 0, 0, 'NONE', 5000, '', 12, 0, '', 0, 0);

INSERT INTO gstaf_video_overlay_base (gstaf_video_overlay_base_id, enable_status, overlay_position, reset_on_reconf, overlay_corner_offset_x, overlay_corner_offset_y, overlay_color, overlay_font_size, overlay_enable_outline, overlay_outline_color, overlay_enable_outline_box, overlay_enable_shadow)
VALUES (495, 0, 'BOT_RIGHT', 0, 0, 0, '', 12, 0, '', 0, 0);

INSERT INTO gstaf_video_overlay_base (gstaf_video_overlay_base_id, enable_status, overlay_position, overlay_corner_offset_x, overlay_corner_offset_y, overlay_color, overlay_font_size, overlay_enable_outline, overlay_outline_color, overlay_enable_outline_box, overlay_enable_shadow)
VALUES (496, 0, 'BOT_LEFT', 0, 0, '', 12, 0, '', 0, 0);

-- Video Overlays
INSERT INTO gstaf_video_overlay_image (gstaf_video_overlay_image_id, gstaf_video_overlay_base_id)
VALUES (124, 493);

INSERT INTO gstaf_video_overlay_text (gstaf_video_overlay_text_id, gstaf_video_overlay_base_id)
VALUES (124, 494);

INSERT INTO gstaf_video_overlay_time (gstaf_video_overlay_time_id, gstaf_video_overlay_base_id, frame_index, countdown_timer_auto_off, enable_countdown)
VALUES (124, 495, 0, 0, 0);

INSERT INTO gstaf_video_overlay_clock (gstaf_video_overlay_clock_id, gstaf_video_overlay_base_id, clock_format)
VALUES (124, 496, '%H:%M:%S');

-- Video Processing
INSERT INTO gstaf_video_processing (gstaf_video_processing_id, gstaf_video_format_converter_id, gstaf_video_framerate_converter_id, gstaf_video_scaler_id, gstaf_video_deinterlace_id, gstaf_video_crop_id, gstaf_video_letterbox_id, gstaf_video_balance_id, gstaf_video_rotate_id, gstaf_video_denoiser_id)
VALUES (190, 190, 190, 190, 190, 190, 190, 190, 190, 190);

-- Audio Processing Components
INSERT INTO gstaf_audio_resampler (gstaf_audio_resampler_id, enable_status, sample_rate)
VALUES (190, 0, 48000);

INSERT INTO gstaf_audio_channel_converter (gstaf_audio_channel_converter_id, enable_status, audio_input_channels, audio_output_channels, channel_mode, input_channels_coefficients, input_channels_coefficients_type)
VALUES (190, 1, 2, 2, 'INTERPOLATE', '', NULL);

INSERT INTO gstaf_audio_format_converter (gstaf_audio_format_converter_id, enable_status, audio_format)
VALUES (190, 1, 'S16LE');

INSERT INTO gstaf_audio_volume_controller (gstaf_audio_volume_controller_id, enable_status, audio_volume)
VALUES (190, 0, 50);

INSERT INTO gstaf_audio_loudness_controller (gstaf_audio_loudness_controller_id, enable_status, max_loudness)
VALUES (190, 0, 0);

INSERT INTO gstaf_audio_equalizer (gstaf_audio_equalizer_id, enable_status, eq_band0, eq_band1, eq_band2, eq_band3, eq_band4, eq_band5, eq_band6, eq_band7, eq_band8, eq_band9)
VALUES (190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO gstaf_audio_rgvolume (gstaf_audio_rgvolume_id, enable_status)
VALUES (246, 0);

INSERT INTO gstaf_audio_processing (gstaf_audio_processing_id, gstaf_audio_resampler_id, gstaf_audio_channel_converter_id, gstaf_audio_format_converter_id, gstaf_audio_rgvolume_id, gstaf_audio_volume_controller_id, gstaf_audio_loudness_controller_id, gstaf_audio_equalizer_id)
VALUES (190, 190, 190, 190, 246, 190, 190, 190);

-- Mixers
INSERT INTO pfmt_mixer (pfmt_mixer_id, pfmt_process_group_id, track_type, track_mixer_id)
VALUES (153, 68, 'VIDEO', 77);

INSERT INTO pfmt_mixer (pfmt_mixer_id, pfmt_process_group_id, track_type, track_mixer_id)
VALUES (154, 68, 'AUDIO', 77);

-- Video Mix
INSERT INTO gstaf_video_mix (gstaf_video_mix_id, pfmt_mixer_id, video_mix_type, video_mix_specific_id)
VALUES (77, 153, 'PROCESS', 77);

INSERT INTO gstaf_video_mix_process (gstaf_video_mix_process_id, gstaf_video_mix_id, input_track_name, num_sub_track, gstaf_video_processing_id, gstaf_overlay_subtitle_id, output_track_name)
VALUES (77, 77, '1_Video', 0, 190, 0, '1_Video');

-- Audio Mix
INSERT INTO gstaf_audio_mix (gstaf_audio_mix_id, pfmt_mixer_id, audio_mix_type, audio_mix_specific_id)
VALUES (77, 154, 'PROCESS', 77);

INSERT INTO gstaf_audio_mix_process (gstaf_audio_mix_process_id, gstaf_audio_mix_id, input_track_name, gstaf_audio_processing_id, output_track_name)
VALUES (77, 77, '1_Audio', 190, '1_Audio');

-- ============================================
-- 3. Profile Group Configuration
-- ============================================

INSERT INTO pfmt_profile_group (pfmt_profile_group_id, num_profile, multiprofile_sync, pfmt_profile_info_id)
VALUES (68, 1, 0, '68');

-- Row Info
INSERT INTO pfas_row_info (pfas_row_info_id, created_users_id, created_time, modified_time, description)
VALUES (212, 2, '2026-01-12 13:13:45', '0000-00-00 00:00:00', NULL);

-- Profile Preset
INSERT INTO pfmt_profile_preset (pfmt_profile_preset_id, preset_name, preset, sys_bitrate, dyn_adapt_bitrate, num_video, pfmt_video_id, num_audio, pfmt_audio_id, pfas_row_info_id)
VALUES (114, '1_OTT_HD_256x144', 'DUPLICATE', 0, 1, 1, '114', 1, '114', 212);

-- Video Processing for Profile (different from mixer)
INSERT INTO gstaf_video_format_converter (gstaf_video_format_converter_id, enable_status, video_format)
VALUES (191, 0, 'I420');

INSERT INTO gstaf_video_framerate_converter (gstaf_video_framerate_converter_id, enable_status, framerate_preset)
VALUES (191, 0, '23.976');

INSERT INTO gstaf_video_scaler (gstaf_video_scaler_id, enable_status, resolution, width, height, resizer_method)
VALUES (191, 1, '144p', 256, 144, 'HIGH_QUALITY');

INSERT INTO gstaf_video_crop (gstaf_video_crop_id, enable_status, crop_left, crop_right, crop_top, crop_bottom)
VALUES (191, 0, 0, 0, 0, 0);

INSERT INTO gstaf_video_balance (gstaf_video_balance_id, enable_status, brightness, contrast, hue, saturation, gamma)
VALUES (191, 0, 50, 50, 50, 50, 100);

INSERT INTO gstaf_video_deinterlace (gstaf_video_deinterlace_id, enable_status, deinterlace_mode, deinterlace_method, field_layout, deinterlace_field)
VALUES (191, 0, 'CONTENT_BASED', 'CAVT', 'AUTO', 'TOP');

INSERT INTO gstaf_video_letterbox (gstaf_video_letterbox_id, enable_status, box_offset_left, box_offset_right, box_offset_top, box_offset_bottom)
VALUES (191, 0, 0, 0, 0, 0);

INSERT INTO gstaf_video_rotate (gstaf_video_rotate_id, enable_status, rotate_method)
VALUES (191, 0, 'CLOCKWISE');

INSERT INTO gstaf_video_denoiser (gstaf_video_denoiser_id, enable_status, denoiser_method)
VALUES (191, 0, '0');

INSERT INTO gstaf_video_post_thumbnail (gstaf_video_post_thumbnail_id, enable_status, sink, video_rsync_id)
VALUES (68, 0, ':', 69);

INSERT INTO gstaf_video_processing (gstaf_video_processing_id, gstaf_video_format_converter_id, gstaf_video_framerate_converter_id, gstaf_video_scaler_id, gstaf_video_deinterlace_id, gstaf_video_crop_id, gstaf_video_letterbox_id, gstaf_video_balance_id, gstaf_video_rotate_id, gstaf_video_denoiser_id, gstaf_video_post_thumbnail_id)
VALUES (191, 191, 191, 191, 191, 191, 191, 191, 191, 191, 68);

-- Video Statistics for Profile
INSERT INTO pfmt_video_stat_config (pfmt_video_stat_config_id, stat_interval, media_stat, enable_psnr, enable_possible_frame_dropped, enable_definite_frame_dropped, enable_last_key_frame)
VALUES (192, 5000, 1, 0, 1, 1, 0);

INSERT INTO pfmt_video_stat_data (pfmt_video_stat_data_id) VALUES (192);

-- Video Track
INSERT INTO pfmt_video (pfmt_video_id, pfmt_profile_preset_id, track_name, track_label, processing_type, gstaf_video_processing_id, pfmt_video_stat_data_id, pfmt_video_stat_config_id)
VALUES (114, 114, '1_Video', 'Video', 0, 191, 192, 192);

-- Audio Processing for Profile
INSERT INTO gstaf_audio_resampler (gstaf_audio_resampler_id, enable_status, sample_rate)
VALUES (191, 0, 48000);

INSERT INTO gstaf_audio_post_level (gstaf_audio_post_level_id, enable_audio_post_level)
VALUES (114, 1);

INSERT INTO gstaf_audio_channel_converter (gstaf_audio_channel_converter_id, enable_status, audio_input_channels, audio_output_channels)
VALUES (191, 0, 2, 2);

INSERT INTO gstaf_audio_format_converter (gstaf_audio_format_converter_id, enable_status, audio_format)
VALUES (191, 0, 'S16LE');

INSERT INTO gstaf_audio_volume_controller (gstaf_audio_volume_controller_id, enable_status)
VALUES (191, 0);

INSERT INTO gstaf_audio_loudness_controller (gstaf_audio_loudness_controller_id, enable_status, max_loudness)
VALUES (191, 0, 0);

INSERT INTO gstaf_audio_equalizer (gstaf_audio_equalizer_id, enable_status, eq_band0, eq_band1, eq_band2, eq_band3, eq_band4, eq_band5, eq_band6, eq_band7, eq_band8, eq_band9)
VALUES (191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO gstaf_audio_rgvolume (gstaf_audio_rgvolume_id, enable_status)
VALUES (247, 0);

INSERT INTO gstaf_audio_processing (gstaf_audio_processing_id, gstaf_audio_resampler_id, gstaf_audio_channel_converter_id, gstaf_audio_format_converter_id, gstaf_audio_volume_controller_id, gstaf_audio_loudness_controller_id, gstaf_audio_equalizer_id, gstaf_audio_post_level_id, gstaf_audio_rgvolume_id)
VALUES (191, 191, 191, 191, 191, 191, 191, 114, 247);

-- Audio Coding
INSERT INTO gstaf_audio_coding_aac (gstaf_audio_coding_aac_id, acodec_profile, stream_format)
VALUES (101, 'LC', 'RAW');

INSERT INTO gstaf_audio_coding (gstaf_audio_coding_id, acodec, abitrate, acodec_type, acodec_rc, codec_specific_id)
VALUES (114, 'MPEG4_AAC', 32, 0, 'CBR', 101);

-- Audio Statistics for Profile
INSERT INTO pfmt_audio_stat_config (pfmt_audio_stat_config_id, stat_interval, media_stat, gstaf_audio_stat_processing_id)
VALUES (192, 5000, 1, 0);

INSERT INTO pfmt_audio_stat_data (pfmt_audio_stat_data_id) VALUES (192);

-- Audio Track
INSERT INTO pfmt_audio (pfmt_audio_id, pfmt_profile_preset_id, track_name, track_label, processing_type, gstaf_audio_coding_id, gstaf_audio_processing_id, pfmt_audio_stat_data_id, pfmt_audio_stat_config_id)
VALUES (114, 114, '1_Audio', 'Audio', 0, 114, 191, 192, 192);

-- ============================================
-- 4. Output Group Configuration
-- ============================================

INSERT INTO pfmt_output_group (pfmt_output_group_id, num_output, pfmt_output_id)
VALUES (68, 1, '39');

INSERT INTO pfmt_output (pfmt_output_id, pfmt_output_group_id, enable_status, num_output_stream, num_track, track_name, pfmt_output_stream_id, pfmt_output_switcher_id)
VALUES (39, 68, 1, 1, 2, '1_Video,1_Audio', 39, 39);

INSERT INTO pfmt_output_switcher (pfmt_output_switcher_id, active_id, failure_type, failure_timeout, switch_revert)
VALUES (39, 39, '-1', 3, 0);

-- MPEG-TS Mux Configuration
INSERT INTO gstaf_format_mux (gstaf_format_mux_id, mux_name, mux_type, mux_id)
VALUES (39, 'TS', 0, 29);

INSERT INTO gstaf_format_mux_mpegts_ts (gstaf_format_mux_mpegts_ts_id, transport_stream_id, original_network_id)
VALUES (29, 0, 0);

INSERT INTO gstaf_format_mux_mpegts_program (gstaf_format_mux_mpegts_program_id, num_program, prg_interval, gstaf_format_mux_mpegts_program_info_id)
VALUES (29, 0, 100, 0);

INSERT INTO gstaf_format_mux_mpegts_tot (gstaf_format_mux_mpegts_tot_id, tot_interval, country_code, country_region_code, local_time_offset_polarity, local_time_offset, time_of_change, next_time_offset)
VALUES (29, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO gstaf_format_mux_mpegts_eit (gstaf_format_mux_mpegts_eit_id, eit_interval, event_id, start_time, eit_duration, running_status, free_ca_mode)
VALUES (29, 0, 0, NULL, 0, 0, 0);

INSERT INTO gstaf_format_mux_mpegts_sdt (gstaf_format_mux_mpegts_sdt_id, sdt_interval)
VALUES (29, 100);

INSERT INTO gstaf_format_mux_mpegts_nit (gstaf_format_mux_mpegts_nit_id, nit_interval, network_name, network_id, diversity_mode, interleaver_presence, interleaver_type, Polarization, roll_off, modulation_mode, code_rate, symbol_rate, nit_bandwidth, nit_priority, constellation_hierarchy, guard_interval, transmission_mode, common_frequency, common_multiplier, nof_late_taps, nof_slices, slice_distance, non_late_increments)
VALUES (29, 0, 'riversilica', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO gstaf_format_mux_mpegts_cat (gstaf_format_mux_mpegts_cat_id, cat_interval)
VALUES (29, 0);

INSERT INTO gstaf_format_mux_mpegts_pat (gstaf_format_mux_mpegts_pat_id, pat_interval)
VALUES (29, 100);

INSERT INTO gstaf_format_mux_mpegts_tdt (gstaf_format_mux_mpegts_tdt_id, tdt_interval)
VALUES (29, 0);

INSERT INTO gstaf_format_mux_mpegts (gstaf_format_mux_mpegts_id, gstaf_format_mux_id, ts_alignment, ts_mode, packet_size, pcr_from_pts, n_pcr_offset, cbr_acccuracy, gstaf_format_mux_mpegts_ts_id, gstaf_format_mux_mpegts_pat_id, gstaf_format_mux_mpegts_cat_id, gstaf_format_mux_mpegts_sdt_id, gstaf_format_mux_mpegts_nit_id, gstaf_format_mux_mpegts_eit_id, gstaf_format_mux_mpegts_tdt_id, gstaf_format_mux_mpegts_tot_id, gstaf_format_mux_mpegts_program_id)
VALUES (29, 39, 7, 'DVB', 188, 0, 0, 'NORMAL', 29, 29, 29, 29, 29, 29, 29, 29, 29);

INSERT INTO gstaf_format_packetizer (gstaf_format_packetizer_id, packetizer_type, packetizer_specific_id)
VALUES (39, 'NONE', 0);

INSERT INTO gstaf_format_encryptor (gstaf_format_encryptor_id, encryptor_dummy, pf_reserved_param_id)
VALUES (39, 0, 0);

-- Sink
INSERT INTO gstaf_sink (gstaf_sink_id, sink_name, sink_type, render_delay, reconnect_interval, reconnect_count, sink_id)
VALUES (76, 'Preview', 'STREAM_PREVIEW', 0, 3000, 99, 14);

INSERT INTO gstaf_sink_stream_preview (gstaf_sink_stream_preview_id, gstaf_sink_id, preview_pop_up)
VALUES (14, 76, 1);

-- Stream Statistics
INSERT INTO pfmt_stream_stat_config (pfmt_stream_stat_config_id, stat_interval, media_stat, enable_percentage_completion, enable_media_info, enable_uptime)
VALUES (117, 5000, 1, 1, 1, 1);

INSERT INTO pfmt_stream_stat_data (pfmt_stream_stat_data_id) VALUES (117);

-- Output Stream
INSERT INTO pfmt_output_stream (pfmt_output_stream_id, pfmt_output_id, output_stream_name, output_stream_master, buffer_type, underflow_timeout, pause_flag, num_sink, gstaf_sink_id, gstaf_format_mux_id, gstaf_format_packetizer_id, gstaf_format_ec_encoder_id, gstaf_format_encryptor_id, pfmt_stream_stat_data_id, pfmt_stream_stat_config_id)
VALUES (39, 39, 'Preview', 0, 'MEMORY', 3000, 0, 1, 76, 39, 39, 77, 39, 117, 117);

-- Profile Info
INSERT INTO pfmt_profile_info (pfmt_profile_info_id, pfmt_profile_group_id, enable_status, pfmt_profile_preset_id, pfmt_output_group_id)
VALUES (68, 68, 1, 114, 68);

-- ============================================
-- 5. Cluster Group Configuration
-- ============================================

INSERT INTO pfmt_cluster_group (pfmt_cluster_group_id, num_cluster, pfmt_cluster_id)
VALUES (68, 1, '76');

INSERT INTO pfmt_cluster (pfmt_cluster_id, pfmt_cluster_group_id, cluster_name, cluster_type, num_profile, profile_name, output_status)
VALUES (76, 68, 'Preview', 'STREAM_PREVIEW', 1, '1_OTT_HD_256x144', 1);

-- ============================================
-- 6. Main Job
-- ============================================

INSERT INTO pfmt_job (pfmt_job_id, job_name, pfmt_input_group_id, pfmt_profile_group_id, pfmt_process_group_id, pfmt_streamer_group_id, pfmt_cluster_group_id, job_status, stream_preview_popup_status)
VALUES (68, 'job_68', 68, 68, 68, 0, 68, 'new', TRUE);

-- Job Statistics
INSERT INTO pfmt_job_stat_config (pfmt_job_stat_config_id, pfmt_job_id, stat_interval, enable_stat, system_stat)
VALUES (68, 68, 5000, 1, 1);

INSERT INTO pfmt_job_stat_data (pfmt_job_stat_data_id, pfmt_job_id)
VALUES (68, 68);

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- Verification Queries
-- ============================================

-- Check job was created
SELECT 'Job Created:' as Status, COUNT(*) as Count FROM pfmt_job WHERE pfmt_job_id = 68;

-- Check all related groups
SELECT 'Input Groups:' as Status, COUNT(*) as Count FROM pfmt_input_group WHERE pfmt_input_group_id = 68;
SELECT 'Process Groups:' as Status, COUNT(*) as Count FROM pfmt_process_group WHERE pfmt_process_group_id = 68;
SELECT 'Profile Groups:' as Status, COUNT(*) as Count FROM pfmt_profile_group WHERE pfmt_profile_group_id = 68;
SELECT 'Output Groups:' as Status, COUNT(*) as Count FROM pfmt_output_group WHERE pfmt_output_group_id = 68;
SELECT 'Cluster Groups:' as Status, COUNT(*) as Count FROM pfmt_cluster_group WHERE pfmt_cluster_group_id = 68;

-- Show job details
SELECT 
    j.job_name,
    j.job_status,
    ig.num_input,
    pg.num_profile,
    og.num_output,
    cg.num_cluster
FROM pfmt_job j
LEFT JOIN pfmt_input_group ig ON j.pfmt_input_group_id = ig.pfmt_input_group_id
LEFT JOIN pfmt_profile_group pg ON j.pfmt_profile_group_id = pg.pfmt_profile_group_id
LEFT JOIN pfmt_output_group og ON j.pfmt_output_group_id = (
    SELECT pfmt_output_group_id FROM pfmt_profile_info WHERE pfmt_profile_info_id = 68
)
LEFT JOIN pfmt_cluster_group cg ON j.pfmt_cluster_group_id = cg.pfmt_cluster_group_id
WHERE j.pfmt_job_id = 68;

-- ============================================
-- End of Sample Data
-- ============================================
