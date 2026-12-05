Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495973;
	b=mPrQT4wA6JKvFmCnyucSIlnvGPrBIY+aGUkA9qbEnad9ARyFd8JDbZK3ft/fG2a3crJq
	 +m1HJPrPeegllJqXYZWHghzyfgIBe41p563vqj60gqSzCNYXaQioCV1TPnJ5ZfBfxjUx5
	 cxcjvOduNraBmpv/lhMIc+TVBgzlvX0xrpVs68r9ZW8mR7FNfLV2K9+ZCOQFKB20pqVQF
	 30tQg//RfFTw/AbGtVoGum5EoTs9xRjAM9a3phvF6ZhFRt9VJBSjSKoT0Ajfny6I7S5A6
	 lF1Jet4e8fVDTsbA5nLN55rJvIdZ/9rJV6f62cE9XX9fhmpjO1OPrNdqnSpdSDD1LoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495973;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8aur5rs6Y9dkUZVqvswSyUT9fdYWtwoU4aN9AdKfDPQ=;
	b=flkPkePzaAv5er+hgpgQBY7D4vOE7aIFx8sDhA0wtK7PJmK/iMRc5p32v1LrAzex467F
	 35EvtIQKYL7rRZAf6h02mCTlDnh6AJxuvOTi58/90NDSjsfc8F9Vt9on95CayOJmBzo/F
	 9Fda+1BG0earkzFb0Mwixh2fVI4UrZcG5fWdybXg3MZMHpb0RO+bnE4iwVwDExbzzkER5
	 9Ldq9wrvK7EMoJrdE2D4xmpzaD8bjeLKRfRsFK26MzMei6ABCY7yZHxmIc2Q3DK8rLkHJ
	 wwomxklEW62Bnoibo+A+WVp/B0UggzqJ2eAQckaBaJpDquI8OwY41YQXbvJRytIb3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8SEdVbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666F8606A333
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 18:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8SEdVbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE321F00A10;
	Sat,  5 Dec 2026 18:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495973;
	bh=8aur5rs6Y9dkUZVqvswSyUT9fdYWtwoU4aN9AdKfDPQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X8SEdVbLI/Zpyrk2L2APKTUz4yUACr/mQ7lvn05ZMb1GqhlH6YLJtQ2b5FNONo2EA
	 S+nhJvdBgS6RbgzR4LlAUIt8kXSeC19x82AEe3HYtGwVx3udMHGDvBeA6FXEllnHRD
	 kBJ5U/6eKbmwVT9YVaUkOKxZIq0CBw1K8ZC/8pUXBF+kdmDfHudXlMue+oYQ7TiSQ7
	 qR0U1rmrcnQNnEDRnkTkbgpsxPm+qrewsAFTwFpeRMVvajJx4QAyvyeZYnh2J9EB7S
	 Fj5g6b48XNMKJXVrneywvqqYmZT9kG46DpxkKP9ma8Q3nmReNQI8QxdRR4QSXM9VNa
	 GN2bUSJ4dVTHg==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 05 Dec 2026 13:39:22 -0500
Subject: [PATCH v2 3/5] SUNRPC: Check a GSS reply body against the
 verifier's sequence number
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
Message-Id: <20261205-gss-stale-reply-v2-3-c9e745261524@kernel.org>
References: <20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org>
In-Reply-To: <20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3997; i=cel@kernel.org;
 h=from:subject:message-id; bh=162+FZ9G0g/BsKkzNfwwZX3xfocXZfhsXtsTjZoj0NY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrFFpgXBJQfUvClp3I178kN6mVRAXbjDs/WCN+G
 DB7iDQYOe2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxRaYAAKCRAzarMzb2Z/
 l4baD/9TB8L460IvFTnAIbmFbAtAqC5QPe6u7t4gnXqvBCEtg8efw7pr36nnmTkr1PYeRD8nP7E
 GcofgBjmgNS1Qo+DxnZhZOAmQT76Dusvwe9PVYJl9qBLYJ3HWpa8wDBAqgAelFnFvaaZHv638cw
 aF5dDSUVohK8eEw/UDwpaU0vy2/Xge6dvNYloR1crQI1/yczF0r20IuIn5zSB4ZY5ryMl5RIZXa
 OR4rEfijl8ryFOWB2EJ9QA6ZExDRboBCOgFxY0r+a2UYXMBq883ZZPxvaAZPNQ9NVmpCqCKj6yw
 MSDoiCGl6Dac18kcY17C90ivYTGo1LnfcGn5f4FUH6puWGe091j9+x9Dm3Sju/TewfVYi4QkuQx
 8Nfa+yAiYdLmHSJZSoQ/awTU6ZHXpWkasM2IVdRZWeB1duRZbNz1Y/uPz7hrH+a1j7DsXCYH58q
 ctvocpoZdbmKAkVHfYA7MB0qZBO+7ZmIz2J4fPfv8mC7z7z08Um0hqT71H8yNg2NEmDKLFE5XAF
 7mizoP+Hc0xRYEsNV1FPzsABteQSe+KJ9vfkWgjJBog9pvPUnzrRg/q00B3rwE7Bqti3UlAhhXL
 NYavqL5g1CcP5ATDcgftb2nV2y41ukd2jPYO5z7Y1jwO8aC049wxvowvXJm4yIv0sDHQUbZyIp/
 rlgVtgVFnBthFlw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

With krb5i or krb5p, an NFS client whose server closes the connection
can return EIO for requests the server has already executed. In a
60-second krb5p test where NFSD dropped connections, 130 chmod(2)
calls failed.

After a disconnect, call_encode() gives a waiting request a new GSS
sequence number, but the reply to the earlier encoding can still
arrive. gss_validate() tries all of rq_seqnos[], as RFC 2203 Section
5.3.3.1 suggests, and accepts that reply's verifier. The unwrap
functions then compare the reply body with only the newest entry.

Require the reply body to carry the sequence number that matched the
verifier.

Fixes: 08d6ee6d8a10 ("sunrpc: implement rfc2203 rpcsec_gss seqnum cache")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/xprt.h    |  1 +
 net/sunrpc/auth_gss/auth_gss.c | 14 +++++++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/include/linux/sunrpc/xprt.h b/include/linux/sunrpc/xprt.h
index 780eaa157a9f..dabb68be9130 100644
--- a/include/linux/sunrpc/xprt.h
+++ b/include/linux/sunrpc/xprt.h
@@ -70,6 +70,7 @@ struct rpc_rqst {
 	int			rq_cong;	/* has incremented xprt->cong */
 	u32			rq_seqnos[RPC_GSS_SEQNO_ARRAY_SIZE];	/* past gss req seq nos. */
 	unsigned int		rq_seqno_count;	/* number of entries in rq_seqnos */
+	u32			rq_verf_seqno;	/* seq no. the reply verifier matched */
 	int			rq_enc_pages_num;
 	struct page		**rq_enc_pages;	/* scratch pages for use by
 						   gss privacy code */
diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 6919b2865cfc..57759fd96956 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -1726,6 +1726,9 @@ gss_validate(struct rpc_task *task, struct xdr_stream *xdr)
 	if (maj_stat)
 		goto bad_mic;
 
+	/* The reply body carries the same sequence number as its verifier */
+	task->tk_rqstp->rq_verf_seqno = task->tk_rqstp->rq_seqnos[i - 1];
+
 	/* We leave it to unwrap to calculate au_rslack. For now we just
 	 * calculate the length of the verifier: */
 	if (test_bit(RPCAUTH_AUTH_UPDATE_SLACK, &cred->cr_auth->au_flags))
@@ -2008,7 +2011,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	offset = rcv_buf->len - xdr_stream_remaining(xdr);
 	if (xdr_stream_decode_u32(xdr, &seqno))
 		goto unwrap_failed;
-	if (seqno != *rqstp->rq_seqnos)
+	if (seqno != rqstp->rq_verf_seqno)
 		goto bad_seqno;
 	if (xdr_buf_subsegment(rcv_buf, &gss_data, offset, len))
 		goto unwrap_failed;
@@ -2052,7 +2055,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	trace_rpcgss_unwrap_failed(task);
 	goto out;
 bad_seqno:
-	trace_rpcgss_bad_seqno(task, *rqstp->rq_seqnos, seqno);
+	trace_rpcgss_bad_seqno(task, rqstp->rq_verf_seqno, seqno);
 	goto out;
 bad_mic:
 	trace_rpcgss_verify_mic(task, maj_stat);
@@ -2066,7 +2069,7 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
 {
 	struct xdr_buf *rcv_buf = &rqstp->rq_rcv_buf;
 	struct kvec *head = rqstp->rq_rcv_buf.head;
-	u32 offset, opaque_len, maj_stat;
+	u32 offset, opaque_len, maj_stat, seqno;
 	__be32 *p;
 
 	p = xdr_inline_decode(xdr, 2 * sizeof(*p));
@@ -2088,7 +2091,8 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
 	if (maj_stat != GSS_S_COMPLETE)
 		goto bad_unwrap;
 	/* gss_unwrap decrypted the sequence number */
-	if (be32_to_cpup(p++) != *rqstp->rq_seqnos)
+	seqno = be32_to_cpup(p++);
+	if (seqno != rqstp->rq_verf_seqno)
 		goto bad_seqno;
 
 	/* gss_unwrap redacts the opaque blob from the head iovec.
@@ -2104,7 +2108,7 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
 	trace_rpcgss_unwrap_failed(task);
 	return -EIO;
 bad_seqno:
-	trace_rpcgss_bad_seqno(task, *rqstp->rq_seqnos, be32_to_cpup(--p));
+	trace_rpcgss_bad_seqno(task, rqstp->rq_verf_seqno, seqno);
 	return -EIO;
 bad_unwrap:
 	trace_rpcgss_unwrap(task, maj_stat);

-- 
2.56.0

