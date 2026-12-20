import std;
import widgets_tooltip from "..";

fn main() {
    var t = widgets_tooltip::TipSpec { viewport_w: 200, viewport_h: 120, anchor_x: 50, anchor_y: 60, anchor_w: 40, anchor_h: 20, tip_w: 60, tip_h: 20, gap: 4 };
    let r = widgets_tooltip::position_tip(t);
    assert(r.ok && r.placed_above && r.x == 40 && r.y == 36);

    var bad = widgets_tooltip::TipSpec { viewport_w: 40, viewport_h: 40, anchor_x: 0, anchor_y: 0, anchor_w: 10, anchor_h: 10, tip_w: 80, tip_h: 20, gap: 4 };
    let e = widgets_tooltip::position_tip(bad);
    assert(!e.ok && e.rc == 2);
    assert(widgets_tooltip::tooltip_diagnostic(e.rc) == "tooltip_exceeds_viewport");

    var top = widgets_tooltip::TipSpec { viewport_w: 200, viewport_h: 120, anchor_x: 50, anchor_y: 10, anchor_w: 40, anchor_h: 20, tip_w: 60, tip_h: 20, gap: 4 };
    let r2 = widgets_tooltip::position_tip(top);
    assert(r2.ok && !r2.placed_above && r2.y == 34);
    print("E2E OK");
}
