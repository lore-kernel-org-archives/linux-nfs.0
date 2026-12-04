Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394682;
	b=bI4RO6ZidLM0ZmDZsK3dBoAf6C1hSRgrTxRus8zbt/HCS+wRwZ4D5/qSCT9FkoyLotGB
	 8sPfXI5/zDFZegRRtNshVbkxU+c0JUfJd/6OYvwpi9cxs1EwlzkHYUwF7jGu6sE/zjpC5
	 YAcCg6aZ1+Fnf+vQO/8QvlLtu7gbJv/sJdOg3Q6g4mLF0IJbUGWCbBxObQYCGKKPjUnxv
	 Zw8aT/vSCVQAtDowFVgy8yxM0gwYOwaYtT7SZgQ8HSEku5J3N05vCF98pyIcWtvLzPNMg
	 OJmEeVyYsEWo2S5innGbyGua0/eCzhpeSjg1oBZQt2GRFNPr//WTGb1MyBixdUVwAkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394682;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=c7RXyPWDTJf0awbIsF1UsTH/zar997Izn+yG5hpP0IU=;
	b=xo6/19aCnAOUW6yhH7YlWrVZbz43kxlyV9Lsif2djHnB4PzpfzI4fuFFqAPcjPtSgw+l
	 JvsoqkeTZgCu4gCulNwppLuRsBDYWi0Nfx+eRgXwn9M+LOWDX+I36hmYftqU75EfDjdX3
	 oZVL+9UCit69ryB95ySF69TtikLl2yJNGrK9Z5yN0Q/Eabi0vJUQ5v7/A2bPj+y92aGm9
	 ygNHpLYBDW3RCqRiilbNnj20eQeKcZ5w8o5v17PDwv8w+P1jPtZ3qOfaRqzl6VArWKNCB
	 hl4T3jlZhb6BOLna6cPR0L5ZxOS9bGshZ2O4v98Sg/dVegY5DUdat0pKwJok23+Sxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auG2GSIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A573606A332
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auG2GSIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44F41F0093A;
	Fri,  4 Dec 2026 14:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394682;
	bh=c7RXyPWDTJf0awbIsF1UsTH/zar997Izn+yG5hpP0IU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=auG2GSIbmYx376H/DotdjMV0mW1J6vUZVYjjZ19hQNMdIBMRMW9hh8yZRQXMJAqBL
	 Kzq4Fewe/tNLoVyZCDzJqtEUeP9A9ozlsUFZZBWnnyxR9fmLNXo5W+Zd9Wqbx7kWEI
	 W4LEdGHsoQVYWKz73vh4XyvJZTWrVIGUbTQr6whe7k8XfZgTjx5Quw+tge9skuornQ
	 3Ym7NDKt9zfR/6jzBWVfZTzBUwfRm6NHuugpvGHQI4gj5eyRLiULoxjHMY3zu5IDQw
	 D8zdcF7KxhESKeExYhoomCvTSEDxgKVxxjdrdcXY7GXBW8od2HNXEWp9iRG+vv1kEE
	 MDoV5ge3UaJKg==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 04 Dec 2026 09:31:08 -0500
Subject: [PATCH 4/4] SUNRPC: Stop krb5i reply decoding at the end of
 databody_integ
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-gss-stale-reply-v1-4-902eae7812ca@kernel.org>
References: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
In-Reply-To: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1841; i=cel@kernel.org;
 h=from:subject:message-id; bh=2q+ksKm3OwltbFp7DUk67I69wQHRENHwpEPE6naxG6k=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrEs61czX9KFP/wlubJxlXpyK5qMJq3rNR+SFYJ
 mGjvwjeNGGJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxLOtQAKCRAzarMzb2Z/
 l9srD/4imDhduuE08McaeraK03398T/hg4U45cTzjuWYsqNEgFQNZcBFfBdt2VmkBTayKmQaqXM
 zMEFUNwEQ782vAh8r9RKwUJ+nWilLSL64eshMLHz5Vx5Sym47Btlk4yNzQ79fBbP1JUHWSX819B
 5p2f2gEGB9pNj8dCHhlZ3DUB+kJmsA2DCfRwsdSWUzUfwyjelzg2ocz3hPz4Mzb2tPKfKczRm1c
 OIwsBL72Yj72ppdIrvZFOpoMHuC2F6nFdvvSCLitrN5v+e9cNt4WBA9jKNUX1t05j0mtBwN7id/
 fuWAsh0JogSt3HElLrGsLvNSj7no/E3/kKqAf4MdTq6sKpdaJ7MD1xqmoOA9IvpkevXBPMrl+FP
 YGSOR76OZFJYW7dLcfooKpeT4ns0EORax1Kv3t1Nqqt3TkiFju8DczMi/4R1xMjRMWvAxkblI4U
 1Id8NTSnalcE11Ze4MdjTz8IOhJfAPZxzY10icFaKRDZRolxcN1OHJv/cOoz95Mzc0blWLPdR/A
 oJc12d40ZuSaYyc9uXnaPkeNvBcYEC+2fJNLfvq5ZN1MoRo1yR3XDioUhhxkAt4Sb4Gbb9PFdVT
 El2+rFL16xVhZcedZc0brCp1S4/9NBUbgZ0wUZLDcmv3enSYq6eGjqXAu5E/f5Pq5pMg7Rzx/AE
 5OjTRfkv5FcN5LA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

gss_unwrap_resp_integ() verifies the reply checksum over
databody_integ but leaves the rest of the reply in the xdr_stream.
The upper layer decoder can therefore read bytes that the checksum
does not cover.

gss_unwrap_resp_integ() also accepts a databody_integ that holds only
the sequence number. The MIC in the reply verifier covers the same
four bytes, so anyone able to modify replies can copy that MIC in as
the checksum. The NFS client then decodes its results from the
checksum field and from any bytes appended to the reply.

Truncate the xdr_stream at the end of databody_integ once the checksum
verifies. Reject a databody_integ too short to hold the sequence
number.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/auth_gss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 9b3f60464e7b..a4304087504f 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -2004,7 +2004,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	/* opaque databody_integ<>; */
 	if (xdr_stream_decode_u32(xdr, &len))
 		goto unwrap_failed;
-	if (len & 3)
+	if (len < XDR_UNIT || len & 3)
 		goto unwrap_failed;
 	offset = rcv_buf->len - xdr_stream_remaining(xdr);
 	if (xdr_stream_decode_u32(xdr, &seqno))
@@ -2044,6 +2044,10 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	if (maj_stat != GSS_S_COMPLETE)
 		goto bad_mic;
 
+	/* Nothing past databody_integ is covered by the checksum */
+	xdr_truncate_decode(xdr, xdr_stream_remaining(xdr) -
+				 (gss_data.len - XDR_UNIT));
+
 	gss_update_rslack(task, cred, 2, 2 + 1 + XDR_QUADLEN(mic.len));
 	ret = 0;
 

-- 
2.56.0

