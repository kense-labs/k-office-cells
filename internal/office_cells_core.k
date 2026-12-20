namespace office_cells_core;

fn cell_key(row: i64, col: i64) -> i64 { return row * 10000 + col + 1; }

fn find_key(keys: i64[8]&, count: i64, k: i64) -> i64 {
    for i in 0..count {
        if keys[i] == k { return i; }
    }
    return -1;
}
