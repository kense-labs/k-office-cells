import std;
import office_cells from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pre in 0..3 {
        for r_i in 0..3 {
            for v_i in 0..3 {
                var sh = office_cells::SparseSheet { count: 0, max_cells: 2, .. };
                if pre >= 1 { let _ = office_cells::set_cell(sh, 1, 1, 10); }
                if pre >= 2 { let _ = office_cells::set_cell(sh, 2, 2, 20); }
                let before = sh.count;
                let row = if r_i == 0 { -1 } else if r_i == 1 { 1 } else { 3 };
                let col = if r_i == 0 { 0 } else if r_i == 1 { 1 } else { 3 };
                let val = if v_i == 0 { 0 } else if v_i == 1 { 55 } else { 77 };
                let exists = row == 1 && before >= 1;
                let exp = row >= 0 && (val == 0 || exists || before < 2);
                let res = office_cells::set_cell(sh, row, col, val);
                let ec = if !exp { before } else if val == 0 { if exists { before - 1 } else { before } } else if exists { before } else { before + 1 };
                let post = if exp {
                    res.rc == 0 && sh.count == ec
                } else {
                    res.rc > 0 && sh.count == before
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
