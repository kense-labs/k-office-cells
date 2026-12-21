namespace office_cells_core;

inline fn cell_key(row: i64, col: i64) -> i64 { return row * 10000 + col + 1; }

inline fn find_key(keys: i64[8]&, count: i64, k: i64) -> i64 {
    let lim = if count < keys.len { count } else { keys.len };
    for i in 0..lim {
        if keys[i] == k { return i; }
    }
    return -1;
}
