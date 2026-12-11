Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019566;
	b=GuaXITNE6/EbGlIJ+IpjJVGptOBuPtNFUueRzYq7+8DC96jvvKIZTASJJc7QY/mkhZfh
	 hhxmHGufN6eW3AwUFfC4I/18YmG14diGEQ590jP3gEWG87A4qWiVRkj7xIkoCIJgf2qk5
	 VXY2zdprJvq804aZmiw+9U9an4LiYDZ685fHztYEvDVifacGY9UpuTZeLW2vlHt+x0XaK
	 1u7P5oyl0ubkF1AA4u2RzG2Y+LcxRNvbDxqRxydsxkZh+9U/lTzPvSGnUO9+xKzf/WYPA
	 6hiE1wyzyuiD3mvX8K1ThhKSodyzXN11bBBFalrIz0NLqVSWO9p3KjlsybUbx4W1HtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019566;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=olBMbOhsIu04tXI2L14LUKYBktxUplmvaj5Vnh9LnxA=;
	b=WQYezhtQT97UMEIEcoleEXCuovWPzJ9JDWblKR/eJkkidCRBjFhUXF8jVrIYET/fvgBM
	 0QAtcuskQKJ91rCOCsYgfXxw9qsa8WM7bc+jQa+2F6Nk+DZBQBi3Sw3XAYUnCRSDSbt01
	 3aQKh5k9JtMomjE04wswOh9BZV0X98S93UDQsq94mp9zxLOBdKXlSBKjiKQh4TD4+2vPJ
	 Gk9SKhMFS7T8ruU13cXxitC3tILWIlHa615IDY+sN0u72nn8/KtXPlSdAkHUFj9xlsbsX
	 UulEcgeVfVdiJJ3WyiZkTLsBqOzCV7J4CjwllNchszeoxLySnQg5apcsUaboSs9xv2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEmRWvb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96E8606A329
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 20:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEmRWvb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D98C1F01562;
	Fri, 11 Dec 2026 20:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019566;
	bh=olBMbOhsIu04tXI2L14LUKYBktxUplmvaj5Vnh9LnxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lEmRWvb5q4Dj1pg/YJF1UhL5GdcyLuIYAQTmUpbOcZ+5RSTAPoD/tWeQJRLeME47H
	 25E57E2toWv4Ut3jzxulj303rxpLLSChOPYM8vVI6S3IytAHCMWnLFkiELvzWctFgP
	 ir9mCM1RqaBa3kESwadGy6jkie3ZRP6hGsLarF8EIcvWkOUgsnbwY1h94dH+G4Cssa
	 FE6K/tRkv67Xfe/xsfaFe977z6/PcI7ozmoSigjoDAPPwvK6KAqz2Xz9IuSBuaPjvg
	 Mnq2HifGCwWLYphXFTzcBs9sMukFtwEX95ZN0pbfW7syCBx7prbArQ2UmMEOVGSZEu
	 x1LkmVg/8GPEA==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 15:05:10 -0500
Subject: [PATCH v5 3/3] SUNRPC: Set MSG_MORE on all but the last record in
 a send batch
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
Message-Id: <20261211-svctcp-next-v5-3-32365cbd2127@kernel.org>
References: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
In-Reply-To: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=5040; i=cel@kernel.org;
 h=from:subject:message-id; bh=nIul0o1iVZGNwc6S+40B06Oqg2kAcWh7OPOZi0MspOQ=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHFeqYmMlVMb1QUQulUoH+BOc2qJjqa/yA8uqg
 1oDvN+fCiCJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxxXqgAKCRAzarMzb2Z/
 l4Q6EACaZXOtE/Q2LPghZB7qKb1gfRH4tPUKiWBYklULU9Rs8fGDgI14G7ZglrIQj59r+osLNmz
 RYoD6b+hSm4ccTfUj/mBTgEJ2XlpeDCh4teOohzia/zWFWmAPGRVlefWODbl48dyBjSy+4k6uY6
 W/CdI9j195mfwffaf1TblhBKNQzB2U6rnx6EZSJ1KLsW1ZPeIuzFnC5VGZPieOJ2Zi8RPpIhiXH
 Pzhl7HsqmLm/n5u83umB4OKstBIYiWSGfe1lQ4gypuguWCTEmk4YiVaXllPoL1ri5Fvss/BVfoI
 4EIksAu9hK2XYsX5znHrTR1Dr7wqN7115T0Ahg8HjPzn7le35BbDU+zm8MEgCeI951P9smD3xtG
 +Z+lh1E7wJr/kSf8Pn9ihFNC+UujFTL/Cr4ANtfNjH11DQdoZgzYtbOtzMBj62JkD6o9WHL0HPA
 AHfN23NSKJrciD1wPQOifTZPrpy0hzpOjGve+VaSjJx54VDH1+z3auDf1QgG1ERhcwcNe86TfPN
 jK1i81T/6FOcRA1hbmdXQJXQQMkBGCWZuwjLU2WJTVwCO49i/VdOA0r8jJwRchFeyEQstybBOFY
 xPFa90cChpxbsiOkmoqT1hVtrBs78Ob7CQSoIZ9nhfh8putlIe2xXUG6FGnOlUarRON908/WXgL
 Sbb5zy2QPv00LLA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

NFSD's TCP sockets run with TCP_NODELAY, so each sock_sendmsg() call
in svc_tcp_combine_sends() pushes the last partial segment of its
record onto the wire before the next record is written. A batch of
small replies leaves as at least one segment per record, even though
every record in the batch is already queued.

Pass MSG_MORE on every record except the last one in the batch. TCP
then holds the partial tail of each record and sends that tail with
the start of the next record. The final sock_sendmsg() call, without
MSG_MORE, pushes whatever remains. When the transport dies mid-batch,
the remaining entries are not sent, and the held data stays on a
socket that is already being closed.

A record whose marker allocation fails is never written. Had its
predecessor already gone out with MSG_MORE, nothing would push that
held tail. Allocate the markers for the whole batch before the first
write, and drop each backchannel Call whose allocation fails from
the batch, so the last record actually written goes without
MSG_MORE. A reply whose allocation fails stays in the batch and
closes the transport when its turn comes, as does a record that
xdr_buf_to_bvec() could not convert. Skip the allocation for the
records behind either one, and for the whole batch when the
transport is already closing.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svcsock.c | 66 +++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 47 insertions(+), 19 deletions(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 1ddf7769cb56..1bdcd278e362 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1364,6 +1364,7 @@ struct svc_pending_send {
 	unsigned int		msg_flags;
 	ktime_t			*xtime;
 	struct bio_vec		*bvec;
+	void			*frag;
 	int			count;
 	struct completion	done;
 	int			result;
@@ -1446,10 +1447,10 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 {
 	/* The allocating thread decides what reclaim is safe. */
 	gfp_t gfp = rpc_task_gfp_mask();
-	struct llist_node *pending, *node, *next;
+	struct llist_node *pending, *node, *next, **link;
 	struct svc_pending_send *ps;
 	bool transport_dead = false;
-	void *buf;
+	bool closing;
 	int sent;
 
 	/*
@@ -1459,8 +1460,44 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 	pending = llist_reverse_order(llist_del_all(&svsk->sk_send_queue));
 	if (!pending)
 		return;
+	closing = svc_xprt_is_dead(xprt);
+
+	/*
+	 * Attach every marker before the first write, so that MSG_MORE goes
+	 * only on a record that another record follows in the batch.
+	 */
+	for (link = &pending; (node = *link); ) {
+		next = node->next;
+		ps = container_of(node, struct svc_pending_send, node);
+		/* The send loop closes the transport at this record. */
+		if (ps->count < 0)
+			closing = true;
+		if (ps->count >= 0 && !closing) {
+			ps->frag = svc_tcp_set_marker(svsk, ps->bvec,
+						      ps->marker, gfp);
+			/* svc_send() does not retry a reply that fails with
+			 * -ENOMEM, so the reply stays on the list and closes
+			 * the transport in arrival order. Records behind it
+			 * fail with -ENOTCONN and need no marker.
+			 */
+			if (!ps->frag && ps->rqstp)
+				closing = true;
+			if (!ps->frag && !ps->rqstp) {
+				/* Nothing reaches the socket, so the record
+				 * stream stays intact.
+				 */
+				*link = next;
+				ps->result = -ENOMEM;
+				if (ps != self)
+					complete(&ps->done);
+				continue;
+			}
+		}
+		link = &node->next;
+	}
 
 	for (node = pending; node; node = next) {
+		unsigned int msg_flags;
 		size_t expected;
 
 		next = node->next;
@@ -1468,6 +1505,8 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
 		if (transport_dead || svc_tcp_send_check(xprt, ps->rqstp)) {
 			transport_dead = true;
+			if (ps->frag)
+				page_frag_free(ps->frag);
 			ps->result = -ENOTCONN;
 			if (ps != self)
 				complete(&ps->done);
@@ -1476,28 +1515,17 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
 		if (ps->xtime)
 			*ps->xtime = ktime_get();
+		msg_flags = ps->msg_flags;
+		if (next)
+			msg_flags |= MSG_MORE;
 		sent = ps->count;
 		if (sent >= 0) {
-			buf = svc_tcp_set_marker(svsk, ps->bvec, ps->marker,
-						 gfp);
-			/* svc_send() does not retry a reply that fails
-			 * with -ENOMEM.
-			 */
-			if (!buf && !ps->rqstp) {
-				/* Nothing reached the socket, so the record
-				 * stream is intact.
-				 */
-				ps->result = -ENOMEM;
-				if (ps != self)
-					complete(&ps->done);
-				continue;
-			}
 			sent = -ENOMEM;
-			if (buf) {
+			if (ps->frag) {
 				sent = svc_tcp_sendmsg(svsk, ps->bvec,
 						       ps->count, ps->xdr->len,
-						       ps->msg_flags);
-				page_frag_free(buf);
+						       msg_flags);
+				page_frag_free(ps->frag);
 			}
 		}
 		trace_svcsock_tcp_send(xprt, sent);

-- 
2.56.0

