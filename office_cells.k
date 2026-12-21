namespace office_cells;

import std;
import .internal.office_cells_core;

struct SparseSheet {
    count:     i64    = 0,
    max_cells: i64    = 4,
    keys:      i64[8] = [0; 8],
    vals:      i64[8] = [0; 8],
}

struct CellResult {
    ok:        bool = false,
    rc:        i64  = 0,
    non_empty: i64  = 0,
}

inline fn cells_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "cell_coord_out_of_range"; }
    if rc == 2 { return "sparse_sheet_capacity_reached"; }
    return "unknown_error";
}

// val == 0 deletes/clears the cell to keep sparse storage compact
inline fn set_cell(sh: SparseSheet&, row: i64, col: i64, val: i64) -> CellResult {
    if row < 0 || row >= 1000 || col < 0 || col >= 1000 {
        return CellResult { ok: false, rc: 1, non_empty: sh.count };
    }
    let k = office_cells_core::cell_key(row, col);
    let pos = office_cells_core::find_key(sh.keys, sh.count, k);
    if val == 0 {
        if pos >= 0 {
            let last = (sh.count - 1) & 7;
            let pi = pos & 7;
            sh.keys[pi] = sh.keys[last];
            sh.vals[pi] = sh.vals[last];
            sh.count -= 1;
        }
        return CellResult { ok: true, rc: 0, non_empty: sh.count };
    }
    if pos >= 0 {
        sh.vals[pos & 7] = val;
        return CellResult { ok: true, rc: 0, non_empty: sh.count };
    }
    if sh.count >= sh.max_cells {
        return CellResult { ok: false, rc: 2, non_empty: sh.count };
    }
    let ci = sh.count & 7;
    sh.keys[ci] = k;
    sh.vals[ci] = val;
    sh.count += 1;
    return CellResult { ok: true, rc: 0, non_empty: sh.count };
}
