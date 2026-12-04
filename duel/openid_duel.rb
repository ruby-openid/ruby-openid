# frozen_string_literal: true

require "openid"
require "openid/kvform"
require "openid/message"
require "openid/cryptutil"

setup do
  @pairs = Array.new(25) { |i| ["field_#{i}", "value_#{i}_with_payload_data"] }
  @kv_text = OpenID::Util.seq_to_kv(@pairs)
  @args = {
    "ns" => OpenID::OPENID2_NS,
    "mode" => "id_res",
    "op_endpoint" => "https://op.example.com/openid",
    "claimed_id" => "https://user.example.com/id",
    "identity" => "https://user.example.com/id",
    "return_to" => "https://rp.example.com/callback?state=abc123",
    "response_nonce" => "2026-12-03T12:00:00ZuniqueNonceValue",
    "assoc_handle" => "assoc-handle-9876543210",
    "signed" => "op_endpoint,claimed_id,identity,return_to,response_nonce,assoc_handle",
    "sig" => "dGVzdC1zaWduYXR1cmU="
  }.freeze
  @secret = "super-secret-shared-association-key-32b"
end

duel "kvform: seq_to_kv and kv_to_seq roundtrip (25 pairs)" do
  kv = OpenID::Util.seq_to_kv(@pairs)
  OpenID::Util.kv_to_seq(kv)
end

duel "message: build OpenID 2.0 message and encode URL + KVForm" do
  msg = OpenID::Message.from_openid_args(@args)
  msg.to_url_encoded
  msg.to_kvform
end

duel "cryptutil: HMAC-SHA256 signing (25-pair KVForm payload)" do
  OpenID::CryptUtil.hmac_sha256(@secret, @kv_text)
end
