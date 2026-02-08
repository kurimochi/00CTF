pragma circom 2.2.3;

include "./node_modules/circomlib/circuits/comparators.circom";
include "./node_modules/circomlib/circuits/poseidon.circom";

template VerifyFlag(maxLen) {
    signal input flag_bytes[maxLen];
    signal input actual_len;
    signal input _solver[32];
    signal output hash_out;

    component lt = LessThan(8);
    lt.in[0] <== actual_len;
    lt.in[1] <== maxLen + 1;
    lt.out === 1;

    component isPastLen[maxLen];
    for (var i = 0; i < maxLen; i++) {
        isPastLen[i] = LessThan(8);
        isPastLen[i].in[0] <== i;
        isPastLen[i].in[1] <== actual_len;
        (1 - isPastLen[i].out) * flag_bytes[i] === 0;
    }

    var nFields = 5;
    signal packed[nFields];

    for (var f = 0; f < 4; f++) {
        var sum = 0;
        for (var b = 0; b < 31; b++) {
            sum += flag_bytes[f * 31 + b] * (256 ** b);
        }
        packed[f] <== sum;
    }

    var lastSum = 0;
    for (var b = 0; b < 4; b++) {
        lastSum += flag_bytes[124 + b] * (256 ** b);
    }
    packed[4] <== lastSum;

    component hasher = Poseidon(6);
    hasher.inputs[0] <== actual_len;
    for (var f = 0; f < nFields; f++) {
        hasher.inputs[f + 1] <== packed[f];
    }
    hash_out <== hasher.out;
}

component main {public [_solver]} = VerifyFlag(128);
