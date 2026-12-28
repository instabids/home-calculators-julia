module HomeCalculators

export package_version_info,
    list_calculators,
    roof_pitch,
    roof_squares,
    siding_materials,
    gutter_downspout_sizing,
    concrete_slab,
    sonotube_concrete,
    asphalt_tonnage,
    deck_boards,
    railing_balusters,
    fence_materials,
    board_feet,
    stair_geometry,
    wheelchair_ramp_slope,
    paint_coverage,
    drywall_sheets,
    tile_and_mortar,
    backsplash_tile,
    hardwood_flooring,
    carpet_area,
    attic_insulation,
    btu_hvac_sizing,
    cfm_airflow,
    bathroom_exhaust_fan,
    dehumidifier_sizing,
    water_heater_sizing,
    electrical_panel_load,
    solar_battery_sizing,
    mulch_volume,
    gravel_volume,
    artificial_turf_area,
    grass_seed,
    pool_pump_sizing,
    square_footage,
    cubic_yards,
    pipe_volume,
    tank_volume_cylinder,
    ohqs_visible_questions,
    ohqs_validate_form,
    ohqs_validate_five_module_pack,
    ohqs_validate_city_overlay

const GAL_PER_CUFT = 7.480519
const LITERS_PER_GAL = 3.785412
const SQFT_PER_ACRE = 43560.0
const SQFT_PER_SQM = 10.76391
const CUFT_PER_CUYD = 27.0
const CUFT_PER_CUM = 35.314667

const OFFICIAL_MUNICIPAL_HOSTS = Set([
    "flrules.org",
    "www.davenportiowa.com",
    "www.houstonpermittingcenter.org",
    "dallascityhall.com",
    "www.denvergov.org",
])

const VALID_ANSWER_TYPES = Set([
    "single_select",
    "multi_select",
    "number",
    "text",
    "boolean",
    "choice",
    "measurement",
    "photo",
])

function _require_pos(val::Real, name::AbstractString)::Float64
    v = Float64(val)
    if !isfinite(v) || v <= 0.0
        throw(ArgumentError("$name must be a finite positive number"))
    end
    return v
end

function _require_nonneg(val::Real, name::AbstractString)::Float64
    v = Float64(val)
    if !isfinite(v) || v < 0.0
        throw(ArgumentError("$name must be a finite non-negative number"))
    end
    return v
end

function _require_pos_int(val::Integer, name::AbstractString)::Int
    v = Int(val)
    if v <= 0
        throw(ArgumentError("$name must be a positive integer"))
    end
    return v
end

function _require_nonneg_int(val::Integer, name::AbstractString)::Int
    v = Int(val)
    if v < 0
        throw(ArgumentError("$name must be a non-negative integer"))
    end
    return v
end

# Half-away-from-zero rounding for exact 15-language numeric parity.
function _r_round(x::Float64, digits::Int=2)::Float64
    factor = 10.0^digits
    return floor(x * factor + 0.5 + 1e-12) / factor
end

function _r_ceil(x::Float64)::Int
    return Int(ceil(round(x; digits=9)))
end

function _r_round_int(x::Float64)::Int
    return Int(floor(x + 0.5 + 1e-12))
end

function _fmt_num(x::Float64)::String
    if isinteger(x)
        return string(Int(x))
    end
    return string(x)
end

package_version_info() = (package_version="1.0.0", ohqs_version="1.11.1")

function list_calculators()
    return [
        (slug="artificial-turf", fn="artificial_turf_area", web_url="https://instabids.ai/us/calculators/artificial-turf"),
        (slug="asphalt", fn="asphalt_tonnage", web_url="https://instabids.ai/us/calculators/asphalt"),
        (slug="attic-insulation-sizing", fn="attic_insulation", web_url="https://instabids.ai/us/calculators/attic-insulation-sizing"),
        (slug="backsplash-tile", fn="backsplash_tile", web_url="https://instabids.ai/us/calculators/backsplash-tile"),
        (slug="bathroom-exhaust-fan", fn="bathroom_exhaust_fan", web_url="https://instabids.ai/us/calculators/bathroom-exhaust-fan"),
        (slug="board-foot", fn="board_feet", web_url="https://instabids.ai/us/calculators/board-foot"),
        (slug="btu-hvac-sizing", fn="btu_hvac_sizing", web_url="https://instabids.ai/us/calculators/btu-hvac-sizing"),
        (slug="carpet", fn="carpet_area", web_url="https://instabids.ai/us/calculators/carpet"),
        (slug="cfm-airflow", fn="cfm_airflow", web_url="https://instabids.ai/us/calculators/cfm-airflow"),
        (slug="concrete", fn="concrete_slab", web_url="https://instabids.ai/us/calculators/concrete"),
        (slug="cubic-yard", fn="cubic_yards", web_url="https://instabids.ai/us/calculators/cubic-yard"),
        (slug="deck-boards", fn="deck_boards", web_url="https://instabids.ai/us/calculators/deck-boards"),
        (slug="dehumidifier-sizing", fn="dehumidifier_sizing", web_url="https://instabids.ai/us/calculators/dehumidifier-sizing"),
        (slug="drywall", fn="drywall_sheets", web_url="https://instabids.ai/us/calculators/drywall"),
        (slug="electrical-panel-load", fn="electrical_panel_load", web_url="https://instabids.ai/us/calculators/electrical-panel-load"),
        (slug="fence-materials", fn="fence_materials", web_url="https://instabids.ai/us/calculators/fence-materials"),
        (slug="grass-seed", fn="grass_seed", web_url="https://instabids.ai/us/calculators/grass-seed"),
        (slug="gravel", fn="gravel_volume", web_url="https://instabids.ai/us/calculators/gravel"),
        (slug="gutter-downspout-sizing", fn="gutter_downspout_sizing", web_url="https://instabids.ai/us/calculators/gutter-guards"),
        (slug="hardwood-flooring", fn="hardwood_flooring", web_url="https://instabids.ai/us/calculators/hardwood-flooring"),
        (slug="mulch", fn="mulch_volume", web_url="https://instabids.ai/us/calculators/mulch"),
        (slug="paint", fn="paint_coverage", web_url="https://instabids.ai/us/calculators/paint"),
        (slug="pipe-volume", fn="pipe_volume", web_url="https://instabids.ai/us/calculators/pipe-volume"),
        (slug="pool-pump-sizing", fn="pool_pump_sizing", web_url="https://instabids.ai/us/calculators/pool-pump-sizing"),
        (slug="railing-baluster", fn="railing_balusters", web_url="https://instabids.ai/us/calculators/railing-baluster"),
        (slug="roof-pitch", fn="roof_pitch", web_url="https://instabids.ai/us/calculators/roof-pitch"),
        (slug="roof-squares", fn="roof_squares", web_url="https://instabids.ai/us/calculators/roof-squares"),
        (slug="siding-materials", fn="siding_materials", web_url="https://instabids.ai/us/calculators/siding-materials"),
        (slug="solar-battery-sizing", fn="solar_battery_sizing", web_url="https://instabids.ai/us/calculators/solar-battery-sizing"),
        (slug="sonotube-concrete", fn="sonotube_concrete", web_url="https://instabids.ai/us/calculators/sonotube-concrete"),
        (slug="square-footage", fn="square_footage", web_url="https://instabids.ai/us/calculators/square-footage"),
        (slug="stair-geometry", fn="stair_geometry", web_url="https://instabids.ai/us/calculators"),
        (slug="tank-volume", fn="tank_volume_cylinder", web_url="https://instabids.ai/us/calculators/tank-volume"),
        (slug="tile-grout-mortar", fn="tile_and_mortar", web_url="https://instabids.ai/us/calculators/tile-grout-mortar"),
        (slug="water-heater-sizing", fn="water_heater_sizing", web_url="https://instabids.ai/us/calculators/water-heater-sizing"),
        (slug="wheelchair-ramp-slope", fn="wheelchair_ramp_slope", web_url="https://instabids.ai/us/calculators/wheelchair-ramp-slope"),
    ]
end

# --- Roofing & Exterior ---

function roof_pitch(rise_in::Real, run_in::Real=12.0)
    rise = _require_nonneg(rise_in, "rise_in")
    run = _require_pos(run_in, "run_in")
    ratio_12 = (rise / run) * 12.0
    angle_deg = atan(rise, run) * 180.0 / pi
    slope_pct = (rise / run) * 100.0
    mult = hypot(rise, run) / run
    r12 = _r_round(ratio_12, 2)
    return (
        pitch_ratio="$(_fmt_num(r12))/12",
        rise_per_12=r12,
        angle_degrees=_r_round(angle_deg, 2),
        slope_percent=_r_round(slope_pct, 2),
        pitch_multiplier=_r_round(mult, 4),
    )
end

function roof_squares(
    footprint_sqft::Real;
    pitch_rise_per_12::Real=6.0,
    waste_percent::Real=10.0,
    bundles_per_square::Integer=3,
    underlayment_sqft_per_roll::Real=400.0,
)
    fp = _require_pos(footprint_sqft, "footprint_sqft")
    rise = _require_nonneg(pitch_rise_per_12, "pitch_rise_per_12")
    waste = _require_nonneg(waste_percent, "waste_percent")
    bps = _require_pos_int(bundles_per_square, "bundles_per_square")
    roll_sqft = _require_pos(underlayment_sqft_per_roll, "underlayment_sqft_per_roll")
    mult = hypot(rise, 12.0) / 12.0
    sloped = fp * mult
    total = sloped * (1.0 + waste / 100.0)
    squares = total / 100.0
    return (
        pitch_multiplier=_r_round(mult, 4),
        sloped_sqft=_r_round(sloped, 2),
        total_sqft_with_waste=_r_round(total, 2),
        roofing_squares=_r_round(squares, 2),
        shingle_bundles=_r_ceil(squares * bps),
        underlayment_rolls=_r_ceil(total / roll_sqft),
    )
end

function siding_materials(
    wall_area_sqft::Real;
    openings_sqft::Real=0.0,
    waste_percent::Real=10.0,
    panel_coverage_sqft::Real=10.0,
)
    wall = _require_pos(wall_area_sqft, "wall_area_sqft")
    openings = _require_nonneg(openings_sqft, "openings_sqft")
    if openings >= wall
        throw(ArgumentError("openings_sqft must be less than wall_area_sqft"))
    end
    waste = _require_nonneg(waste_percent, "waste_percent")
    panel_cov = _require_pos(panel_coverage_sqft, "panel_coverage_sqft")
    net = wall - openings
    total = net * (1.0 + waste / 100.0)
    return (
        net_sqft=_r_round(net, 2),
        total_sqft_with_waste=_r_round(total, 2),
        siding_squares=_r_round(total / 100.0, 2),
        panels_needed=_r_ceil(total / panel_cov),
    )
end

function gutter_downspout_sizing(
    roof_drainage_sqft::Real;
    rainfall_in_per_hr::Real=4.0,
    downspout_capacity_sqft::Real=600.0,
)
    area = _require_pos(roof_drainage_sqft, "roof_drainage_sqft")
    rain = _require_pos(rainfall_in_per_hr, "rainfall_in_per_hr")
    cap = _require_pos(downspout_capacity_sqft, "downspout_capacity_sqft")
    peak_gpm = area * rain * 0.01039
    return (
        roof_drainage_sqft=_r_round(area, 2),
        peak_runoff_gpm=_r_round(peak_gpm, 2),
        recommended_downspouts=max(1, _r_ceil(area / cap)),
    )
end

# --- Concrete, Masonry & Paving ---

function concrete_slab(length_ft::Real, width_ft::Real; thickness_in::Real=4.0, waste_percent::Real=10.0)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    t = _require_pos(thickness_in, "thickness_in")
    waste = _require_nonneg(waste_percent, "waste_percent")
    base_cuft = l * w * (t / 12.0)
    total_cuft = base_cuft * (1.0 + waste / 100.0)
    return (
        area_sqft=_r_round(l * w, 2),
        base_cubic_feet=_r_round(base_cuft, 2),
        total_cubic_feet=_r_round(total_cuft, 2),
        total_cubic_yards=_r_round(total_cuft / CUFT_PER_CUYD, 3),
        bags_60lb=_r_ceil(total_cuft / 0.45),
        bags_80lb=_r_ceil(total_cuft / 0.60),
    )
end

function sonotube_concrete(diameter_in::Real, depth_in::Real; tube_count::Integer=1, waste_percent::Real=10.0)
    diam_ft = _require_pos(diameter_in, "diameter_in") / 12.0
    depth_ft = _require_pos(depth_in, "depth_in") / 12.0
    count = _require_pos_int(tube_count, "tube_count")
    waste = _require_nonneg(waste_percent, "waste_percent")
    per_tube = pi * ((diam_ft / 2.0)^2) * depth_ft
    total = per_tube * count * (1.0 + waste / 100.0)
    return (
        tube_count=count,
        cubic_feet_per_tube=_r_round(per_tube, 3),
        total_cubic_feet=_r_round(total, 3),
        total_cubic_yards=_r_round(total / CUFT_PER_CUYD, 3),
        bags_80lb=_r_ceil(total / 0.60),
    )
end

function asphalt_tonnage(
    length_ft::Real,
    width_ft::Real;
    compacted_depth_in::Real=3.0,
    density_lb_per_cuft::Real=145.0,
    waste_percent::Real=5.0,
)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    d = _require_pos(compacted_depth_in, "compacted_depth_in")
    density = _require_pos(density_lb_per_cuft, "density_lb_per_cuft")
    waste = _require_nonneg(waste_percent, "waste_percent")
    cuft = l * w * (d / 12.0) * (1.0 + waste / 100.0)
    tons = (cuft * density) / 2000.0
    return (
        area_sqft=_r_round(l * w, 2),
        cubic_yards=_r_round(cuft / CUFT_PER_CUYD, 3),
        estimated_tons=_r_round(tons, 2),
    )
end

# --- Decking, Fencing & Carpentry ---

function deck_boards(
    deck_length_ft::Real,
    deck_width_ft::Real;
    board_width_in::Real=5.5,
    board_gap_in::Real=0.125,
    board_length_ft::Real=12.0,
    waste_percent::Real=10.0,
)
    d_len = _require_pos(deck_length_ft, "deck_length_ft")
    d_wid = _require_pos(deck_width_ft, "deck_width_ft")
    b_wid = _require_pos(board_width_in, "board_width_in")
    gap = _require_nonneg(board_gap_in, "board_gap_in")
    b_len = _require_pos(board_length_ft, "board_length_ft")
    waste = _require_nonneg(waste_percent, "waste_percent")
    rows = _r_ceil((d_wid * 12.0) / (b_wid + gap))
    total_lin = rows * d_len * (1.0 + waste / 100.0)
    return (
        deck_area_sqft=_r_round(d_len * d_wid, 2),
        board_rows=rows,
        total_linear_feet=_r_round(total_lin, 2),
        boards_needed=_r_ceil(total_lin / b_len),
    )
end

function railing_balusters(railing_length_ft::Real; baluster_width_in::Real=1.5, max_clear_spacing_in::Real=4.0)
    run_in = _require_pos(railing_length_ft, "railing_length_ft") * 12.0
    b_wid = _require_pos(baluster_width_in, "baluster_width_in")
    max_gap = _require_pos(max_clear_spacing_in, "max_clear_spacing_in")
    n = max(1, _r_ceil((run_in - max_gap) / (b_wid + max_gap)))
    actual_gap = (run_in - n * b_wid) / (n + 1.0)
    return (
        balusters_needed=n,
        actual_clear_spacing_in=_r_round(actual_gap, 3),
        on_center_spacing_in=_r_round(actual_gap + b_wid, 3),
    )
end

function fence_materials(
    run_length_ft::Real;
    post_spacing_ft::Real=8.0,
    rails_per_section::Integer=3,
    picket_width_in::Real=5.5,
    picket_gap_in::Real=0.25,
    concrete_bags_per_post::Integer=2,
    waste_percent::Real=10.0,
)
    run = _require_pos(run_length_ft, "run_length_ft")
    spacing = _require_pos(post_spacing_ft, "post_spacing_ft")
    rails = _require_pos_int(rails_per_section, "rails_per_section")
    p_wid = _require_pos(picket_width_in, "picket_width_in")
    p_gap = _require_nonneg(picket_gap_in, "picket_gap_in")
    bags_post = _require_nonneg_int(concrete_bags_per_post, "concrete_bags_per_post")
    waste = _require_nonneg(waste_percent, "waste_percent")
    sections = _r_ceil(run / spacing)
    posts = sections + 1
    base_pickets = _r_ceil((run * 12.0) / (p_wid + p_gap))
    total_pickets = _r_ceil(base_pickets * (1.0 + waste / 100.0))
    return (
        sections=sections,
        posts_needed=posts,
        rails_needed=sections * rails,
        pickets_needed=total_pickets,
        concrete_bags_needed=posts * bags_post,
    )
end

function board_feet(thickness_in::Real, width_in::Real, length_ft::Real; quantity::Integer=1)
    t = _require_pos(thickness_in, "thickness_in")
    w = _require_pos(width_in, "width_in")
    l = _require_pos(length_ft, "length_ft")
    qty = _require_pos_int(quantity, "quantity")
    per_piece = (t * w * l) / 12.0
    return (
        board_feet_per_piece=_r_round(per_piece, 3),
        total_board_feet=_r_round(per_piece * qty, 3),
        quantity=qty,
    )
end

function stair_geometry(total_rise_in::Real; target_riser_in::Real=7.25, tread_depth_in::Real=10.5)
    rise = _require_pos(total_rise_in, "total_rise_in")
    target = _require_pos(target_riser_in, "target_riser_in")
    tread = _require_pos(tread_depth_in, "tread_depth_in")
    risers = max(1, _r_round_int(rise / target))
    actual_riser = rise / risers
    treads = max(0, risers - 1)
    total_run = treads * tread
    stringer = hypot(rise, total_run)
    return (
        riser_count=risers,
        actual_riser_in=_r_round(actual_riser, 3),
        tread_count=treads,
        tread_depth_in=_r_round(tread, 2),
        total_run_in=_r_round(total_run, 2),
        stringer_length_in=_r_round(stringer, 2),
    )
end

function wheelchair_ramp_slope(rise_in::Real; slope_ratio_denominator::Real=12.0, max_single_run_ft::Real=30.0)
    rise = _require_pos(rise_in, "rise_in")
    denom = _require_pos(slope_ratio_denominator, "slope_ratio_denominator")
    max_run = _require_pos(max_single_run_ft, "max_single_run_ft")
    run_in = rise * denom
    run_ft = run_in / 12.0
    angle = atan(1.0, denom) * 180.0 / pi
    landings = max(0, _r_ceil(run_ft / max_run) - 1)
    return (
        slope_ratio="1:$(_fmt_num(_r_round(denom, 1)))",
        run_inches=_r_round(run_in, 2),
        run_feet=_r_round(run_ft, 2),
        angle_degrees=_r_round(angle, 2),
        intermediate_landings=landings,
    )
end

# --- Interior Finishes, Insulation & Flooring ---

function paint_coverage(
    wall_area_sqft::Real;
    coats::Integer=2,
    coverage_sqft_per_gallon::Real=350.0,
    openings_sqft::Real=0.0,
)
    wall = _require_pos(wall_area_sqft, "wall_area_sqft")
    openings = _require_nonneg(openings_sqft, "openings_sqft")
    if openings >= wall
        throw(ArgumentError("openings_sqft must be less than wall_area_sqft"))
    end
    c_cnt = _require_pos_int(coats, "coats")
    cov = _require_pos(coverage_sqft_per_gallon, "coverage_sqft_per_gallon")
    net = wall - openings
    total_area = net * c_cnt
    exact_gal = total_area / cov
    return (
        net_area_sqft=_r_round(net, 2),
        total_coat_area_sqft=_r_round(total_area, 2),
        exact_gallons=_r_round(exact_gal, 2),
        gallons_to_buy=_r_ceil(exact_gal),
        quarts_equivalent=_r_ceil(exact_gal * 4.0),
    )
end

function drywall_sheets(
    surface_area_sqft::Real;
    sheet_length_ft::Real=8.0,
    sheet_width_ft::Real=4.0,
    waste_percent::Real=10.0,
)
    area = _require_pos(surface_area_sqft, "surface_area_sqft")
    s_len = _require_pos(sheet_length_ft, "sheet_length_ft")
    s_wid = _require_pos(sheet_width_ft, "sheet_width_ft")
    waste = _require_nonneg(waste_percent, "waste_percent")
    sheet_sqft = s_len * s_wid
    total = area * (1.0 + waste / 100.0)
    sheets = _r_ceil(total / sheet_sqft)
    return (
        total_area_sqft=_r_round(total, 2),
        sheet_area_sqft=_r_round(sheet_sqft, 2),
        sheets_needed=sheets,
        joint_tape_feet=_r_ceil(sheets * (s_len + s_wid)),
        screws_estimated=sheets * 32,
    )
end

function tile_and_mortar(
    area_sqft::Real;
    tile_length_in::Real=12.0,
    tile_width_in::Real=12.0,
    waste_percent::Real=10.0,
    mortar_sqft_per_50lb_bag::Real=80.0,
    grout_sqft_per_10lb_bag::Real=100.0,
)
    area = _require_pos(area_sqft, "area_sqft")
    t_len = _require_pos(tile_length_in, "tile_length_in")
    t_wid = _require_pos(tile_width_in, "tile_width_in")
    waste = _require_nonneg(waste_percent, "waste_percent")
    m_cov = _require_pos(mortar_sqft_per_50lb_bag, "mortar_sqft_per_50lb_bag")
    g_cov = _require_pos(grout_sqft_per_10lb_bag, "grout_sqft_per_10lb_bag")
    tile_sqft = (t_len * t_wid) / 144.0
    total = area * (1.0 + waste / 100.0)
    return (
        total_area_sqft=_r_round(total, 2),
        tiles_needed=_r_ceil(total / tile_sqft),
        thinset_50lb_bags=_r_ceil(total / m_cov),
        grout_10lb_bags=_r_ceil(total / g_cov),
    )
end

function backsplash_tile(
    width_in::Real,
    height_in::Real;
    tile_length_in::Real=6.0,
    tile_width_in::Real=3.0,
    waste_percent::Real=15.0,
)
    w = _require_pos(width_in, "width_in")
    h = _require_pos(height_in, "height_in")
    tl = _require_pos(tile_length_in, "tile_length_in")
    tw = _require_pos(tile_width_in, "tile_width_in")
    waste = _require_nonneg(waste_percent, "waste_percent")
    net = (w * h) / 144.0
    total = net * (1.0 + waste / 100.0)
    tile_sqft = (tl * tw) / 144.0
    return (
        net_area_sqft=_r_round(net, 2),
        total_area_sqft=_r_round(total, 2),
        tiles_needed=_r_ceil(total / tile_sqft),
    )
end

function hardwood_flooring(length_ft::Real, width_ft::Real; sqft_per_box::Real=20.0, waste_percent::Real=10.0)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    box = _require_pos(sqft_per_box, "sqft_per_box")
    waste = _require_nonneg(waste_percent, "waste_percent")
    net = l * w
    total = net * (1.0 + waste / 100.0)
    return (
        net_area_sqft=_r_round(net, 2),
        total_area_sqft=_r_round(total, 2),
        boxes_needed=_r_ceil(total / box),
    )
end

function carpet_area(length_ft::Real, width_ft::Real; roll_width_ft::Real=12.0, waste_percent::Real=10.0)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    roll_w = _require_pos(roll_width_ft, "roll_width_ft")
    waste = _require_nonneg(waste_percent, "waste_percent")
    total = l * w * (1.0 + waste / 100.0)
    return (
        total_sqft=_r_round(total, 2),
        total_sqyd=_r_round(total / 9.0, 2),
        linear_feet_of_roll=_r_round(total / roll_w, 2),
    )
end

function attic_insulation(
    attic_area_sqft::Real;
    target_r_value::Real=49.0,
    existing_r_value::Real=0.0,
    r_per_inch::Real=3.5,
    bag_coverage_sqft_at_r_added::Real=40.0,
)
    area = _require_pos(attic_area_sqft, "attic_area_sqft")
    target = _require_pos(target_r_value, "target_r_value")
    existing = _require_nonneg(existing_r_value, "existing_r_value")
    rpi = _require_pos(r_per_inch, "r_per_inch")
    bag_cov = _require_pos(bag_coverage_sqft_at_r_added, "bag_coverage_sqft_at_r_added")
    added_r = max(0.0, target - existing)
    added_in = added_r / rpi
    bags = added_r == 0.0 ? 0 : _r_ceil(area / bag_cov)
    return (
        added_r_value=_r_round(added_r, 1),
        added_depth_in=_r_round(added_in, 2),
        bags_needed=bags,
    )
end

# --- HVAC, Ventilation, Plumbing & Electrical Sizing ---

function btu_hvac_sizing(conditioned_sqft::Real; ceiling_height_ft::Real=8.0, btu_per_sqft::Real=25.0)
    area = _require_pos(conditioned_sqft, "conditioned_sqft")
    height = _require_pos(ceiling_height_ft, "ceiling_height_ft")
    factor = _require_pos(btu_per_sqft, "btu_per_sqft")
    btu = area * factor * (height / 8.0)
    tons = btu / 12000.0
    return (
        estimated_btu_per_hr=_r_round_int(btu),
        estimated_tons=_r_round(tons, 2),
        nominal_half_ton_step=_r_round(_r_ceil(tons * 2.0) / 2.0, 1),
    )
end

function cfm_airflow(length_ft::Real, width_ft::Real; height_ft::Real=8.0, air_changes_per_hour::Real=6.0)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    h = _require_pos(height_ft, "height_ft")
    ach = _require_pos(air_changes_per_hour, "air_changes_per_hour")
    vol = l * w * h
    cfm = (vol * ach) / 60.0
    return (
        room_volume_cuft=_r_round(vol, 2),
        required_cfm=_r_round(cfm, 1),
    )
end

function bathroom_exhaust_fan(area_sqft::Real; ceiling_height_ft::Real=8.0)
    area = _require_pos(area_sqft, "area_sqft")
    height = _require_pos(ceiling_height_ft, "ceiling_height_ft")
    by_area = area
    by_ach = (area * height * 8.0) / 60.0
    rec = max(50.0, by_area, by_ach)
    return (
        cfm_by_area=_r_round(by_area, 1),
        cfm_by_8_ach=_r_round(by_ach, 1),
        recommended_min_cfm=_r_ceil(rec),
    )
end

function dehumidifier_sizing(area_sqft::Real; dampness::AbstractString="moderate")
    area = _require_pos(area_sqft, "area_sqft")
    key = lowercase(strip(String(dampness)))
    factors = Dict("mild" => 0.025, "moderate" => 0.035, "very_damp" => 0.050, "wet" => 0.065)
    if !haskey(factors, key)
        throw(ArgumentError("dampness must be one of mild, moderate, very_damp, wet"))
    end
    pints = max(20.0, area * factors[key])
    return (
        area_sqft=_r_round(area, 2),
        dampness=key,
        recommended_pints_per_day=_r_ceil(pints),
    )
end

function water_heater_sizing(
    occupants::Integer;
    simultaneous_showers::Integer=2,
    simultaneous_faucets::Integer=1,
    shower_gpm::Real=2.0,
    faucet_gpm::Real=1.0,
)
    occ = _require_pos_int(occupants, "occupants")
    showers = _require_nonneg_int(simultaneous_showers, "simultaneous_showers")
    faucets = _require_nonneg_int(simultaneous_faucets, "simultaneous_faucets")
    s_gpm = _require_pos(shower_gpm, "shower_gpm")
    f_gpm = _require_pos(faucet_gpm, "faucet_gpm")
    peak_gpm = showers * s_gpm + faucets * f_gpm
    fhr = max(40, 20 + occ * 12 + showers * 10)
    return (
        occupants=occ,
        peak_demand_gpm=_r_round(peak_gpm, 2),
        recommended_tank_fhr_gallons=fhr,
    )
end

function electrical_panel_load(
    conditioned_sqft::Real;
    small_appliance_circuits::Integer=2,
    laundry_circuits::Integer=1,
    fixed_appliances_va::Real=0.0,
    voltage::Real=240.0,
)
    area = _require_pos(conditioned_sqft, "conditioned_sqft")
    sa = _require_nonneg_int(small_appliance_circuits, "small_appliance_circuits")
    laundry = _require_nonneg_int(laundry_circuits, "laundry_circuits")
    fixed = _require_nonneg(fixed_appliances_va, "fixed_appliances_va")
    volts = _require_pos(voltage, "voltage")
    general_va = area * 3.0 + sa * 1500.0 + laundry * 1500.0
    demand_general = min(3000.0, general_va) + max(0.0, general_va - 3000.0) * 0.35
    total_demand = demand_general + fixed
    amps = total_demand / volts
    return (
        general_connected_va=_r_round_int(general_va),
        general_demand_va=_r_round_int(demand_general),
        total_demand_va=_r_round_int(total_demand),
        estimated_amps=_r_round(amps, 1),
    )
end

function solar_battery_sizing(
    daily_load_kwh::Real;
    backup_days::Real=1.0,
    depth_of_discharge::Real=0.85,
    round_trip_efficiency::Real=0.90,
)
    load = _require_pos(daily_load_kwh, "daily_load_kwh")
    days = _require_pos(backup_days, "backup_days")
    dod = _require_pos(depth_of_discharge, "depth_of_discharge")
    eff = _require_pos(round_trip_efficiency, "round_trip_efficiency")
    if dod > 1.0 || eff > 1.0
        throw(ArgumentError("depth_of_discharge and round_trip_efficiency must be <= 1.0"))
    end
    usable = load * days
    nominal = usable / (dod * eff)
    return (
        usable_kwh_required=_r_round(usable, 2),
        nominal_battery_kwh=_r_round(nominal, 2),
    )
end

# --- Landscaping, Grading & Pool ---

function mulch_volume(area_sqft::Real; depth_in::Real=3.0, bag_cuft::Real=2.0)
    area = _require_pos(area_sqft, "area_sqft")
    depth = _require_pos(depth_in, "depth_in")
    bag = _require_pos(bag_cuft, "bag_cuft")
    cuft = area * (depth / 12.0)
    return (
        cubic_feet=_r_round(cuft, 2),
        cubic_yards=_r_round(cuft / CUFT_PER_CUYD, 3),
        bags_needed=_r_ceil(cuft / bag),
    )
end

function gravel_volume(
    length_ft::Real,
    width_ft::Real;
    depth_in::Real=4.0,
    tons_per_cubic_yard::Real=1.4,
    waste_percent::Real=10.0,
)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    d = _require_pos(depth_in, "depth_in")
    tpy = _require_pos(tons_per_cubic_yard, "tons_per_cubic_yard")
    waste = _require_nonneg(waste_percent, "waste_percent")
    cuyd = (l * w * (d / 12.0) / CUFT_PER_CUYD) * (1.0 + waste / 100.0)
    return (
        area_sqft=_r_round(l * w, 2),
        cubic_yards=_r_round(cuyd, 3),
        estimated_tons=_r_round(cuyd * tpy, 2),
    )
end

function artificial_turf_area(
    length_ft::Real,
    width_ft::Real;
    roll_width_ft::Real=15.0,
    infill_lbs_per_sqft::Real=1.5,
    waste_percent::Real=10.0,
)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    rw = _require_pos(roll_width_ft, "roll_width_ft")
    infill = _require_nonneg(infill_lbs_per_sqft, "infill_lbs_per_sqft")
    waste = _require_nonneg(waste_percent, "waste_percent")
    net = l * w
    total = net * (1.0 + waste / 100.0)
    return (
        net_area_sqft=_r_round(net, 2),
        total_area_sqft=_r_round(total, 2),
        roll_linear_feet=_r_round(total / rw, 2),
        infill_pounds=_r_round(net * infill, 1),
    )
end

function grass_seed(area_sqft::Real; lbs_per_1000_sqft::Real=5.0)
    area = _require_pos(area_sqft, "area_sqft")
    rate = _require_pos(lbs_per_1000_sqft, "lbs_per_1000_sqft")
    return (
        area_sqft=_r_round(area, 2),
        seed_pounds=_r_round((area / 1000.0) * rate, 2),
    )
end

function pool_pump_sizing(pool_gallons::Real; turnover_hours::Real=8.0)
    gal = _require_pos(pool_gallons, "pool_gallons")
    hrs = _require_pos(turnover_hours, "turnover_hours")
    return (
        pool_gallons=_r_round(gal, 1),
        turnover_hours=_r_round(hrs, 2),
        required_gpm=_r_round(gal / (hrs * 60.0), 2),
    )
end

# --- Universal Geometry & Volume ---

function square_footage(length_ft::Real, width_ft::Real)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    sqft = l * w
    return (
        square_feet=_r_round(sqft, 2),
        square_yards=_r_round(sqft / 9.0, 3),
        square_meters=_r_round(sqft / SQFT_PER_SQM, 3),
        acres=_r_round(sqft / SQFT_PER_ACRE, 5),
    )
end

function cubic_yards(length_ft::Real, width_ft::Real, depth_ft::Real)
    l = _require_pos(length_ft, "length_ft")
    w = _require_pos(width_ft, "width_ft")
    d = _require_pos(depth_ft, "depth_ft")
    cuft = l * w * d
    return (
        cubic_feet=_r_round(cuft, 3),
        cubic_yards=_r_round(cuft / CUFT_PER_CUYD, 3),
        cubic_meters=_r_round(cuft / CUFT_PER_CUM, 3),
    )
end

function pipe_volume(inner_diameter_in::Real, length_ft::Real)
    d_ft = _require_pos(inner_diameter_in, "inner_diameter_in") / 12.0
    l = _require_pos(length_ft, "length_ft")
    cuft = pi * ((d_ft / 2.0)^2) * l
    gal = cuft * GAL_PER_CUFT
    return (
        cubic_feet=_r_round(cuft, 4),
        us_gallons=_r_round(gal, 3),
        liters=_r_round(gal * LITERS_PER_GAL, 3),
    )
end

function tank_volume_cylinder(diameter_ft::Real, height_ft::Real)
    d = _require_pos(diameter_ft, "diameter_ft")
    h = _require_pos(height_ft, "height_ft")
    cuft = pi * ((d / 2.0)^2) * h
    gal = cuft * GAL_PER_CUFT
    return (
        cubic_feet=_r_round(cuft, 2),
        us_gallons=_r_round(gal, 2),
        liters=_r_round(gal * LITERS_PER_GAL, 2),
    )
end

# --- OHQS v1.11.1 Offline Validators & RFC 0001 Branching ---

function _has_price_figure(val)::Bool
    if val isa AbstractString
        return occursin(r"\$\d", val)
    elseif val isa AbstractDict
        return any(_has_price_figure(v) for v in values(val))
    elseif val isa AbstractVector || val isa Tuple
        return any(_has_price_figure(v) for v in val)
    end
    return false
end

function _nonempty_str(val)::Bool
    return val isa AbstractString && !isempty(strip(val))
end

function _is_bilingual(val)::Bool
    return val isa AbstractDict && _nonempty_str(get(val, "en", "")) && _nonempty_str(get(val, "es", ""))
end

function _extract_host(url::AbstractString)::String
    m = match(r"^https://([^/:?#]+)", lowercase(strip(url)))
    return m === nothing ? "" : String(m.captures[1])
end

function _is_official_url(url::AbstractString)::Bool
    host = _extract_host(url)
    isempty(host) && return false
    return endswith(host, ".gov") || endswith(host, ".fl.us") || (host in OFFICIAL_MUNICIPAL_HOSTS)
end

function ohqs_visible_questions(form::AbstractDict, answers::AbstractDict=Dict{String,Any}())
    questions = get(form, "questions", Any[])
    visible = Any[]
    for q in questions
        cond = get(q, "when", nothing)
        if cond === nothing
            push!(visible, q)
            continue
        end
        ref_id = String(get(cond, "question_id", get(cond, "question", "")))
        if !haskey(answers, ref_id)
            continue
        end
        ans_val = answers[ref_id]
        op = String(get(cond, "op", "any_of"))
        vals = get(cond, "values", get(cond, "any_of", Any[]))
        matched = if op == "equals" || op == "any_of"
            any(string(ans_val) == string(v) for v in vals)
        elseif op == "not_equals"
            all(string(ans_val) != string(v) for v in vals)
        else
            false
        end
        if matched
            push!(visible, q)
        end
    end
    return visible
end

function ohqs_validate_form(form::AbstractDict)
    issues = String[]
    if get(form, "license", "") != "CC-BY-4.0"
        push!(issues, "license must be CC-BY-4.0")
    end
    if !_nonempty_str(get(form, "form_id", get(form, "pack_id", "")))
        push!(issues, "form_id or pack_id must be a non-empty string")
    end
    questions = get(form, "questions", Any[])
    if !(questions isa AbstractVector) || isempty(questions)
        push!(issues, "questions must be a non-empty vector")
    else
        seen_ids = Set{String}()
        for (idx, q) in enumerate(questions)
            qid = String(get(q, "id", ""))
            if isempty(qid)
                push!(issues, "question[$idx] missing id")
            elseif qid in seen_ids
                push!(issues, "duplicate question id: $qid")
            end
            atype = String(get(q, "answer_type", get(get(q, "answer", Dict()), "type", "")))
            if !(atype in VALID_ANSWER_TYPES)
                push!(issues, "question $qid has invalid answer type: $atype")
            end
            prompt = get(q, "prompt", get(q, "label", nothing))
            if !_is_bilingual(prompt)
                push!(issues, "question $qid must include bilingual en/es prompt or label")
            end
            cond = get(q, "when", nothing)
            if cond !== nothing
                ref_id = String(get(cond, "question_id", get(cond, "question", "")))
                if !(ref_id in seen_ids)
                    push!(issues, "question $qid condition references non-prior question: $ref_id")
                end
            end
            push!(seen_ids, qid)
        end
    end
    if _has_price_figure(form)
        push!(issues, "OHQS forms must not contain dollar price figures")
    end
    return (valid=isempty(issues), issues=issues)
end

function ohqs_validate_five_module_pack(pack::AbstractDict)
    issues = String[]
    if get(pack, "license", "") != "CC-BY-4.0"
        push!(issues, "license must be CC-BY-4.0")
    end
    if !_nonempty_str(get(pack, "trade_slug", get(pack, "pack_id", "")))
        push!(issues, "trade_slug or pack_id must be a non-empty string")
    end
    for field in ("scope_items", "site_measurements", "exclusions")
        v = get(pack, field, Any[])
        if !(v isa AbstractVector) || isempty(v)
            push!(issues, "$field must be a non-empty vector")
        end
    end
    if _has_price_figure(pack)
        push!(issues, "OHQS 5-module packs must not contain dollar price figures")
    end
    return (valid=isempty(issues), issues=issues)
end

function ohqs_validate_city_overlay(overlay::AbstractDict)
    issues = String[]
    if get(overlay, "license", "") != "CC-BY-4.0"
        push!(issues, "license must be CC-BY-4.0")
    end
    status = String(get(overlay, "status", "published"))
    if status != "published" && status != "verified_live"
        push!(issues, "overlay status must be published or verified_live, got: $status")
    end
    disc = lowercase(String(get(overlay, "disclaimer", get(overlay, "public_disclaimer", ""))))
    if !occursin("not legal advice", disc)
        push!(issues, "overlay disclaimer must state 'not legal advice'")
    end
    urls = get(overlay, "source_urls", String[])
    if !(urls isa AbstractVector) || isempty(urls)
        push!(issues, "source_urls must be a non-empty vector")
    else
        for u in urls
            if !_is_official_url(String(u))
                push!(issues, "source URL must be an official HTTPS .gov or allowlisted municipal portal: $u")
            end
        end
    end
    if _has_price_figure(overlay)
        push!(issues, "OHQS municipal overlays must not contain dollar price figures")
    end
    return (valid=isempty(issues), issues=issues)
end

end # module HomeCalculators
