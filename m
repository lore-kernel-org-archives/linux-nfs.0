Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829668;
	b=2H6Kzb/bwhZ0by9ubsBfIBdIGMShZkCNZNyNDfHTfdoANrJzxeE8NzYtlldx/tLsd/N4
	 TL0lAukaCZA2YCAkCR04iT6ZI/0O5giOjp634A5JECy4VsQnAVKQ+6aMI1NB6V3bx43H7
	 +RCTwc66z12rKvZiYq1AMlmaJ+7PqqYWWL5lqOcSNo1tSASPEkIMbubdqEUl77NtcX2IF
	 faq9HydPIOxjd1UxqIjC2v6VFrPSZ3uRcG7O1FuF5v4yxT+7r8OcQCp5o5wW+YWW1A6VB
	 5VCe5Pm6O1a47b9L41tGMhihViy48H/bn8diIz8mx+uVjh/1/oigeTEnHZfYr/fmdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829668;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8Hkd5hnsOuWoIgKsRn/j7ATX8S+t8xMhp9iCxgLdqa4=;
	b=SCo6hOv9eSu8tgPWEQKKKAsQjo5863i63zWU0zr98n+7y7PV8b++um79aVxp7chOYaub
	 d6aAL28RGbvToqHSszTPBjGaLAqQl5nbpCPfFOcgaPvdyReGuYnAULxjuF/+eWTu2+hon
	 yat+ekiiqZjss40zEJLFFqaD90G7EVgMfIqHYn1iScpI72+2VyDIzU+GlHJqFZmH9T0cD
	 uzJAOvLQmJ47RcfYv4ek0vD59U6l2hfs/Bz/ayLKL52YqXDWv3HUZ1HjD7OfD+XRno5jy
	 ycDluTE15F0sP6X8LQBxQr/R+haf6uYUC8Bcuf31nyWUJJuXtbQeByqIGQ6NEZ7vWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dtz/DVHk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CFC606A33F
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 15:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtz/DVHk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9191F00A14;
	Wed,  9 Dec 2026 15:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829668;
	bh=8Hkd5hnsOuWoIgKsRn/j7ATX8S+t8xMhp9iCxgLdqa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dtz/DVHkSXynGIEBhim8I8gKf8wWounNZKWEKeA4odnMBLL0CX7EUwoSJjH1dAZSH
	 uLPgkOWtENRBuy+JEVL1M1EvjH3Yr62jGp3f3JfsQ7UuVdO8I8kWlZ4vTUaObtI+YM
	 MN7ty9+jbcs4s4rBqizI48BU64AuE8f+zSdGVe+1VwZCX6RcgqooAKPatM9vofvzb5
	 c8uwz+JrkOUell2BIgNuZzAYuADPH8++TtzG0Qh7/okqylw8vJlEy7M9se5cNWrPiZ
	 TjcEauy23nYygzMwgImyYrp1wB0kAUtEU2+MykHYY8ZLWa5jpMfqkS3BGUE05GWPU8
	 kQfgCUzFY78Hg==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 09 Dec 2026 10:20:58 -0500
Subject: [PATCH v4 2/3] SUNRPC: Implement flat combining for TCP socket
 sends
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
Message-Id: <20261209-svctcp-next-v4-2-0b62c56c01ef@kernel.org>
References: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
In-Reply-To: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=14797; i=cel@kernel.org;
 h=from:subject:message-id; bh=E/s4RvIj9NHs1GfWGm9ySy1aSjWVYNCFVqjgCeKFHLY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGXHh9NrBPyH8mQ6rGiAcK0LCgnrHdMAxLSAxh
 H87jNx8pduJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxlx4QAKCRAzarMzb2Z/
 l1CgD/0TPe9V3NJwozLbm9d6R3C6aK9EgWNT6872QcDdx/jF3w2Gu68DAmR4J3gRR8lqXKgijkG
 suauODwFcqe1jkMpN+L1v3Aq65q73nkP4IX1XMg4hVsFoy5REigBSqRuJHQtzvSXXNmBAPFvV8F
 qpXs/FwbVx/2YPZ4btiaFblG5DLrb6SqYm8paMj9LrZo3lesSTynsG5AgPP2i4p5YXAxzm6B49J
 ZF21ChjfRxvbznHEEfUADUxcEG36pfwdh+STto9g9dZpV8P7euF7XFWqucLY6ZwUs2eLS9Mo/rD
 2m+a1zUbVicDRZ2MMVxZ4bUAKxRNz03dky3ON1YJAzsFrVHUCu4PFoTa1OTxexvcHqnqQUMvpFm
 wk9ogtJugOSAA1oMNt+XTaYk9Z+Um9DJV0wMvfN8ZMioTRm1HjItOco6WNCee+MG2aqfho3oDEt
 j3MPep+PHNY3sBsJzcXY3FzhJqwVDqgjngV3CzqUMlWoK1uKQMuyrwcClquS0PC64BCuy9yRF/a
 lZeo4uMDKI1FOg03MAR3Gv7uAmliDHH3Ybyovn4O6163id9bRgKXWYCZHpqNDw7D7v4+p2kBdC+
 NhnClPBXQjUoWebHICgAgknztumOCpgbodpPdZEu3UEEWSy5NAfoc6cXMl6cojF9PtCzO80zKOx
 OuCMnDSf6W9AR7g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Contention on xpt_mutex limits NFSD scalability when several threads
send replies on the same TCP connection. A sender that finds xpt_mutex
held spins on it while the owner runs, and profiling high-throughput
workloads shows approximately 15% of cycles spent in that spin-wait
path.

Have each sender queue its record on a lock-free llist, and replace
xpt_mutex on the TCP send path with a new transport flag,
XPT_SENDING. The thread whose test_and_set_bit() sets XPT_SENDING
becomes the combiner and sends every record on the queue. The other
senders sleep on a per-record completion.

Queued senders wait without a timeout and without a lock to fall
back on. With 256KB READs over 100GbE, senders that timed out of
the wait and fell back to a mutex spent over 33% of CPU cycles in
osq_lock.

A combiner that drains the queue until it is empty holds its thread
for as long as other senders keep adding records. For a backchannel
send that thread is an rpciod worker, and it holds the client
transport's XPT_LOCKED until bc_send_request() returns, so later
callbacks on that transport wait too. Bound each combiner to one
batch: after sending the batch, the combiner wakes one queued
sender to combine the next batch and returns. Each batch costs one
wakeup either way, since the combiner would otherwise complete that
sender's request.

XPT_SENDING stays set across the handoff, so no other thread can
become the combiner in between. When no sender is waiting, the
combiner clears XPT_SENDING and rechecks the queue, so a record
queued between the final llist_del_all() and the bit clear is not
stranded.

A queued backchannel Call can wait for a combiner, and that wait is
not part of the callback's round-trip time. The combiner stamps
rq_xtime through the pointer in the queue entry immediately before
the socket write.

The combiner allocates the record marker for every record it sends,
including records that other threads queued. The combiner takes the
flags from its own rpc_task_gfp_mask(), since an rpciod worker has
to fail instead of retrying in reclaim, whichever thread queued the
record. When the marker allocation for a backchannel Call fails,
the combiner fails only that record with -ENOMEM and goes on to the
next one. A reply that fails the allocation closes the transport.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/svc_xprt.h |   3 +-
 include/linux/sunrpc/svcsock.h  |   7 +-
 include/trace/events/sunrpc.h   |   1 +
 net/sunrpc/svcsock.c            | 278 ++++++++++++++++++++++++++++++----------
 4 files changed, 219 insertions(+), 70 deletions(-)

diff --git a/include/linux/sunrpc/svc_xprt.h b/include/linux/sunrpc/svc_xprt.h
index c10dea8c42a2..db3f3b6f7b7f 100644
--- a/include/linux/sunrpc/svc_xprt.h
+++ b/include/linux/sunrpc/svc_xprt.h
@@ -64,7 +64,7 @@ struct svc_xprt {
 	struct svc_serv		*xpt_server;	/* service for transport */
 	atomic_t		xpt_reserved;	/* outq space rsvd, UDP only */
 	atomic_t		xpt_nr_rqsts;	/* Number of requests */
-	struct mutex		xpt_mutex;	/* to serialize sending data */
+	struct mutex		xpt_mutex;	/* serializes UDP sends */
 	spinlock_t		xpt_lock;	/* protects sk_deferred
 						 * and xpt_auth_cache */
 	void			*xpt_auth_cache;/* auth cache */
@@ -107,6 +107,7 @@ enum {
 				 * it has access to.  It is NOT counted
 				 * in ->sv_tmpcnt.
 				 */
+	XPT_SENDING,		/* combiner thread is draining send queue */
 	XPT_RPCB_UNREG,		/* transport that needs unregistering
 				 * with rpcbind (TCP, UDP) on destroy
 				 */
diff --git a/include/linux/sunrpc/svcsock.h b/include/linux/sunrpc/svcsock.h
index b6800708b157..e77dae16fca9 100644
--- a/include/linux/sunrpc/svcsock.h
+++ b/include/linux/sunrpc/svcsock.h
@@ -26,6 +26,11 @@ struct svc_sock {
 	void			(*sk_odata)(struct sock *);
 	void			(*sk_owspace)(struct sock *);
 
+	/* Senders add to sk_send_queue without a lock. Only the
+	 * XPT_SENDING holder drains the queue.
+	 */
+	struct llist_head	sk_send_queue;
+
 	/* private TCP part */
 	/* On-the-wire fragment header: */
 	__be32			sk_marker;
@@ -36,7 +41,7 @@ struct svc_sock {
 	 * received so far in the fragments making up this rpc: */
 	u32			sk_datalen;
 
-	/* For sends (protected by xpt_mutex) */
+	/* For sends (protected by XPT_SENDING) */
 	struct page_frag_cache  sk_frag_cache;
 
 	struct completion	sk_handshake_done;
diff --git a/include/trace/events/sunrpc.h b/include/trace/events/sunrpc.h
index 5b5ad7778ca4..500d3b169a1e 100644
--- a/include/trace/events/sunrpc.h
+++ b/include/trace/events/sunrpc.h
@@ -1939,6 +1939,7 @@ TRACE_EVENT(svc_stats_latency,
 	svc_xprt_flag(TLS_SESSION)					\
 	svc_xprt_flag(PEER_AUTH)					\
 	svc_xprt_flag(PEER_VALID)					\
+	svc_xprt_flag(SENDING)						\
 	svc_xprt_flag(RPCB_UNREG)					\
 	svc_xprt_flag_end(TLS_PROBE)
 
diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 88a32c766784..1ddf7769cb56 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1354,23 +1354,55 @@ static int svc_tcp_sendmsg(struct svc_sock *svsk, struct bio_vec *bvec,
 	return sock_sendmsg(svsk->sk_sock, &msg);
 }
 
+/* Lives on the sender's stack. Do not touch it after complete(). */
+struct svc_pending_send {
+	struct llist_node	node;
+	/* NULL for a backchannel Call */
+	struct svc_rqst		*rqstp;
+	struct xdr_buf		*xdr;
+	rpc_fraghdr		marker;
+	unsigned int		msg_flags;
+	ktime_t			*xtime;
+	struct bio_vec		*bvec;
+	int			count;
+	struct completion	done;
+	int			result;
+	bool			combine;
+};
+
 /*
- * @bvec has room for SVC_TCP_MARKER_BVECS + @nr entries. @rqstp is NULL
- * for a backchannel Call, which skips the reply checks for TLS.
+ * Wake one queued sender to take over as combiner. Bounding each
+ * combiner to one batch keeps a sender, in particular an rpciod
+ * worker sending a backchannel Call, from draining the fore
+ * channel's replies for as long as they keep arriving.
  */
-static int svc_tcp_send_bvec(struct svc_sock *svsk, struct svc_rqst *rqstp,
-			     struct bio_vec *bvec, unsigned int nr,
-			     struct xdr_buf *xdr, rpc_fraghdr marker,
-			     unsigned int msg_flags, ktime_t *xtime)
+static bool svc_tcp_send_handoff(struct svc_sock *svsk)
+{
+	struct svc_pending_send *ps;
+	struct llist_node *node;
+
+	/*
+	 * Only the XPT_SENDING holder removes entries, so the head stays put
+	 * while it is read. Leave it queued so it goes out in arrival order.
+	 */
+	node = READ_ONCE(svsk->sk_send_queue.first);
+	if (!node)
+		return false;
+	ps = container_of(node, struct svc_pending_send, node);
+	ps->combine = true;
+	complete(&ps->done);
+	return true;
+}
+
+/*
+ * Caller holds XPT_SENDING. @rqstp is NULL for a backchannel Call,
+ * which skips the reply checks for TLS. Returns zero when the record
+ * can go out, or -ENOTCONN.
+ */
+static int svc_tcp_send_check(struct svc_xprt *xprt, struct svc_rqst *rqstp)
 {
-	struct svc_xprt *xprt = &svsk->sk_xprt;
 	unsigned long xpt_flags;
-	int count, sent;
-	void *buf;
 
-	count = xdr_buf_to_bvec(bvec + SVC_TCP_MARKER_BVECS, nr, xdr);
-
-	mutex_lock(&xprt->xpt_mutex);
 	/* RFC 9289 Section 5.1.1: a plaintext reply does not go out once the
 	 * AUTH_TLS probe starts a handshake, and the connection is dropped.
 	 * Every path that clears XPT_HANDSHAKE sets XPT_TLS_SESSION or
@@ -1379,63 +1411,172 @@ static int svc_tcp_send_bvec(struct svc_sock *svsk, struct svc_rqst *rqstp,
 	 */
 	xpt_flags = READ_ONCE(xprt->xpt_flags);
 	if (xpt_flags & (BIT(XPT_DEAD) | BIT(XPT_CLOSE)))
-		goto out_notconn;
-	if (rqstp) {
-		if (!test_bit(RQ_TLS_SESSION, &rqstp->rq_flags) &&
-		    (xpt_flags & BIT(XPT_TLS_SESSION) ||
-		     (xpt_flags & BIT(XPT_HANDSHAKE) &&
-		      !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))))
-			goto out_spurious;
-		/* Clear XPT_TLS_PROBE before sending a reply without
-		 * STARTTLS. The client can send plaintext Calls as soon
-		 * as the reply arrives.
-		 */
-		if (test_bit(RQ_TLS_PROBE_RECV, &rqstp->rq_flags) &&
-		    !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))
-			clear_bit(XPT_TLS_PROBE, &xprt->xpt_flags);
+		return -ENOTCONN;
+	if (!rqstp)
+		return 0;
+	if (!test_bit(RQ_TLS_SESSION, &rqstp->rq_flags) &&
+	    (xpt_flags & BIT(XPT_TLS_SESSION) ||
+	     (xpt_flags & BIT(XPT_HANDSHAKE) &&
+	      !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags)))) {
+		trace_svc_tls_spurious(xprt);
+		svc_xprt_deferred_close(xprt);
+		return -ENOTCONN;
 	}
-	if (xtime)
-		*xtime = ktime_get();
-	sent = count;
-	if (count >= 0) {
-		buf = svc_tcp_set_marker(svsk, bvec, marker,
-					 rpc_task_gfp_mask());
-		/* svc_send() does not retry a reply that fails with -ENOMEM. */
-		if (!buf && !rqstp)
-			goto out_nomem;
-		sent = -ENOMEM;
-		if (buf) {
-			sent = svc_tcp_sendmsg(svsk, bvec, count, xdr->len,
-					       msg_flags);
-			page_frag_free(buf);
-		}
-	}
-	trace_svcsock_tcp_send(xprt, sent);
-	if (sent < 0 || sent != (xdr->len + sizeof(marker)))
-		goto out_close;
-	mutex_unlock(&xprt->xpt_mutex);
-	return sent;
+	/* Clear XPT_TLS_PROBE before sending a reply without
+	 * STARTTLS. The client can send plaintext Calls as soon
+	 * as the reply arrives.
+	 */
+	if (test_bit(RQ_TLS_PROBE_RECV, &rqstp->rq_flags) &&
+	    !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))
+		clear_bit(XPT_TLS_PROBE, &xprt->xpt_flags);
+	return 0;
+}
 
-out_notconn:
-	mutex_unlock(&xprt->xpt_mutex);
-	return -ENOTCONN;
-out_spurious:
-	trace_svc_tls_spurious(xprt);
-	svc_xprt_deferred_close(xprt);
-	mutex_unlock(&xprt->xpt_mutex);
-	return -ENOTCONN;
-out_nomem:
-	/* Nothing reached the socket, so the record stream is intact. */
-	mutex_unlock(&xprt->xpt_mutex);
-	return -ENOMEM;
-out_close:
-	pr_notice("rpc-srv/tcp: %s: %s %d when sending %zu bytes - shutting down socket\n",
-		  xprt->xpt_server->sv_name,
-		  (sent < 0) ? "got error" : "sent",
-		  sent, xdr->len + sizeof(marker));
-	svc_xprt_deferred_close(xprt);
-	mutex_unlock(&xprt->xpt_mutex);
-	return -EAGAIN;
+/*
+ * svc_tcp_combine_sends - Process batched send requests
+ * @svsk: the socket to send on
+ * @xprt: @svsk's transport, marked for close when a send fails
+ * @self: the caller's own entry
+ *
+ * Caller holds XPT_SENDING. Every sender taken off sk_send_queue is completed
+ * before return, even after a send fails. @self is not completed.
+ */
+static void svc_tcp_combine_sends(struct svc_sock *svsk, struct svc_xprt *xprt,
+				  struct svc_pending_send *self)
+{
+	/* The allocating thread decides what reclaim is safe. */
+	gfp_t gfp = rpc_task_gfp_mask();
+	struct llist_node *pending, *node, *next;
+	struct svc_pending_send *ps;
+	bool transport_dead = false;
+	void *buf;
+	int sent;
+
+	/*
+	 * Send in arrival order, since a backchannel Call can refer to a reply
+	 * queued ahead of it.
+	 */
+	pending = llist_reverse_order(llist_del_all(&svsk->sk_send_queue));
+	if (!pending)
+		return;
+
+	for (node = pending; node; node = next) {
+		size_t expected;
+
+		next = node->next;
+		ps = container_of(node, struct svc_pending_send, node);
+
+		if (transport_dead || svc_tcp_send_check(xprt, ps->rqstp)) {
+			transport_dead = true;
+			ps->result = -ENOTCONN;
+			if (ps != self)
+				complete(&ps->done);
+			continue;
+		}
+
+		if (ps->xtime)
+			*ps->xtime = ktime_get();
+		sent = ps->count;
+		if (sent >= 0) {
+			buf = svc_tcp_set_marker(svsk, ps->bvec, ps->marker,
+						 gfp);
+			/* svc_send() does not retry a reply that fails
+			 * with -ENOMEM.
+			 */
+			if (!buf && !ps->rqstp) {
+				/* Nothing reached the socket, so the record
+				 * stream is intact.
+				 */
+				ps->result = -ENOMEM;
+				if (ps != self)
+					complete(&ps->done);
+				continue;
+			}
+			sent = -ENOMEM;
+			if (buf) {
+				sent = svc_tcp_sendmsg(svsk, ps->bvec,
+						       ps->count, ps->xdr->len,
+						       ps->msg_flags);
+				page_frag_free(buf);
+			}
+		}
+		trace_svcsock_tcp_send(xprt, sent);
+
+		expected = ps->xdr->len + sizeof(ps->marker);
+		if (sent == expected) {
+			ps->result = sent;
+		} else {
+			pr_notice("rpc-srv/tcp: %s: %s (%d of %zu bytes) - shutting down socket\n",
+				  xprt->xpt_server->sv_name,
+				  sent < 0 ? "send error" : "short send",
+				  sent, expected);
+			svc_xprt_deferred_close(xprt);
+			transport_dead = true;
+			ps->result = -EAGAIN;
+		}
+
+		if (ps != self)
+			complete(&ps->done);
+	}
+}
+
+/*
+ * @bvec has room for SVC_TCP_MARKER_BVECS + @nr entries. @rqstp is NULL
+ * for a backchannel Call.
+ */
+static int svc_tcp_send_bvec(struct svc_sock *svsk, struct svc_rqst *rqstp,
+			     struct bio_vec *bvec, unsigned int nr,
+			     struct xdr_buf *xdr, rpc_fraghdr marker,
+			     unsigned int msg_flags, ktime_t *xtime)
+{
+	struct svc_xprt *xprt = &svsk->sk_xprt;
+	struct svc_pending_send ps = {
+		.rqstp = rqstp,
+		.xdr = xdr,
+		.marker = marker,
+		.msg_flags = msg_flags,
+		.xtime = xtime,
+		.bvec = bvec,
+	};
+
+	ps.count = xdr_buf_to_bvec(bvec + SVC_TCP_MARKER_BVECS, nr, xdr);
+	init_completion(&ps.done);
+
+	llist_add(&ps.node, &svsk->sk_send_queue);
+
+	/*
+	 * When XPT_SENDING is already set, the combiner either sends
+	 * this entry or hands the queue over to this thread. The bit
+	 * stays set across a handoff.
+	 */
+	if (test_and_set_bit(XPT_SENDING, &xprt->xpt_flags)) {
+		wait_for_completion(&ps.done);
+		if (!ps.combine)
+			return ps.result;
+	}
+
+	svc_tcp_combine_sends(svsk, xprt, &ps);
+
+	do {
+		if (svc_tcp_send_handoff(svsk))
+			return ps.result;
+
+		/*
+		 * Release: the thread whose test_and_set_bit() takes
+		 * XPT_SENDING next sees this batch's socket state.
+		 */
+		clear_bit_unlock(XPT_SENDING, &xprt->xpt_flags);
+		/*
+		 * Pairs with llist_add() then test_and_set_bit() above.
+		 * Without the full barrier an enqueuer can see the bit
+		 * still set while this thread sees an empty queue, and
+		 * the entry is never sent.
+		 */
+		smp_mb__after_atomic();
+	} while (!llist_empty(&svsk->sk_send_queue) &&
+		 !test_and_set_bit(XPT_SENDING, &xprt->xpt_flags));
+
+	return ps.result;
 }
 
 /**
@@ -1449,7 +1590,8 @@ static int svc_tcp_send_bvec(struct svc_sock *svsk, struct svc_rqst *rqstp,
  * @xtime: where to record the time of the socket write, or NULL
  *
  * The record is written whole; records from other senders on @xprt
- * do not interleave with it.
+ * do not interleave with it. The calling thread can send records
+ * other threads have queued before returning.
  *
  * Context: Process context. May sleep.
  * Return: the number of bytes sent, or a negative errno.

-- 
2.56.0

