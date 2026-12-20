import std;
import widgets_tooltip from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vw_i in 0..3 {
        for ay_i in 0..4 {
            for ax_i in 0..2 {
                for th_i in 0..2 {
                    let vw = if vw_i == 0 { 0 } else if vw_i == 1 { 40 } else { 200 };
                    let ay = ay_i * 20;
                    let ax = if ax_i == 0 { 0 } else { 180 };
                    let th = if th_i == 0 { 20 } else { 40 };
                    var s = widgets_tooltip::TipSpec { viewport_w: vw, viewport_h: 100, anchor_x: ax, anchor_y: ay, anchor_w: 20, anchor_h: 16, tip_w: 60, tip_h: th, gap: 4 };
                    let exp = vw > 0 && 60 <= vw && th <= 100;
                    let r = widgets_tooltip::position_tip(s);
                    let exp_above = (ay - 4 - th) >= 0;
                    let post = if exp {
                        r.rc == 0 && r.placed_above == exp_above && r.x >= 0 && r.x + 60 <= vw && r.y >= 0 && r.y + th <= 100
                    } else {
                        r.rc > 0 && !r.placed_above
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
