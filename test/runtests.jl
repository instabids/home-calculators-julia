using Test
using HomeCalculators

@testset "HomeCalculators.jl — 36 Pure-Math Calculators & OHQS v1.11.1 Validators" begin
    ver = package_version_info()
    @test ver.package_version == "1.0.0"
    @test ver.ohqs_version == "1.11.1"

    cat = list_calculators()
    @test length(cat) == 36
    @test length(unique(c.slug for c in cat)) == 36
    @test all(startswith(c.web_url, "https://instabids.ai/us/calculators") for c in cat)

    rp = roof_pitch(6.0, 12.0)
    @test rp.rise_per_12 == 6.0
    @test rp.angle_degrees == 26.57
    @test rp.slope_percent == 50.0
    @test rp.pitch_multiplier == 1.118

    rs = roof_squares(2000.0; pitch_rise_per_12=6.0, waste_percent=10.0, bundles_per_square=3, underlayment_sqft_per_roll=400.0)
    @test rs.roofing_squares == 24.6
    @test rs.shingle_bundles == 74
    @test rs.underlayment_rolls == 7

    sm = siding_materials(1200.0; openings_sqft=150.0, waste_percent=10.0, panel_coverage_sqft=10.0)
    @test sm.net_sqft == 1050.0
    @test sm.siding_squares == 11.55
    @test sm.panels_needed == 116

    gd = gutter_downspout_sizing(1500.0; rainfall_in_per_hr=4.0, downspout_capacity_sqft=600.0)
    @test gd.peak_runoff_gpm == 62.34
    @test gd.recommended_downspouts == 3

    cs = concrete_slab(20.0, 10.0; thickness_in=4.0, waste_percent=10.0)
    @test cs.area_sqft == 200.0
    @test cs.total_cubic_yards == 2.716
    @test cs.bags_80lb == 123

    sc = sonotube_concrete(12.0, 36.0; tube_count=4, waste_percent=10.0)
    @test sc.tube_count == 4
    @test sc.bags_80lb == 18

    at = asphalt_tonnage(40.0, 12.0; compacted_depth_in=3.0, density_lb_per_cuft=145.0, waste_percent=5.0)
    @test at.area_sqft == 480.0
    @test at.estimated_tons == 9.14

    db = deck_boards(16.0, 12.0; board_width_in=5.5, board_gap_in=0.125, board_length_ft=12.0, waste_percent=10.0)
    @test db.board_rows == 26
    @test db.boards_needed == 39

    rb = railing_balusters(10.0; baluster_width_in=1.5, max_clear_spacing_in=4.0)
    @test rb.balusters_needed == 22
    @test rb.actual_clear_spacing_in <= 4.0

    fm = fence_materials(100.0; post_spacing_ft=8.0, rails_per_section=3, picket_width_in=5.5, picket_gap_in=0.25, concrete_bags_per_post=2, waste_percent=10.0)
    @test fm.sections == 13
    @test fm.posts_needed == 14
    @test fm.rails_needed == 39
    @test fm.concrete_bags_needed == 28

    bf = board_feet(2.0, 6.0, 10.0; quantity=8)
    @test bf.board_feet_per_piece == 10.0
    @test bf.total_board_feet == 80.0

    sg = stair_geometry(108.0; target_riser_in=7.25, tread_depth_in=10.5)
    @test sg.riser_count == 15
    @test sg.tread_count == 14
    @test sg.total_run_in == 147.0

    wr = wheelchair_ramp_slope(24.0; slope_ratio_denominator=12.0, max_single_run_ft=30.0)
    @test wr.run_feet == 24.0
    @test wr.intermediate_landings == 0

    pc = paint_coverage(800.0; coats=2, coverage_sqft_per_gallon=350.0, openings_sqft=100.0)
    @test pc.net_area_sqft == 700.0
    @test pc.gallons_to_buy == 4

    ds = drywall_sheets(640.0; sheet_length_ft=8.0, sheet_width_ft=4.0, waste_percent=10.0)
    @test ds.sheets_needed == 22
    @test ds.screws_estimated == 704

    tm = tile_and_mortar(200.0; tile_length_in=12.0, tile_width_in=12.0, waste_percent=10.0, mortar_sqft_per_50lb_bag=80.0, grout_sqft_per_10lb_bag=100.0)
    @test tm.tiles_needed == 220
    @test tm.thinset_50lb_bags == 3
    @test tm.grout_10lb_bags == 3

    bt = backsplash_tile(120.0, 18.0; tile_length_in=6.0, tile_width_in=3.0, waste_percent=15.0)
    @test bt.net_area_sqft == 15.0
    @test bt.tiles_needed == 138

    hf = hardwood_flooring(20.0, 15.0; sqft_per_box=20.0, waste_percent=10.0)
    @test hf.net_area_sqft == 300.0
    @test hf.boxes_needed == 17

    ca = carpet_area(15.0, 12.0; roll_width_ft=12.0, waste_percent=10.0)
    @test ca.total_sqft == 198.0
    @test ca.total_sqyd == 22.0
    @test ca.linear_feet_of_roll == 16.5

    ai = attic_insulation(1200.0; target_r_value=49.0, existing_r_value=14.0, r_per_inch=3.5, bag_coverage_sqft_at_r_added=40.0)
    @test ai.added_r_value == 35.0
    @test ai.added_depth_in == 10.0
    @test ai.bags_needed == 30

    hv = btu_hvac_sizing(2000.0; ceiling_height_ft=8.0, btu_per_sqft=25.0)
    @test hv.estimated_btu_per_hr == 50000
    @test hv.nominal_half_ton_step == 4.5

    cfm = cfm_airflow(20.0, 15.0; height_ft=8.0, air_changes_per_hour=6.0)
    @test cfm.room_volume_cuft == 2400.0
    @test cfm.required_cfm == 240.0

    fan = bathroom_exhaust_fan(80.0; ceiling_height_ft=9.0)
    @test fan.recommended_min_cfm == 96

    deh = dehumidifier_sizing(1000.0; dampness="moderate")
    @test deh.recommended_pints_per_day == 35

    wh = water_heater_sizing(4; simultaneous_showers=2, simultaneous_faucets=1, shower_gpm=2.0, faucet_gpm=1.0)
    @test wh.peak_demand_gpm == 5.0
    @test wh.recommended_tank_fhr_gallons == 88

    ep = electrical_panel_load(2000.0; small_appliance_circuits=2, laundry_circuits=1, fixed_appliances_va=10000.0, voltage=240.0)
    @test ep.general_connected_va == 10500
    @test ep.general_demand_va == 5625
    @test ep.total_demand_va == 15625
    @test ep.estimated_amps == 65.1

    sb = solar_battery_sizing(30.0; backup_days=1.0, depth_of_discharge=0.85, round_trip_efficiency=0.90)
    @test sb.usable_kwh_required == 30.0
    @test sb.nominal_battery_kwh == 39.22

    mv = mulch_volume(400.0; depth_in=3.0, bag_cuft=2.0)
    @test mv.cubic_feet == 100.0
    @test mv.bags_needed == 50

    gv = gravel_volume(20.0, 10.0; depth_in=4.0, tons_per_cubic_yard=1.4, waste_percent=10.0)
    @test gv.cubic_yards == 2.716
    @test gv.estimated_tons == 3.8

    atf = artificial_turf_area(30.0, 15.0; roll_width_ft=15.0, infill_lbs_per_sqft=1.5, waste_percent=10.0)
    @test atf.net_area_sqft == 450.0
    @test atf.roll_linear_feet == 33.0
    @test atf.infill_pounds == 675.0

    gs = grass_seed(5000.0; lbs_per_1000_sqft=5.0)
    @test gs.seed_pounds == 25.0

    pp = pool_pump_sizing(15000.0; turnover_hours=8.0)
    @test pp.required_gpm == 31.25

    sf = square_footage(40.0, 25.0)
    @test sf.square_feet == 1000.0
    @test sf.square_yards == 111.111

    cy = cubic_yards(9.0, 6.0, 3.0)
    @test cy.cubic_feet == 162.0
    @test cy.cubic_yards == 6.0

    pv = pipe_volume(4.0, 100.0)
    @test pv.us_gallons > 65.0 && pv.liters > 245.0

    tv = tank_volume_cylinder(6.0, 8.0)
    @test tv.us_gallons > 1690.0 && tv.liters > 6400.0

    @test_throws ArgumentError concrete_slab(-1.0, 10.0)
    @test_throws ArgumentError siding_materials(100.0; openings_sqft=100.0)
    @test_throws ArgumentError dehumidifier_sizing(500.0; dampness="flooded")
    @test_throws ArgumentError solar_battery_sizing(20.0; depth_of_discharge=1.2)
    @test_throws ArgumentError water_heater_sizing(0)

    # OHQS v1.11.1 Offline Validators & RFC 0001 Branching
    valid_form = Dict{String,Any}(
        "schema_version" => "1.0.0",
        "form_id" => "roof.replacement.v1",
        "license" => "CC-BY-4.0",
        "questions" => Any[
            Dict{String,Any}(
                "id" => "material_type",
                "answer_type" => "single_select",
                "prompt" => Dict("en" => "Select roofing material", "es" => "Seleccione el material del techo"),
            ),
            Dict{String,Any}(
                "id" => "tear_off_layers",
                "answer_type" => "number",
                "prompt" => Dict("en" => "Existing shingle layers", "es" => "Capas existentes de tejas"),
                "when" => Dict("question_id" => "material_type", "op" => "equals", "values" => ["asphalt"]),
            ),
        ],
    )
    @test ohqs_validate_form(valid_form).valid
    @test length(ohqs_visible_questions(valid_form, Dict("material_type" => "asphalt"))) == 2
    @test length(ohqs_visible_questions(valid_form, Dict("material_type" => "metal"))) == 1

    bad_form = Dict{String,Any}(
        "license" => "MIT",
        "form_id" => "roof.replacement.v1",
        "questions" => Any[
            Dict{String,Any}(
                "id" => "q1",
                "answer_type" => "single_select",
                "prompt" => Dict("en" => "Costs " * "\$" * "500 extra?", "es" => "Costo extra?"),
                "when" => Dict("question_id" => "q2", "op" => "equals", "values" => ["yes"]),
            ),
        ],
    )
    res_bad_form = ohqs_validate_form(bad_form)
    @test !res_bad_form.valid && length(res_bad_form.issues) >= 3

    valid_pack = Dict{String,Any}(
        "license" => "CC-BY-4.0",
        "trade_slug" => "roof.replacement",
        "scope_items" => Any[Dict("id" => "tear_off")],
        "site_measurements" => Any[Dict("id" => "area")],
        "exclusions" => Any[Dict("id" => "truss")],
    )
    @test ohqs_validate_five_module_pack(valid_pack).valid

    bad_pack = Dict{String,Any}(
        "license" => "CC-BY-4.0",
        "trade_slug" => "roof.replacement",
        "scope_items" => Any[Dict("id" => "tear_off", "note" => "Fee " * "\$" * "250")],
        "site_measurements" => Any[Dict("id" => "area")],
        "exclusions" => Any[],
    )
    @test !ohqs_validate_five_module_pack(bad_pack).valid

    valid_overlay = Dict{String,Any}(
        "license" => "CC-BY-4.0",
        "status" => "published",
        "disclaimer" => "Informational public-record summary only; not legal advice.",
        "source_urls" => ["https://www.sf.gov/information--check-if-your-construction-project-needs-permit"],
    )
    @test ohqs_validate_city_overlay(valid_overlay).valid

    bad_overlay = Dict{String,Any}(
        "license" => "CC-BY-4.0",
        "status" => "in_audit",
        "disclaimer" => "Summary only.",
        "source_urls" => ["https://example.com/not-official"],
    )
    res_bad_ov = ohqs_validate_city_overlay(bad_overlay)
    @test !res_bad_ov.valid && length(res_bad_ov.issues) >= 3
end
