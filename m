Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829669;
	b=wMgfEW/TPLzKp/KIVzMR7S/Kg9vANIWKwhNqemPAWZqibFqR+ktXawRZWM/k2wCDzr1H
	 fLaxkh+KZ7h+j4K4xCyqLemADEjZk3hXQjtIj8iDAWv1YqSr9xZiJ/YesD/CmfcUVRPep
	 +pon3+ta5+0C5CCvGeLkypRmkzwUOW+tv9p79OhvFP+35rChqP9A3/8nsn9pORbtLhaYL
	 zy4SXRItNGRby6Y9owa4rN5pDqSbvAABVJYJ8xVmt1ns3CwGSUC8jebj18QkdS8gkzGiD
	 Ihsn4ArUoOpx+fuJm3X3bcxx38tUy7M8mOpQOoeuQ3sFzKPKt3fH638iYCRknZzB6Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829669;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TfATsvnulJVcA0JmPZ//UGImUZLsqB4xuolAYwxosGk=;
	b=G1F4T2x7O2Ww5WaDX2sEnuOnvLX8ZGW2u7oomByav8NX8R6BF/TaR6tJjUjYYTEI4PL4
	 QrjbNUHAnhrtTQXIOqKGwGKTcOgViXOowBrnVTOrB/ToU6HvRpg76dbwNfX4oV+I2PETM
	 jhdBWaYIFe6rIgPJ7chPC3vr6pbdAFDXA9BZsDLa9KGJX6Pq0OhbgFIHbtZYXfZ931TPs
	 pQiMO5Hwu6MyxCoNV4sXIU24gUv1zpSWpbthsdbrpGJGRPWwrNJp4LZj+XbvXWxyWoXH0
	 bVtBMGv5qWMqbRTpEkT8L+JNjrwT1/anWWzF1RBGQQxclvn8lS814HyV++en73N43eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vnz6Ht19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCD1606A680
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 15:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vnz6Ht19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA1C81F00A07;
	Wed,  9 Dec 2026 15:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829669;
	bh=TfATsvnulJVcA0JmPZ//UGImUZLsqB4xuolAYwxosGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vnz6Ht19GyNcqgKhj/kmMR6EQm3jWV8j7gKdm0n/QBe+bEuYarNbD0iamguefsqDe
	 4sUKPnavHuwVwas+TmJoGdFNvQldX+KrPaOkRqL9mUn5ug9qzd4Y5oTC7EzbfOwQx4
	 vpHKQJ3FXTV092RiY1nSQhd0u6T9IfU8nWoGprDB2Mx/b2ZK/FOXnoSuPw8BwoNCqw
	 7nlSianTUl0Lysig69A69hOufd1gI0RQAnAh2FNkvDJN8TPGmNZCOyX0qa2cWC1JdZ
	 H18AFK17ShScuqNkMImax7GbMuV/afd7IH/Yf7lVWJUToig0Hcbx3sZqyoMGIpkqcJ
	 KVCKjuV5MFmZA==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 09 Dec 2026 10:20:59 -0500
Subject: [PATCH v4 3/3] SUNRPC: Set MSG_MORE on all but the last record in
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
Message-Id: <20261209-svctcp-next-v4-3-0b62c56c01ef@kernel.org>
References: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
In-Reply-To: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4875; i=cel@kernel.org;
 h=from:subject:message-id; bh=LnT7cPJ5EMyxS/snhzox90/mEQosvD5qXeC8Sg3Vl+c=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGXHhqr2izQ5OlcMiWPvuRdSG6ao3JDIJIzyLl
 i5Ogcmr3+CJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxlx4QAKCRAzarMzb2Z/
 l2x2D/4tGP/iI9cME+FE3RbCS297WGE5/3z76jOXFq6y26n4sNMQeo0Q0iNBhFLWplJ5VxEhk9c
 fQLzUqeAQwtXHXvb7yJtcBpqB88tyoVoCMz6J6qulmjU+ExrTgcn7WBxcVMnEt6ATlKlip6c6eJ
 BJeY0RM/5ZZiAY081tzRVpJrbSrsGDnyCCGKoLdoO4bV3N0t9/9hb9bqSlP0a7q0OmpvVHp+P3t
 y9qhbAWixAC+RuKVOQe7pnxzl89pOOsBzurl50eeYRRyWGRmMVg2eqKQhwWeqPb+U+/+HCFs1Rn
 NwjZc570YY6LK4G8AfbNVpQlbtgu5Knjwbb2q9G4cKLHDW4WxWHKJp4ss3ZPzGvEu1Fb0YZ6lmR
 S5NskOUtjAOCgafWJKStKgItNSHKjTpYamT4pax11YZRhF6mZ+kxIn0yPf3ug/OOVlxnFgMIqxz
 HIv7mkLQNvZ77m3xf0Ez5zFXwgxg6dc7RxymyCPtpAoMlrfQlbXsbnRebfhdulojav7w4xrwpRb
 vpXJYWVVREJoi1h+tNdEUAuUFFnsS6Yg0pRFjrvbO9CY/70WnAJD0LWWwAt8EngAZT5heeLTymd
 JVOLs6bjqtgKYOgJ1Wr/jvvkyNbu0xDE6KOg0q4wfKOO0r4BbKfu7ey94Hxzq1BQ/mLCLiDRZVE
 Sadih7R+s9Ig1ZA==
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
closes the transport when its turn comes. Skip the allocation for
the records behind that reply, and for the whole batch when the
transport is already closing.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svcsock.c | 63 ++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 44 insertions(+), 19 deletions(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 1ddf7769cb56..776bc2993080 100644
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
@@ -1459,8 +1460,41 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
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
@@ -1468,6 +1502,8 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
 		if (transport_dead || svc_tcp_send_check(xprt, ps->rqstp)) {
 			transport_dead = true;
+			if (ps->frag)
+				page_frag_free(ps->frag);
 			ps->result = -ENOTCONN;
 			if (ps != self)
 				complete(&ps->done);
@@ -1476,28 +1512,17 @@ static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
 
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

