namespace widgets_tooltip;

import std;
import .internal.widgets_tooltip_core;

struct TipSpec {
    viewport_w: i64 = 200,
    viewport_h: i64 = 120,
    anchor_x:   i64 = 40,
    anchor_y:   i64 = 50,
    anchor_w:   i64 = 30,
    anchor_h:   i64 = 20,
    tip_w:      i64 = 60,
    tip_h:      i64 = 24,
    gap:        i64 = 4,
}

struct TipPlacement {
    ok:           bool = false,
    rc:           i64  = 0,
    x:            i64  = 0,
    y:            i64  = 0,
    placed_above: bool = false,
}

inline fn tooltip_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tooltip_geometry"; }
    if rc == 2 { return "tooltip_exceeds_viewport"; }
    return "unknown_error";
}

inline fn position_tip(spec: TipSpec&) -> TipPlacement {
    if spec.viewport_w <= 0 || spec.viewport_h <= 0 || spec.tip_w <= 0 || spec.tip_h <= 0 || spec.gap < 0 {
        return TipPlacement { ok: false, rc: 1, .. };
    }
    if spec.tip_w > spec.viewport_w || spec.tip_h > spec.viewport_h {
        return TipPlacement { ok: false, rc: 2, .. };
    }
    let center_x = spec.anchor_x + (spec.anchor_w - spec.tip_w) / 2;
    let x = widgets_tooltip_core::clamp_i64(center_x, 0, spec.viewport_w - spec.tip_w);
    let above_y = spec.anchor_y - spec.gap - spec.tip_h;
    if above_y >= 0 {
        return TipPlacement { ok: true, rc: 0, x: x, y: widgets_tooltip_core::clamp_i64(above_y, 0, spec.viewport_h - spec.tip_h), placed_above: true };
    }
    let below_y = widgets_tooltip_core::clamp_i64(spec.anchor_y + spec.anchor_h + spec.gap, 0, spec.viewport_h - spec.tip_h);
    return TipPlacement { ok: true, rc: 0, x: x, y: below_y, placed_above: false };
}
