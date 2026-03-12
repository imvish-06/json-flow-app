-- ============================================
-- MySQL Schema for Media Processing Job System
-- Generated from Sample_JSON.json
-- ============================================

-- Drop tables if they exist (in reverse order of dependencies)
DROP TABLE IF EXISTS pfmt_job_stat_data;
DROP TABLE IF EXISTS pfmt_job_stat_config;
DROP TABLE IF EXISTS pfmt_cluster;
DROP TABLE IF EXISTS pfmt_cluster_group;
DROP TABLE IF EXISTS pfmt_stream_stat_data;
DROP TABLE IF EXISTS pfmt_stream_stat_config;
DROP TABLE IF EXISTS gstaf_format_encryptor;
DROP TABLE IF EXISTS gstaf_sink_stream_preview;
DROP TABLE IF EXISTS gstaf_sink;
DROP TABLE IF EXISTS gstaf_format_packetizer;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_tdt;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_pat;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_cat;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_nit;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_sdt;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_eit;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_tot;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_program;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts_ts;
DROP TABLE IF EXISTS gstaf_format_mux_mpegts;
DROP TABLE IF EXISTS gstaf_format_mux;
DROP TABLE IF EXISTS pfmt_output_stream;
DROP TABLE IF EXISTS pfmt_output_switcher;
DROP TABLE IF EXISTS pfmt_output;
DROP TABLE IF EXISTS pfmt_output_group;
DROP TABLE IF EXISTS pfmt_audio_stat_config;
DROP TABLE IF EXISTS pfmt_audio_stat_data;
DROP TABLE IF EXISTS gstaf_audio_stat_processing;
DROP TABLE IF EXISTS gstaf_audio_pre_level;
DROP TABLE IF EXISTS gstaf_audio_post_level;
DROP TABLE IF EXISTS gstaf_audio_equalizer;
DROP TABLE IF EXISTS gstaf_audio_loudness_controller;
DROP TABLE IF EXISTS gstaf_audio_volume_controller;
DROP TABLE IF EXISTS gstaf_audio_format_converter;
DROP TABLE IF EXISTS gstaf_audio_rgvolume;
DROP TABLE IF EXISTS gstaf_audio_rate_maintainer;
DROP TABLE IF EXISTS gstaf_audio_channel_converter;
DROP TABLE IF EXISTS gstaf_audio_resampler;
DROP TABLE IF EXISTS gstaf_audio_processing;
DROP TABLE IF EXISTS gstaf_audio_coding_aac;
DROP TABLE IF EXISTS gstaf_audio_coding;
DROP TABLE IF EXISTS pfmt_audio;
DROP TABLE IF EXISTS pfmt_video_stat_config;
DROP TABLE IF EXISTS pfmt_video_stat_data;
DROP TABLE IF EXISTS gstaf_video_post_thumbnail;
DROP TABLE IF EXISTS gstaf_video_overlay_clock;
DROP TABLE IF EXISTS gstaf_video_overlay_time;
DROP TABLE IF EXISTS gstaf_video_overlay_text;
DROP TABLE IF EXISTS gstaf_video_overlay_image;
DROP TABLE IF EXISTS gstaf_video_overlay_base;
DROP TABLE IF EXISTS gstaf_video_overlay;
DROP TABLE IF EXISTS gstaf_video_denoiser;
DROP TABLE IF EXISTS gstaf_video_rotate;
DROP TABLE IF EXISTS gstaf_video_balance;
DROP TABLE IF EXISTS gstaf_video_letterbox;
DROP TABLE IF EXISTS gstaf_video_crop;
DROP TABLE IF EXISTS gstaf_video_deinterlace;
DROP TABLE IF EXISTS gstaf_video_scaler;
DROP TABLE IF EXISTS gstaf_video_framerate_converter;
DROP TABLE IF EXISTS gstaf_video_format_converter;
DROP TABLE IF EXISTS gstaf_video_processing;
DROP TABLE IF EXISTS gstaf_video_coding;
DROP TABLE IF EXISTS pfmt_video;
DROP TABLE IF EXISTS pfas_row_info;
DROP TABLE IF EXISTS pfmt_profile_preset;
DROP TABLE IF EXISTS pfmt_profile_info;
DROP TABLE IF EXISTS pfmt_profile_group;
DROP TABLE IF EXISTS gstaf_audio_mix_process;
DROP TABLE IF EXISTS gstaf_audio_mix;
DROP TABLE IF EXISTS gstaf_video_mix_process;
DROP TABLE IF EXISTS gstaf_video_mix;
DROP TABLE IF EXISTS pfmt_mixer;
DROP TABLE IF EXISTS pfmt_process_group;
DROP TABLE IF EXISTS gstaf_format_demux_pes;
DROP TABLE IF EXISTS gstaf_format_demux_program;
DROP TABLE IF EXISTS gstaf_format_demux;
DROP TABLE IF EXISTS gstaf_format_depacketizer;
DROP TABLE IF EXISTS gstaf_video_pre_thumbnail;
DROP TABLE IF EXISTS gstaf_video_stat_processing;
DROP TABLE IF EXISTS gstaf_audio_info;
DROP TABLE IF EXISTS gstaf_src_raw_audio_test_pattern;
DROP TABLE IF EXISTS gstaf_video_info;
DROP TABLE IF EXISTS gstaf_src_raw_video_test_pattern;
DROP TABLE IF EXISTS gstaf_src_multi;
DROP TABLE IF EXISTS gstaf_src;
DROP TABLE IF EXISTS pfmt_input_stream;
DROP TABLE IF EXISTS pfmt_input_switcher;
DROP TABLE IF EXISTS pfmt_input;
DROP TABLE IF EXISTS pfmt_input_group;
DROP TABLE IF EXISTS pfmt_job;

-- ============================================
-- Main Job Table
-- ============================================
CREATE TABLE pfmt_job (
    pfmt_job_id INT PRIMARY KEY AUTO_INCREMENT,
    job_name VARCHAR(255) NOT NULL,
    pfmt_input_group_id INT,
    pfmt_profile_group_id INT,
    pfmt_process_group_id INT,
    pfmt_streamer_group_id INT DEFAULT 0,
    pfmt_cluster_group_id INT,
    job_status VARCHAR(50) DEFAULT 'new',
    stream_preview_popup_status BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_job_status (job_status),
    INDEX idx_job_name (job_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Input Group and Related Tables
-- ============================================
CREATE TABLE pfmt_input_group (
    pfmt_input_group_id INT PRIMARY KEY AUTO_INCREMENT,
    num_input INT DEFAULT 1,
    pfmt_input_id VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_input (
    pfmt_input_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_input_group_id INT,
    num_stream INT DEFAULT 1,
    num_track INT DEFAULT 2,
    track_name VARCHAR(255),
    input_loop INT,
    input_shuffle INT,
    pfmt_input_stream_id INT,
    pfmt_input_switcher_id INT,
    FOREIGN KEY (pfmt_input_group_id) REFERENCES pfmt_input_group(pfmt_input_group_id) ON DELETE CASCADE,
    INDEX idx_input_group (pfmt_input_group_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_input_switcher (
    pfmt_input_switcher_id INT PRIMARY KEY AUTO_INCREMENT,
    active_id INT,
    failure_type VARCHAR(50) DEFAULT 'UNDERFLOW',
    failure_timeout INT DEFAULT 3,
    switch_revert INT DEFAULT 0,
    scte_switch INT,
    switch_time VARCHAR(50),
    switch_schedule INT DEFAULT 0,
    pf_reserved_param_id INT DEFAULT 0,
    active_index INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_input_stream (
    pfmt_input_stream_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_input_id INT,
    input_stream_name VARCHAR(255),
    mode VARCHAR(50) DEFAULT 'HOT',
    buffer INT DEFAULT 0,
    input_stream_master INT,
    num_segment INT,
    gstaf_src_segment_id INT DEFAULT 0,
    overflow_timeout INT DEFAULT 3000,
    num_loopout INT DEFAULT 0,
    gstaf_sink_id INT DEFAULT 0,
    gstaf_format_typefinder_id INT DEFAULT 0,
    gstaf_format_decryptor_id INT DEFAULT 0,
    gstaf_format_depacketizer_id INT,
    gstaf_format_ec_decoder_id INT DEFAULT 0,
    gstaf_format_demux_id INT,
    input_stream_loop INT DEFAULT 0,
    gstaf_src_id INT,
    pfmt_stream_stat_data_id INT,
    pfmt_stream_stat_config_id INT,
    pfmt_video_stat_config_id INT,
    pfmt_video_stat_data_id INT,
    pfmt_audio_stat_config_id INT,
    pfmt_audio_stat_data_id INT,
    app_source INT DEFAULT 0,
    pfmt_src_id INT,
    pfas_row_info_id INT DEFAULT 0,
    preset INT DEFAULT 0,
    stream_logo VARCHAR(255),
    pfas_accounts_id INT,
    input_stream_loop_cnt INT DEFAULT 1,
    detect_freeze_frame INT DEFAULT 0,
    freeze_threshold INT DEFAULT 0,
    pf_reserved_param_id INT,
    FOREIGN KEY (pfmt_input_id) REFERENCES pfmt_input(pfmt_input_id) ON DELETE CASCADE,
    INDEX idx_input_stream_name (input_stream_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Source (gstaf_src) Tables
-- ============================================
CREATE TABLE gstaf_src (
    gstaf_src_id INT PRIMARY KEY AUTO_INCREMENT,
    src_type VARCHAR(100) NOT NULL,
    src_name VARCHAR(255),
    bitrate INT,
    src_id INT,
    src_live INT,
    reconnect_interval INT DEFAULT 3000,
    reconnect_count INT DEFAULT 0,
    connection_timeout INT,
    gstaf_corrupt_id INT,
    input_cdn VARCHAR(255),
    initial_reconnect_count INT DEFAULT 0,
    pf_reserved_param_id INT,
    INDEX idx_src_type (src_type),
    INDEX idx_src_name (src_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_src_multi (
    gstaf_src_multi_id INT PRIMARY KEY AUTO_INCREMENT,
    num_src INT DEFAULT 2,
    gstaf_src_id VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_info (
    gstaf_video_info_id INT PRIMARY KEY AUTO_INCREMENT,
    resolution VARCHAR(50),
    width INT,
    height INT,
    framerate_preset VARCHAR(50),
    framerate DECIMAL(10,3),
    framerate_n INT,
    framerate_d INT,
    par_n INT,
    par_d INT,
    video_format VARCHAR(50),
    interlace_type VARCHAR(50),
    video_type VARCHAR(50),
    tff INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_src_raw_video_test_pattern (
    gstaf_src_raw_video_test_pattern_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_src_id INT,
    video_mode VARCHAR(50),
    video_pattern VARCHAR(50),
    video_speed INT DEFAULT 0,
    gstaf_video_info_id INT,
    gstaf_video_overlay_id INT DEFAULT 0,
    FOREIGN KEY (gstaf_video_info_id) REFERENCES gstaf_video_info(gstaf_video_info_id),
    FOREIGN KEY (gstaf_src_id) REFERENCES gstaf_src(gstaf_src_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_info (
    gstaf_audio_info_id INT PRIMARY KEY AUTO_INCREMENT,
    audio_rate INT DEFAULT 48000,
    audio_channel INT DEFAULT 2,
    audio_format VARCHAR(50) DEFAULT 'S16LE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_src_raw_audio_test_pattern (
    gstaf_src_raw_audio_test_pattern_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_src_id INT,
    audio_pattern VARCHAR(50),
    gstaf_audio_info_id INT,
    FOREIGN KEY (gstaf_audio_info_id) REFERENCES gstaf_audio_info(gstaf_audio_info_id),
    FOREIGN KEY (gstaf_src_id) REFERENCES gstaf_src(gstaf_src_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Format Demux Tables
-- ============================================
CREATE TABLE gstaf_format_depacketizer (
    gstaf_format_depacketizer_id INT PRIMARY KEY AUTO_INCREMENT,
    depacketizer_type VARCHAR(50) DEFAULT 'NONE',
    depacketizer_specific_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_demux (
    gstaf_format_demux_id INT PRIMARY KEY AUTO_INCREMENT,
    demux_format VARCHAR(50) DEFAULT 'NONE',
    jitter_correction INT DEFAULT 0,
    num_program INT DEFAULT 1,
    enable_hw_decode INT DEFAULT 0,
    gstaf_format_demux_program_id INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_demux_program (
    gstaf_format_demux_program_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_format_demux_id INT,
    program_number VARCHAR(50) DEFAULT 'NA',
    program_name VARCHAR(255) DEFAULT 'NA1',
    sync_type VARCHAR(50) DEFAULT 'PCR',
    latency INT DEFAULT 700,
    cc_error_threshold INT DEFAULT 50,
    cc_error_window INT DEFAULT -1,
    num_demux_track INT DEFAULT 2,
    gstaf_format_demux_pes_id VARCHAR(255),
    FOREIGN KEY (gstaf_format_demux_id) REFERENCES gstaf_format_demux(gstaf_format_demux_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_demux_pes (
    gstaf_format_demux_pes_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_format_demux_program_id INT,
    track_pid VARCHAR(50) DEFAULT 'NA',
    passthrough INT DEFAULT 0,
    sync_offset INT DEFAULT 0,
    track_name VARCHAR(255),
    track_type VARCHAR(50),
    gstaf_track_specific_id INT,
    pf_reserved_param_id INT,
    FOREIGN KEY (gstaf_format_demux_program_id) REFERENCES gstaf_format_demux_program(gstaf_format_demux_program_id) ON DELETE CASCADE,
    INDEX idx_track_type (track_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Video Processing Tables
-- ============================================
CREATE TABLE gstaf_video_format_converter (
    gstaf_video_format_converter_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 1,
    video_format VARCHAR(50) DEFAULT 'I420',
    chroma_filter INT DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_framerate_converter (
    gstaf_video_framerate_converter_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    framerate_preset VARCHAR(50) DEFAULT 'Source_rate',
    framerate DECIMAL(10,3),
    framerate_n INT,
    framerate_d INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_scaler (
    gstaf_video_scaler_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    resolution VARCHAR(50) DEFAULT 'Custom',
    width INT DEFAULT 0,
    height INT DEFAULT 0,
    resizer_method VARCHAR(50) DEFAULT 'NORMAL'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_crop (
    gstaf_video_crop_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    crop_left INT DEFAULT 0,
    crop_right INT DEFAULT 0,
    crop_top INT DEFAULT 0,
    crop_bottom INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_letterbox (
    gstaf_video_letterbox_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    box_offset_left INT DEFAULT 0,
    box_offset_right INT DEFAULT 0,
    box_offset_top INT DEFAULT 0,
    box_offset_bottom INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_rotate (
    gstaf_video_rotate_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    rotate_method VARCHAR(50) DEFAULT 'CLOCKWISE',
    custom_angle INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_denoiser (
    gstaf_video_denoiser_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    denoiser_method VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_balance (
    gstaf_video_balance_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    brightness INT DEFAULT 50,
    contrast INT DEFAULT 50,
    hue INT DEFAULT 50,
    saturation INT DEFAULT 50,
    gamma INT DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_deinterlace (
    gstaf_video_deinterlace_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 1,
    deinterlace_mode VARCHAR(50) DEFAULT 'CONTENT_BASED',
    deinterlace_method VARCHAR(50) DEFAULT 'CAVT',
    field_layout VARCHAR(50) DEFAULT 'AUTO',
    deinterlace_field VARCHAR(50) DEFAULT 'TOP'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_overlay_base (
    gstaf_video_overlay_base_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    overlay_position VARCHAR(50) DEFAULT 'TOP_LEFT',
    reset_on_reconf INT DEFAULT 0,
    overlay_corner_offset_x INT DEFAULT 0,
    overlay_corner_offset_y INT DEFAULT 0,
    overlay_scroll VARCHAR(50),
    overlay_scroll_time INT DEFAULT 5000,
    overlay_scroll_gap INT,
    overlay_scroll_start INT,
    overlay_alpha INT,
    overlay_color VARCHAR(50),
    overlay_font_name VARCHAR(255),
    overlay_font_size INT DEFAULT 12,
    overlay_enable_outline INT DEFAULT 0,
    overlay_outline_color VARCHAR(50),
    overlay_enable_outline_box INT DEFAULT 0,
    overlay_outline_box_alpha INT,
    overlay_enable_shadow INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_overlay_image (
    gstaf_video_overlay_image_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_overlay_base_id INT,
    image_file VARCHAR(255),
    FOREIGN KEY (gstaf_video_overlay_base_id) REFERENCES gstaf_video_overlay_base(gstaf_video_overlay_base_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_overlay_text (
    gstaf_video_overlay_text_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_overlay_base_id INT,
    overlay_text TEXT,
    FOREIGN KEY (gstaf_video_overlay_base_id) REFERENCES gstaf_video_overlay_base(gstaf_video_overlay_base_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_overlay_time (
    gstaf_video_overlay_time_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_overlay_base_id INT,
    overlay_text TEXT,
    countdown_timer VARCHAR(50),
    frame_index INT DEFAULT 0,
    countdown_timer_auto_off INT DEFAULT 0,
    enable_countdown INT DEFAULT 0,
    FOREIGN KEY (gstaf_video_overlay_base_id) REFERENCES gstaf_video_overlay_base(gstaf_video_overlay_base_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_overlay_clock (
    gstaf_video_overlay_clock_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_overlay_base_id INT,
    overlay_text TEXT,
    clock_format VARCHAR(50) DEFAULT '%H:%M:%S',
    FOREIGN KEY (gstaf_video_overlay_base_id) REFERENCES gstaf_video_overlay_base(gstaf_video_overlay_base_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_pre_thumbnail (
    gstaf_video_pre_thumbnail_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 1,
    width INT DEFAULT 320,
    height INT DEFAULT 180,
    period INT DEFAULT 3000,
    sink TEXT,
    max_files INT DEFAULT 2
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_post_thumbnail (
    gstaf_video_post_thumbnail_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    width INT,
    height INT,
    period INT,
    vcodec VARCHAR(50),
    sink TEXT,
    max_files INT,
    filename_suffix VARCHAR(255),
    timestamp_base VARCHAR(50),
    timestamp_mod_sec INT,
    video_rsync_id INT,
    video_rsync_flag INT,
    video_remote_path TEXT,
    video_rsync_frequency INT,
    video_rsync_source_clear_status INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_stat_processing (
    gstaf_video_stat_processing_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_pre_thumbnail_id INT,
    FOREIGN KEY (gstaf_video_pre_thumbnail_id) REFERENCES gstaf_video_pre_thumbnail(gstaf_video_pre_thumbnail_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_processing (
    gstaf_video_processing_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_format_converter_id INT,
    gstaf_video_framerate_converter_id INT,
    gstaf_video_scaler_id INT,
    gstaf_video_deinterlace_id INT,
    gstaf_video_crop_id INT,
    gstaf_video_letterbox_id INT,
    gstaf_video_balance_id INT,
    gstaf_video_rotate_id INT,
    gstaf_video_denoiser_id INT,
    gstaf_video_overlay_id INT,
    gstaf_video_post_thumbnail_id INT,
    FOREIGN KEY (gstaf_video_format_converter_id) REFERENCES gstaf_video_format_converter(gstaf_video_format_converter_id),
    FOREIGN KEY (gstaf_video_framerate_converter_id) REFERENCES gstaf_video_framerate_converter(gstaf_video_framerate_converter_id),
    FOREIGN KEY (gstaf_video_scaler_id) REFERENCES gstaf_video_scaler(gstaf_video_scaler_id),
    FOREIGN KEY (gstaf_video_deinterlace_id) REFERENCES gstaf_video_deinterlace(gstaf_video_deinterlace_id),
    FOREIGN KEY (gstaf_video_crop_id) REFERENCES gstaf_video_crop(gstaf_video_crop_id),
    FOREIGN KEY (gstaf_video_letterbox_id) REFERENCES gstaf_video_letterbox(gstaf_video_letterbox_id),
    FOREIGN KEY (gstaf_video_balance_id) REFERENCES gstaf_video_balance(gstaf_video_balance_id),
    FOREIGN KEY (gstaf_video_rotate_id) REFERENCES gstaf_video_rotate(gstaf_video_rotate_id),
    FOREIGN KEY (gstaf_video_denoiser_id) REFERENCES gstaf_video_denoiser(gstaf_video_denoiser_id),
    FOREIGN KEY (gstaf_video_post_thumbnail_id) REFERENCES gstaf_video_post_thumbnail(gstaf_video_post_thumbnail_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Audio Processing Tables
-- ============================================
CREATE TABLE gstaf_audio_resampler (
    gstaf_audio_resampler_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    sample_rate INT DEFAULT 48000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_channel_converter (
    gstaf_audio_channel_converter_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 1,
    audio_input_channels INT DEFAULT 2,
    audio_output_channels INT DEFAULT 2,
    channel_mode VARCHAR(50) DEFAULT 'INTERPOLATE',
    input_channels_coefficients TEXT,
    input_channels_coefficients_type VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_format_converter (
    gstaf_audio_format_converter_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 1,
    audio_format VARCHAR(50) DEFAULT 'S16LE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_volume_controller (
    gstaf_audio_volume_controller_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    audio_volume INT DEFAULT 50
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_loudness_controller (
    gstaf_audio_loudness_controller_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    max_loudness INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_equalizer (
    gstaf_audio_equalizer_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    eq_band0 INT DEFAULT 0,
    eq_band1 INT DEFAULT 0,
    eq_band2 INT DEFAULT 0,
    eq_band3 INT DEFAULT 0,
    eq_band4 INT DEFAULT 0,
    eq_band5 INT DEFAULT 0,
    eq_band6 INT DEFAULT 0,
    eq_band7 INT DEFAULT 0,
    eq_band8 INT DEFAULT 0,
    eq_band9 INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_rate_maintainer (
    gstaf_audio_rate_maintainer_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0,
    jitter_tolerance INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_rgvolume (
    gstaf_audio_rgvolume_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_status INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_pre_level (
    gstaf_audio_pre_level_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_audio_pre_level INT DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_post_level (
    gstaf_audio_post_level_id INT PRIMARY KEY AUTO_INCREMENT,
    enable_audio_post_level INT DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_stat_processing (
    gstaf_audio_stat_processing_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_audio_pre_level_id INT,
    FOREIGN KEY (gstaf_audio_pre_level_id) REFERENCES gstaf_audio_pre_level(gstaf_audio_pre_level_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_processing (
    gstaf_audio_processing_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_audio_resampler_id INT,
    gstaf_audio_channel_converter_id INT,
    gstaf_audio_format_converter_id INT,
    gstaf_audio_rgvolume_id INT,
    gstaf_audio_volume_controller_id INT,
    gstaf_audio_loudness_controller_id INT,
    gstaf_audio_equalizer_id INT,
    gstaf_audio_post_level_id INT,
    FOREIGN KEY (gstaf_audio_resampler_id) REFERENCES gstaf_audio_resampler(gstaf_audio_resampler_id),
    FOREIGN KEY (gstaf_audio_channel_converter_id) REFERENCES gstaf_audio_channel_converter(gstaf_audio_channel_converter_id),
    FOREIGN KEY (gstaf_audio_format_converter_id) REFERENCES gstaf_audio_format_converter(gstaf_audio_format_converter_id),
    FOREIGN KEY (gstaf_audio_rgvolume_id) REFERENCES gstaf_audio_rgvolume(gstaf_audio_rgvolume_id),
    FOREIGN KEY (gstaf_audio_volume_controller_id) REFERENCES gstaf_audio_volume_controller(gstaf_audio_volume_controller_id),
    FOREIGN KEY (gstaf_audio_loudness_controller_id) REFERENCES gstaf_audio_loudness_controller(gstaf_audio_loudness_controller_id),
    FOREIGN KEY (gstaf_audio_equalizer_id) REFERENCES gstaf_audio_equalizer(gstaf_audio_equalizer_id),
    FOREIGN KEY (gstaf_audio_post_level_id) REFERENCES gstaf_audio_post_level(gstaf_audio_post_level_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Statistics Tables
-- ============================================
CREATE TABLE pfmt_video_stat_config (
    pfmt_video_stat_config_id INT PRIMARY KEY AUTO_INCREMENT,
    stat_interval INT DEFAULT 5000,
    media_stat INT DEFAULT 1,
    enable_psnr INT DEFAULT 0,
    enable_last_key_frame INT DEFAULT 0,
    enable_possible_frame_dropped INT DEFAULT 1,
    enable_definite_frame_dropped INT DEFAULT 1,
    enable_framerate_monitor INT DEFAULT 0,
    gstaf_video_stat_processing_id INT,
    FOREIGN KEY (gstaf_video_stat_processing_id) REFERENCES gstaf_video_stat_processing(gstaf_video_stat_processing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_video_stat_data (
    pfmt_video_stat_data_id INT PRIMARY KEY AUTO_INCREMENT,
    psnr DECIMAL(10,2),
    psnr_avg DECIMAL(10,2),
    fps DECIMAL(10,2),
    fps_avg DECIMAL(10,2),
    possible_frames_dropped INT,
    definite_frames_dropped INT,
    bitrate INT,
    bitrate_avg INT,
    last_key_frame VARCHAR(255),
    track_status VARCHAR(50),
    video_info TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_audio_stat_config (
    pfmt_audio_stat_config_id INT PRIMARY KEY AUTO_INCREMENT,
    stat_interval INT DEFAULT 5000,
    media_stat INT DEFAULT 1,
    gstaf_audio_stat_processing_id INT,
    FOREIGN KEY (gstaf_audio_stat_processing_id) REFERENCES gstaf_audio_stat_processing(gstaf_audio_stat_processing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_audio_stat_data (
    pfmt_audio_stat_data_id INT PRIMARY KEY AUTO_INCREMENT,
    audio_level DECIMAL(10,2),
    bitrate INT,
    bitrate_avg INT,
    track_status VARCHAR(50),
    audio_info TEXT,
    vu_values TEXT,
    ppm_values TEXT,
    reconstructed_peak_values TEXT,
    cbs_values TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_stream_stat_config (
    pfmt_stream_stat_config_id INT PRIMARY KEY AUTO_INCREMENT,
    stat_interval INT DEFAULT 5000,
    media_stat INT DEFAULT 1,
    enable_percentage_completion INT DEFAULT 1,
    enable_media_info INT DEFAULT 1,
    enable_uptime INT DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_stream_stat_data (
    pfmt_stream_stat_data_id INT PRIMARY KEY AUTO_INCREMENT,
    stream_status VARCHAR(50),
    bitrate INT,
    bitrate_avg INT,
    bytes_total BIGINT,
    last_cue_time VARCHAR(255),
    last_cue_duration INT DEFAULT 0,
    last_cue_type VARCHAR(50),
    frame_status VARCHAR(50),
    packetizer_overhead INT,
    mux_overhead INT,
    uptime INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Process Group Tables
-- ============================================
CREATE TABLE pfmt_process_group (
    pfmt_process_group_id INT PRIMARY KEY AUTO_INCREMENT,
    num_track_mixer INT DEFAULT 2,
    pfmt_mixer_id VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_mixer (
    pfmt_mixer_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_process_group_id INT,
    track_type VARCHAR(50),
    parent_track VARCHAR(255),
    track_mixer_id INT,
    FOREIGN KEY (pfmt_process_group_id) REFERENCES pfmt_process_group(pfmt_process_group_id) ON DELETE CASCADE,
    INDEX idx_track_type (track_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_mix (
    gstaf_video_mix_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_mixer_id INT,
    video_mix_type VARCHAR(50) DEFAULT 'PROCESS',
    video_mix_specific_id INT,
    FOREIGN KEY (pfmt_mixer_id) REFERENCES pfmt_mixer(pfmt_mixer_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_mix_process (
    gstaf_video_mix_process_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_video_mix_id INT,
    input_track_name VARCHAR(255),
    num_sub_track INT DEFAULT 0,
    input_sub_track_name VARCHAR(255),
    gstaf_video_processing_id INT,
    gstaf_overlay_subtitle_id INT DEFAULT 0,
    output_track_name VARCHAR(255),
    FOREIGN KEY (gstaf_video_mix_id) REFERENCES gstaf_video_mix(gstaf_video_mix_id) ON DELETE CASCADE,
    FOREIGN KEY (gstaf_video_processing_id) REFERENCES gstaf_video_processing(gstaf_video_processing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_mix (
    gstaf_audio_mix_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_mixer_id INT,
    audio_mix_type VARCHAR(50) DEFAULT 'PROCESS',
    audio_mix_specific_id INT,
    FOREIGN KEY (pfmt_mixer_id) REFERENCES pfmt_mixer(pfmt_mixer_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_mix_process (
    gstaf_audio_mix_process_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_audio_mix_id INT,
    input_track_name VARCHAR(255),
    gstaf_audio_processing_id INT,
    output_track_name VARCHAR(255),
    FOREIGN KEY (gstaf_audio_mix_id) REFERENCES gstaf_audio_mix(gstaf_audio_mix_id) ON DELETE CASCADE,
    FOREIGN KEY (gstaf_audio_processing_id) REFERENCES gstaf_audio_processing(gstaf_audio_processing_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Profile Group Tables
-- ============================================
CREATE TABLE pfmt_profile_group (
    pfmt_profile_group_id INT PRIMARY KEY AUTO_INCREMENT,
    num_profile INT DEFAULT 1,
    multiprofile_sync INT DEFAULT 0,
    pfmt_profile_info_id VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfas_row_info (
    pfas_row_info_id INT PRIMARY KEY AUTO_INCREMENT,
    created_users_id INT,
    created_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_users_id INT,
    modified_time TIMESTAMP,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_profile_preset (
    pfmt_profile_preset_id INT PRIMARY KEY AUTO_INCREMENT,
    preset_name VARCHAR(255),
    preset VARCHAR(50) DEFAULT 'DUPLICATE',
    sys_bitrate INT DEFAULT 0,
    dyn_adapt_bitrate INT DEFAULT 1,
    num_video INT DEFAULT 1,
    pfmt_video_id VARCHAR(255),
    num_audio INT DEFAULT 1,
    pfmt_audio_id VARCHAR(255),
    pfas_row_info_id INT,
    FOREIGN KEY (pfas_row_info_id) REFERENCES pfas_row_info(pfas_row_info_id),
    INDEX idx_preset_name (preset_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_profile_info (
    pfmt_profile_info_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_profile_group_id INT,
    enable_status INT DEFAULT 1,
    pfmt_profile_preset_id INT,
    pfmt_output_group_id INT,
    num_metadata INT,
    FOREIGN KEY (pfmt_profile_group_id) REFERENCES pfmt_profile_group(pfmt_profile_group_id) ON DELETE CASCADE,
    FOREIGN KEY (pfmt_profile_preset_id) REFERENCES pfmt_profile_preset(pfmt_profile_preset_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_video_coding (
    gstaf_video_coding_id INT PRIMARY KEY AUTO_INCREMENT,
    vcodec VARCHAR(50),
    vbitrate INT,
    vcodec_type INT DEFAULT 0,
    vcodec_rc VARCHAR(50) DEFAULT 'CBR',
    codec_specific_id INT,
    gop_size INT,
    gop_mode VARCHAR(50),
    num_b_frames INT,
    num_ref_frames INT,
    entropy_mode VARCHAR(50),
    qp_i INT,
    qp_p INT,
    qp_b INT,
    min_qp INT,
    max_qp INT,
    vcodec_profile VARCHAR(50),
    vcodec_level VARCHAR(50),
    vcodec_preset VARCHAR(50),
    vcodec_tune VARCHAR(50),
    enable_cabac INT,
    enable_dct8x8 INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_video (
    pfmt_video_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_profile_preset_id INT,
    track_name VARCHAR(255),
    track_label VARCHAR(255),
    processing_type INT DEFAULT 0,
    gstaf_video_coding_id INT,
    gstaf_video_processing_id INT,
    pfmt_video_stat_data_id INT,
    pfmt_video_stat_config_id INT,
    FOREIGN KEY (pfmt_profile_preset_id) REFERENCES pfmt_profile_preset(pfmt_profile_preset_id) ON DELETE CASCADE,
    FOREIGN KEY (gstaf_video_coding_id) REFERENCES gstaf_video_coding(gstaf_video_coding_id),
    FOREIGN KEY (gstaf_video_processing_id) REFERENCES gstaf_video_processing(gstaf_video_processing_id),
    FOREIGN KEY (pfmt_video_stat_data_id) REFERENCES pfmt_video_stat_data(pfmt_video_stat_data_id),
    FOREIGN KEY (pfmt_video_stat_config_id) REFERENCES pfmt_video_stat_config(pfmt_video_stat_config_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_coding_aac (
    gstaf_audio_coding_aac_id INT PRIMARY KEY AUTO_INCREMENT,
    acodec_profile VARCHAR(50) DEFAULT 'LC',
    stream_format VARCHAR(50) DEFAULT 'RAW'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_audio_coding (
    gstaf_audio_coding_id INT PRIMARY KEY AUTO_INCREMENT,
    acodec VARCHAR(50),
    abitrate INT,
    acodec_type INT DEFAULT 0,
    acodec_rc VARCHAR(50) DEFAULT 'CBR',
    codec_specific_id INT,
    FOREIGN KEY (codec_specific_id) REFERENCES gstaf_audio_coding_aac(gstaf_audio_coding_aac_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_audio (
    pfmt_audio_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_profile_preset_id INT,
    track_name VARCHAR(255),
    track_label VARCHAR(255),
    processing_type INT DEFAULT 0,
    gstaf_audio_coding_id INT,
    gstaf_audio_processing_id INT,
    pfmt_audio_stat_data_id INT,
    pfmt_audio_stat_config_id INT,
    FOREIGN KEY (pfmt_profile_preset_id) REFERENCES pfmt_profile_preset(pfmt_profile_preset_id) ON DELETE CASCADE,
    FOREIGN KEY (gstaf_audio_coding_id) REFERENCES gstaf_audio_coding(gstaf_audio_coding_id),
    FOREIGN KEY (gstaf_audio_processing_id) REFERENCES gstaf_audio_processing(gstaf_audio_processing_id),
    FOREIGN KEY (pfmt_audio_stat_data_id) REFERENCES pfmt_audio_stat_data(pfmt_audio_stat_data_id),
    FOREIGN KEY (pfmt_audio_stat_config_id) REFERENCES pfmt_audio_stat_config(pfmt_audio_stat_config_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Output Group Tables
-- ============================================
CREATE TABLE pfmt_output_group (
    pfmt_output_group_id INT PRIMARY KEY AUTO_INCREMENT,
    num_output INT DEFAULT 1,
    pfmt_output_id VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_output (
    pfmt_output_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_output_group_id INT,
    enable_status INT DEFAULT 1,
    num_output_stream INT DEFAULT 1,
    num_track INT DEFAULT 2,
    track_name VARCHAR(255),
    pfmt_output_stream_id INT,
    pfmt_output_switcher_id INT,
    FOREIGN KEY (pfmt_output_group_id) REFERENCES pfmt_output_group(pfmt_output_group_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_output_switcher (
    pfmt_output_switcher_id INT PRIMARY KEY AUTO_INCREMENT,
    active_id INT,
    failure_type VARCHAR(50) DEFAULT '-1',
    failure_timeout INT DEFAULT 3,
    switch_revert INT DEFAULT 0,
    switch_time VARCHAR(50),
    pf_reserved_param_id INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_output_stream (
    pfmt_output_stream_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_output_id INT,
    output_stream_name VARCHAR(255),
    output_stream_master INT DEFAULT 0,
    delay_flag INT,
    buffer_type VARCHAR(50) DEFAULT 'MEMORY',
    underflow_timeout INT DEFAULT 3000,
    pause_flag INT DEFAULT 0,
    num_sink INT DEFAULT 1,
    gstaf_sink_id INT,
    gstaf_format_mux_id INT,
    gstaf_format_packetizer_id INT,
    gstaf_format_ec_encoder_id INT,
    gstaf_format_encryptor_id INT,
    pfmt_stream_stat_data_id INT,
    pfmt_stream_stat_config_id INT,
    FOREIGN KEY (pfmt_output_id) REFERENCES pfmt_output(pfmt_output_id) ON DELETE CASCADE,
    FOREIGN KEY (pfmt_stream_stat_data_id) REFERENCES pfmt_stream_stat_data(pfmt_stream_stat_data_id),
    FOREIGN KEY (pfmt_stream_stat_config_id) REFERENCES pfmt_stream_stat_config(pfmt_stream_stat_config_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Format Mux Tables (MPEG-TS)
-- ============================================
CREATE TABLE gstaf_format_mux (
    gstaf_format_mux_id INT PRIMARY KEY AUTO_INCREMENT,
    mux_name VARCHAR(50),
    mux_type INT DEFAULT 0,
    mux_id INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_ts (
    gstaf_format_mux_mpegts_ts_id INT PRIMARY KEY AUTO_INCREMENT,
    transport_stream_id INT DEFAULT 0,
    original_network_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_program (
    gstaf_format_mux_mpegts_program_id INT PRIMARY KEY AUTO_INCREMENT,
    num_program INT DEFAULT 0,
    prg_interval INT DEFAULT 100,
    gstaf_format_mux_mpegts_program_info_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_tot (
    gstaf_format_mux_mpegts_tot_id INT PRIMARY KEY AUTO_INCREMENT,
    tot_interval INT DEFAULT 0,
    country_code INT DEFAULT 0,
    country_region_code INT DEFAULT 0,
    local_time_offset_polarity INT DEFAULT 0,
    local_time_offset INT DEFAULT 0,
    time_of_change INT DEFAULT 0,
    next_time_offset INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_eit (
    gstaf_format_mux_mpegts_eit_id INT PRIMARY KEY AUTO_INCREMENT,
    eit_interval INT DEFAULT 0,
    event_id INT DEFAULT 0,
    start_time TIMESTAMP,
    eit_duration INT DEFAULT 0,
    running_status INT DEFAULT 0,
    free_ca_mode INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_sdt (
    gstaf_format_mux_mpegts_sdt_id INT PRIMARY KEY AUTO_INCREMENT,
    sdt_interval INT DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_nit (
    gstaf_format_mux_mpegts_nit_id INT PRIMARY KEY AUTO_INCREMENT,
    nit_interval INT DEFAULT 0,
    network_name VARCHAR(255),
    network_id INT DEFAULT 0,
    diversity_mode INT DEFAULT 0,
    interleaver_presence INT DEFAULT 0,
    interleaver_type INT DEFAULT 0,
    Polarization INT DEFAULT 0,
    roll_off INT DEFAULT 0,
    modulation_mode INT DEFAULT 0,
    code_rate INT DEFAULT 0,
    symbol_rate INT DEFAULT 0,
    nit_bandwidth INT DEFAULT 0,
    nit_priority INT DEFAULT 0,
    constellation_hierarchy INT DEFAULT 0,
    guard_interval INT DEFAULT 0,
    transmission_mode INT DEFAULT 0,
    common_frequency INT DEFAULT 0,
    common_multiplier INT DEFAULT 0,
    nof_late_taps INT DEFAULT 0,
    nof_slices INT DEFAULT 0,
    slice_distance INT DEFAULT 0,
    non_late_increments INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_cat (
    gstaf_format_mux_mpegts_cat_id INT PRIMARY KEY AUTO_INCREMENT,
    cat_interval INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_pat (
    gstaf_format_mux_mpegts_pat_id INT PRIMARY KEY AUTO_INCREMENT,
    pat_interval INT DEFAULT 100
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts_tdt (
    gstaf_format_mux_mpegts_tdt_id INT PRIMARY KEY AUTO_INCREMENT,
    tdt_interval INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_mux_mpegts (
    gstaf_format_mux_mpegts_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_format_mux_id INT,
    ts_alignment INT DEFAULT 7,
    ts_mode VARCHAR(50) DEFAULT 'DVB',
    rc_mode VARCHAR(50),
    bitrate INT,
    peak_bitrate INT,
    overhead INT,
    refresh_interval INT,
    packet_size INT DEFAULT 188,
    pcr_from_pts INT DEFAULT 0,
    n_pcr_offset INT DEFAULT 0,
    cbr_acccuracy VARCHAR(50) DEFAULT 'NORMAL',
    gstaf_format_mux_mpegts_ts_id INT,
    gstaf_format_mux_mpegts_pat_id INT,
    gstaf_format_mux_mpegts_cat_id INT,
    gstaf_format_mux_mpegts_sdt_id INT,
    gstaf_format_mux_mpegts_nit_id INT,
    gstaf_format_mux_mpegts_eit_id INT,
    gstaf_format_mux_mpegts_tdt_id INT,
    gstaf_format_mux_mpegts_tot_id INT,
    gstaf_format_mux_mpegts_program_id INT,
    FOREIGN KEY (gstaf_format_mux_id) REFERENCES gstaf_format_mux(gstaf_format_mux_id) ON DELETE CASCADE,
    FOREIGN KEY (gstaf_format_mux_mpegts_ts_id) REFERENCES gstaf_format_mux_mpegts_ts(gstaf_format_mux_mpegts_ts_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_pat_id) REFERENCES gstaf_format_mux_mpegts_pat(gstaf_format_mux_mpegts_pat_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_cat_id) REFERENCES gstaf_format_mux_mpegts_cat(gstaf_format_mux_mpegts_cat_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_sdt_id) REFERENCES gstaf_format_mux_mpegts_sdt(gstaf_format_mux_mpegts_sdt_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_nit_id) REFERENCES gstaf_format_mux_mpegts_nit(gstaf_format_mux_mpegts_nit_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_eit_id) REFERENCES gstaf_format_mux_mpegts_eit(gstaf_format_mux_mpegts_eit_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_tdt_id) REFERENCES gstaf_format_mux_mpegts_tdt(gstaf_format_mux_mpegts_tdt_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_tot_id) REFERENCES gstaf_format_mux_mpegts_tot(gstaf_format_mux_mpegts_tot_id),
    FOREIGN KEY (gstaf_format_mux_mpegts_program_id) REFERENCES gstaf_format_mux_mpegts_program(gstaf_format_mux_mpegts_program_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_packetizer (
    gstaf_format_packetizer_id INT PRIMARY KEY AUTO_INCREMENT,
    packetizer_type VARCHAR(50) DEFAULT 'NONE',
    packetizer_specific_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_format_encryptor (
    gstaf_format_encryptor_id INT PRIMARY KEY AUTO_INCREMENT,
    encryptor_dummy INT DEFAULT 0,
    pf_reserved_param_id INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Sink Tables
-- ============================================
CREATE TABLE gstaf_sink (
    gstaf_sink_id INT PRIMARY KEY AUTO_INCREMENT,
    sink_name VARCHAR(255),
    sink_type VARCHAR(100),
    render_delay INT DEFAULT 0,
    reconnect_interval INT DEFAULT 3000,
    initial_reconnect_count INT,
    reconnect_count INT DEFAULT 99,
    connection_timeout INT,
    immediate_reconnect INT,
    sink_cdn VARCHAR(255),
    sink_id INT,
    INDEX idx_sink_type (sink_type),
    INDEX idx_sink_name (sink_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE gstaf_sink_stream_preview (
    gstaf_sink_stream_preview_id INT PRIMARY KEY AUTO_INCREMENT,
    gstaf_sink_id INT,
    profile_preview_video_location TEXT,
    playback_url TEXT,
    preview_pop_up INT DEFAULT 1,
    FOREIGN KEY (gstaf_sink_id) REFERENCES gstaf_sink(gstaf_sink_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Cluster Group Tables
-- ============================================
CREATE TABLE pfmt_cluster_group (
    pfmt_cluster_group_id INT PRIMARY KEY AUTO_INCREMENT,
    num_cluster INT DEFAULT 1,
    pfmt_cluster_id VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_cluster (
    pfmt_cluster_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_cluster_group_id INT,
    cluster_name VARCHAR(255),
    cluster_type VARCHAR(100),
    num_profile INT DEFAULT 1,
    profile_name VARCHAR(255),
    output_status INT DEFAULT 1,
    FOREIGN KEY (pfmt_cluster_group_id) REFERENCES pfmt_cluster_group(pfmt_cluster_group_id) ON DELETE CASCADE,
    INDEX idx_cluster_type (cluster_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Job Statistics Tables
-- ============================================
CREATE TABLE pfmt_job_stat_config (
    pfmt_job_stat_config_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_job_id INT,
    stat_interval INT DEFAULT 5000,
    enable_stat INT DEFAULT 1,
    enable_status INT,
    enable_percentage_completion INT,
    enable_buffering INT,
    enable_latency INT,
    system_stat INT DEFAULT 1,
    enable_fatal_error INT,
    FOREIGN KEY (pfmt_job_id) REFERENCES pfmt_job(pfmt_job_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE pfmt_job_stat_data (
    pfmt_job_stat_data_id INT PRIMARY KEY AUTO_INCREMENT,
    pfmt_job_id INT,
    job_status VARCHAR(50),
    percentage_completion DECIMAL(5,2),
    buffering INT,
    latency INT,
    cpu_load DECIMAL(5,2),
    cpu_load_avg DECIMAL(5,2),
    memory_load DECIMAL(5,2),
    memory_load_avg DECIMAL(5,2),
    FOREIGN KEY (pfmt_job_id) REFERENCES pfmt_job(pfmt_job_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Add Foreign Key Constraints to Main Job Table
-- ============================================
ALTER TABLE pfmt_job
    ADD CONSTRAINT fk_job_input_group 
        FOREIGN KEY (pfmt_input_group_id) REFERENCES pfmt_input_group(pfmt_input_group_id),
    ADD CONSTRAINT fk_job_profile_group 
        FOREIGN KEY (pfmt_profile_group_id) REFERENCES pfmt_profile_group(pfmt_profile_group_id),
    ADD CONSTRAINT fk_job_process_group 
        FOREIGN KEY (pfmt_process_group_id) REFERENCES pfmt_process_group(pfmt_process_group_id),
    ADD CONSTRAINT fk_job_cluster_group 
        FOREIGN KEY (pfmt_cluster_group_id) REFERENCES pfmt_cluster_group(pfmt_cluster_group_id);

-- ============================================
-- End of Schema
-- ============================================
