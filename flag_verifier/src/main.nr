use keccak256::keccak256;

fn main(flag_bytes: [u8; 128], actual_len: u32, flag_hash: pub [u8; 32]) {
    for i in 0..128 {
        assert((i < actual_len) | (flag_bytes[i] == 0u8));
    }
    assert(keccak256(flag_bytes, actual_len) == flag_hash);
}
