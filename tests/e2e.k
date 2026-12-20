import std;
import office_cells from "..";

fn main() {
    var sh = office_cells::SparseSheet { count: 0, max_cells: 2, .. };
    let r1 = office_cells::set_cell(sh, 0, 0, 42);
    let r2 = office_cells::set_cell(sh, 5, 3, 99);
    assert(r1.ok && r2.ok && sh.count == 2);

    let full = office_cells::set_cell(sh, 9, 9, 1);
    assert(!full.ok && full.rc == 2 && sh.count == 2);
    assert(office_cells::cells_diagnostic(full.rc) == "sparse_sheet_capacity_reached");

    let clr = office_cells::set_cell(sh, 0, 0, 0);
    assert(clr.ok && sh.count == 1);
    print("E2E OK");
}
