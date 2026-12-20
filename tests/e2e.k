import std;
import digest_hmac from "..";
fn main() {
    let key: u8[20] = [11; 20]; let alg = "HMAC-SHA256";
    let expected = "\xb0\x34\x4c\x61\xd8\xdb\x38\x53\x5c\xa8\xaf\xce\xaf\x0b\xf1\x2b\x88\x1d\xc2\x00\xc9\x83\x3d\xa7\x26\xe9\x37\x6c\x2e\x32\xcf\xf7";
    var tag: u8[32] = [0; 32]; assert(digest_hmac::authenticate(alg, key, "Hi There", tag) == 0 && tag[..] == expected);
    assert(digest_hmac::verify_tag(alg, key, "Hi There", expected) == 0);
    for i in 32 { var bad = tag; bad[i] ^= 1; assert(digest_hmac::verify_tag(alg, key, "Hi There", bad) == 3); }
    assert(digest_hmac::verify_tag(alg, key, "Hi There", expected[0..31]) == 3);
    var st = digest_hmac::State { .. }; assert(digest_hmac::init(st, alg, key) == 0 && digest_hmac::update(st, "Hi ") == 0);
    assert(digest_hmac::hmac_diagnostic(digest_hmac::init(st, "unknown", "")) == "unsupported algorithm");
    assert(digest_hmac::update(st, "There") == 0 && digest_hmac::finish(st, tag) == 0 && tag[..] == expected);
    assert(digest_hmac::finish(st, tag) == 2 && digest_hmac::update(st, "") == 2 && tag[..] == expected);
    var long_key: u8[65] = [65; 65]; var m120 = str(""); for i in 120 { m120.push(97); }
    var tag2:     u8[32] = [0; 32]; assert(digest_hmac::authenticate(alg, long_key[..], m120, tag2) == 0);
    var st2 = digest_hmac::State { .. }; assert(digest_hmac::init(st2, alg, long_key[..]) == 0 && digest_hmac::update(st2, m120[..30]) == 0 && digest_hmac::update(st2, m120[30..]) == 0);
    var tag3: u8[32] = [0; 32]; assert(digest_hmac::finish(st2, tag3) == 0 && tag2[..] == tag3[..]);
    print("E2E OK");
}
