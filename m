Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394680;
	b=uZv+IVAM1XqZ/AwBLUTwjss67d2R0tCLW2yov09hbqRg+KovqIokgcfxK3NqY7pyclE7
	 /7G6fk9bbuQDYFZ9tqxdFcopLlgxOUVwF2fo4RAi+R/i2tWEy8uW7YJnNHTKEzGtF8LH2
	 ip1Ht+phbSer3ALODoRLP8LUFk/E1A4+ExR1rKEqNExJIwpX+cmhQDnztuT4ayjaSBKiX
	 jIEY5R6gKKLgGPT3GV8ZkzXzWWPL/y7xR1tL3kXpqJqa2VyPdlY1ywmRc8TdsZubPrpzN
	 b9DEo061z9i1oHhb8ZO01da961r6mTtNj+4U2tOMAY5t7O25c99Gbg2N5r8TQkpGdnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394680;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9FFprX+Th09IWyDfQe/hHt32CC8oZ02wIG3eLjnv9xE=;
	b=wCWO8ScSczRomUtMhWqwtGo9ETXU+GyaxNBkINBjdI/cNwzrgBU106ezyzMWkQqUTqtA
	 k7lQV75I3zodsRL07LJIi6bheGd0F3Z7HETb42vOVQXrd1yV11wlNx9LpQKwq3Q5UQe0f
	 31SxwlHXTc56sunYDvVsf8SwIjv0kl2qr7AmCFf0CaT/3dz2Sc5lHpfAHtSyyiSFsAVYN
	 YcDVPTemBqS4CwVaPiuygKXwEbrdBZHCJ+KCy133ompsijzaPrlusRc2+sCh3HFt59kVE
	 zSF+V4/F2gay6pxeqnh6lXLhzY6wPVzPpNi4nIF3jyrRoU7KUFp5bPItT+zbgpVSzpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CngZmepa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ED6606A333
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CngZmepa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77D91F0092C;
	Fri,  4 Dec 2026 14:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394680;
	bh=9FFprX+Th09IWyDfQe/hHt32CC8oZ02wIG3eLjnv9xE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CngZmepaRrp0f/NWU5GV3+bcJDU3BUm1nJ+o7DxHDtPczZG8YCvoVrVKJ1JnhP4uV
	 D9JZy0AvBlXzNN3pTQF24ZGwESuJFAltBhySLUmq41F7ElFh1vrsldNDcSITn5ECw4
	 V/19r56fGXYJa1YzuZ8hjDi3NmaiRz8oo2+LwdSvAEE5j8j1i1RZ9AtpvT26pNPdZ/
	 jRQKD8mXicqFW1uhp+k5e8olgtYEfCq7rC7TcXxsStH9LxjVETmSK2hwVFKcK3cexx
	 pgvgveoCpKbXTBv/ln/ncBBdOSBELNVa673cZtb06Ig4vniuRaQB1isbGRNN8ML0ds
	 ofCWoNcgYGpDA==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 04 Dec 2026 09:31:06 -0500
Subject: [PATCH 2/4] SUNRPC: Check a GSS reply body against the verifier's
 sequence number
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
Message-Id: <20261204-gss-stale-reply-v1-2-902eae7812ca@kernel.org>
References: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
In-Reply-To: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3997; i=cel@kernel.org;
 h=from:subject:message-id; bh=ggReU0EyVCk/39IPTsBJ5cK7oC129uegffEKGhLOpOI=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrEs61/uuwKqHzFiOHOIVZdand695sVJ1P9s5re
 lW2xdBW5w6JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxLOtQAKCRAzarMzb2Z/
 l7g8D/sFsOyLY2NiPBZiOCgcZE53LHApyQPOXsJGlWB7wqUBebHuDk368lPHhnIBJsJk6ttWUEE
 Bvl6dU80hiCUWshwEEcUXF3Y4vQGkRGL1qtLKyDvvaODe9cgisTpY400brimpXedsAShSkJm3px
 n78Fb3IPqSkc9hHDkYZTu9FqRXh0ius0dCugvdyQaHHlDW0r5N1YaM+eFwlE1DVS3WtOykNeO81
 uvKUTCaLKjstwBoNxbydURl4g+Jmn1/hCKo4487lDccAbCOee+hsG//8Efrtntr9VOqY47oEYuz
 IBfzopy8kqiimgL7DV+3661ZyDu4vCLhDKk6X53oRhH1cwWdStdGiJvQwDDMswhV36vbSRG0G84
 zzA6lKcs5Fc/6xSwSqvDV/oFYrxtyYHlWilYf5qqqVvLaJteVVzJzkLXhj9xrJdi5exahsHitS7
 hxPPz7FUHXrPblH6At09mauEoUki5b1dsAfotx7LGLPly3wOvaBt2ScmQUVg4YDWe8OUiIx5+cA
 03qDfLs7f833fIapyKoM9bUZC0FPr1JgSQDuvWsX/dIwf6C6LMWhrAV2UGLruV90GJqR7JXCT6d
 qwZLTTdRtd6vUTjDTSUFFiUkc6jbgH0UzcJn2ToRFWNCIUXSg7slFb26dPAPkl+wIEMpMIqcVV/
 AWagTkiJHDusFPA==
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
index 50b8503d3a12..56ed4dcd8e88 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -1724,6 +1724,9 @@ gss_validate(struct rpc_task *task, struct xdr_stream *xdr)
 	if (maj_stat)
 		goto bad_mic;
 
+	/* The reply body carries the same sequence number as its verifier */
+	task->tk_rqstp->rq_verf_seqno = task->tk_rqstp->rq_seqnos[i - 1];
+
 	/* We leave it to unwrap to calculate au_rslack. For now we just
 	 * calculate the length of the verifier: */
 	if (test_bit(RPCAUTH_AUTH_UPDATE_SLACK, &cred->cr_auth->au_flags))
@@ -2006,7 +2009,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	offset = rcv_buf->len - xdr_stream_remaining(xdr);
 	if (xdr_stream_decode_u32(xdr, &seqno))
 		goto unwrap_failed;
-	if (seqno != *rqstp->rq_seqnos)
+	if (seqno != rqstp->rq_verf_seqno)
 		goto bad_seqno;
 	if (xdr_buf_subsegment(rcv_buf, &gss_data, offset, len))
 		goto unwrap_failed;
@@ -2050,7 +2053,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	trace_rpcgss_unwrap_failed(task);
 	goto out;
 bad_seqno:
-	trace_rpcgss_bad_seqno(task, *rqstp->rq_seqnos, seqno);
+	trace_rpcgss_bad_seqno(task, rqstp->rq_verf_seqno, seqno);
 	goto out;
 bad_mic:
 	trace_rpcgss_verify_mic(task, maj_stat);
@@ -2064,7 +2067,7 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
 {
 	struct xdr_buf *rcv_buf = &rqstp->rq_rcv_buf;
 	struct kvec *head = rqstp->rq_rcv_buf.head;
-	u32 offset, opaque_len, maj_stat;
+	u32 offset, opaque_len, maj_stat, seqno;
 	__be32 *p;
 
 	p = xdr_inline_decode(xdr, 2 * sizeof(*p));
@@ -2086,7 +2089,8 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
 	if (maj_stat != GSS_S_COMPLETE)
 		goto bad_unwrap;
 	/* gss_unwrap decrypted the sequence number */
-	if (be32_to_cpup(p++) != *rqstp->rq_seqnos)
+	seqno = be32_to_cpup(p++);
+	if (seqno != rqstp->rq_verf_seqno)
 		goto bad_seqno;
 
 	/* gss_unwrap redacts the opaque blob from the head iovec.
@@ -2102,7 +2106,7 @@ gss_unwrap_resp_priv(struct rpc_task *task, struct rpc_cred *cred,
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

