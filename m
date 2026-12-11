Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019565;
	b=RYNIEiuMYUAeRcJRF/2RpqGWWlF4XUrLyik2IXRpe2CYL/cHuBctVMrI72jgH7AHrNqk
	 b+gmqTdp17m+90aRF2YXYUmXVe1JjxsJGQVAWWgFhPYOpXyLM28asRdtUF3wgbdGVpOgz
	 pnDBHtkvZgACQLCZQvVuMRGI1SYkwxXD5zPDpu7UzPL8po7b3nZhbpvT5ZlIkhBM95Dep
	 8msjkXf6tCN3JdzfUTfjkkdzE8di4wsV3CCFOSMlc7eEzuqmQHRbLiK7zSdM1nqIWl4Hw
	 LcL4UOzQpW8QYiPzw7tx+K91sYzMTxkuCTx5N9N+K6HYAuxWxdNeN4hvkoNlI2tOT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019565;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J+Afn1Sz5un3SJJHymtMsSEBL0GHRceqiM9hRGoWjMk=;
	b=c1vbHJvibxS+FWiuaCez8sU/sY5LthZZSMB8XUixmp0jRPm5Ww94jVafFYrWOLWGoMzi
	 vCiAplEkNLgExc8H+C0IvLZ2sz+dffbgvaTYRYLNvuk3Tm9Kd1ySmyxtH30HQecCgSEda
	 fT5NLXwIU31UjlfSpqzHQZaVPGXMjG/Egj87d8D3WiVxzxUhwvdRlWkhlvCW5lxM3KojS
	 U+KomiClB+e9kUXyLISKLGPszngcUFfNxKnt1XXfDKWzxZJ3VWfqsiWjcDLDfpjYx5beI
	 HfOPfEObyZR/XD4ZnCTBrRFbOWZK50v0KwOMy0e0stdNPRZ3EVVW5CojwlP/UJp++2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oye42lqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BB4606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 20:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oye42lqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6941F01563;
	Fri, 11 Dec 2026 20:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019564;
	bh=J+Afn1Sz5un3SJJHymtMsSEBL0GHRceqiM9hRGoWjMk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oye42lqjhq9RAklN/nmkyfoVACmCsGWYk67heMlZL25Tz+fVVJ66vfCkOlgP9xUDq
	 RPCaY75VeuObYOzUPvx4XhJX2aAjnw7khvmsT9iPGiLPQCA97qkwb67MOlNwdxvr3f
	 bY5ph/aV14UUNuZ7zd5J3K0uuxZKdBk962CNWrahOs3AbLtkrIkG3cn1JzR+kaw8lq
	 hBD7XwbsxxDrJ88LYzgtf5VMY9dSSKobSA3c3/y/vfOJmWtsjr6K1+SIsEVWUSjmyK
	 qaG1TKHXklTgE8mwMM2deZAja26Cuz9XqcolQpZpLuCnWbZvpYU8RjCYwUz5MIBEif
	 fq6OZXlhcgykQ==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 15:05:08 -0500
Subject: [PATCH v5 1/3] SUNRPC: Send backchannel Calls through the server's
 TCP send path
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
Message-Id: <20261211-svctcp-next-v5-1-32365cbd2127@kernel.org>
References: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
In-Reply-To: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=15644; i=cel@kernel.org;
 h=from:subject:message-id; bh=zYAcISdujmK4S6L8Ky4u0v9iDdOk89u8hs8eJNEOWuI=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHFepLeUlxG7/jhQQl9qa5LJYgF0rUPwV5vyUo
 yUqcEYd1dKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxxXqQAKCRAzarMzb2Z/
 l/6XEACE1nn+G4pVooZvOa7+6VKRaEYyNigrRpzXvInf2Jm3rMFF97qHpHPr+1clMBIRN/JPSjZ
 OfnBNtskUgCB4bMukVmkIHVRN44lZaGpu4g+4+F6l4f+WGXn4vBNTlk18KhfQs+NThHEZd9zzw0
 XR05K/QgRZFJrrBPrMQKPBIiVfFB+1iK9HJVyLMvOcz72WKeN0o0IBgq2cFX1ICpmm7mSj0vqgL
 R/gyTmfdqrLmqr1BvzYALKmB0QpImLuVjBwAz22yHgjO3SRtAlsr5HOaIBldvQSvCTX1xbBYA/a
 rydHwOL4I72t0grqexz3Vb5NSgF0Tj6KESuEhWnwobxMhYVwz+oc/q/QYNwXmvdu1g2QI1Q05t2
 SnF4rRNAKQ+RSj+jtepHAWNzHTDankvu2DQ6+InMHVBgTQWsNg41v8Mw2uIabfS8uX8AmuS79qu
 iTMM9ULGe21OOKrp4UYIJEcT1O0njYPIRD3Q4vdSLwxfF1OA/s2rasD2FmYwuLUzMvPFJQaMPvL
 SXNP8kbf/mPkYn9Vl0e+0dXCpxjslh2X8J90PCHT/7nXdoHpJTFW0FuyStngTj6vJ62DXDjqiFd
 PBcR3AL/8A244anIH3FupC95dqLHgBTgcKS3xSlDYYNG7r8CSS1c4JGR1LnzgWJJVlCksgM53wD
 1A4bwhN0w7g360g==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

An NFSv4.1 backchannel Call goes out on the same TCP socket as the
fore channel's replies, but through separate code. svc_tcp_sendto()
sends a reply and bc_sendto() in xprtsock.c sends a Call, and each
takes xpt_mutex on its own. A change to how senders on that socket
are serialized has to be made in both functions.

Add svc_tcp_send(), which sends an xdr_buf as one RPC record under
xpt_mutex, and call it from bc_send_request() in place of
bc_sendto(). svc_tcp_sendto() uses the same code with rq_bvec as
the bio_vec array. A backchannel Call has no svc_rqst, so
svc_tcp_send() allocates a bio_vec array for each Call, sized from
the Call's xdr_buf. svc_tcp_send_bvec() also allocates a page
fragment for the record marker, where bc_sendto() uses a stack
buffer. Both allocations can run on an rpciod worker, so both take
their flags from rpc_task_gfp_mask() and fail instead of retrying in
reclaim. Fore channel sends from NFSD threads still use GFP_KERNEL.
When the marker allocation for a backchannel Call fails, nothing has
reached the socket, so svc_tcp_send_bvec() returns -ENOMEM and leaves
the connection open for call_transmit_status() to retry. A reply
that fails the same allocation still closes the transport, because
svc_send() does not retry the reply.

bc_sendto() calls xdr_alloc_bvec() before sending. Backchannel
rq_snd_buf carries no pages: rpc_xdr_encode() builds it with
xdr_buf_init() over the buffer bc_malloc() returns, and no NFSD
callback encoder adds pages. The xdr_alloc_bvec() call is always a
no-op for backchannel buffers, so its removal here is safe.

The fore channel sends with MSG_SPLICE_PAGES, so TCP holds a
reference to the page behind head[0] until the peer acknowledges
the bytes. With MSG_SPLICE_PAGES on a backchannel send, a
disconnect would wake the callback task before that ACK arrives,
and call_encode() would rewrite rq_buffer while TCP still
references it. Let the caller choose the socket flags:
svc_tcp_sendto() keeps MSG_SPLICE_PAGES, and bc_send_request()
passes none, so TCP copies head[0] into the skb as
xprt_sock_sendmsg() does.

bc_sendto() stamps rq_xtime after taking xpt_mutex. svc_tcp_send()
takes a pointer to rq_xtime and stamps it at the same point.

After the change, a short or failed backchannel send closes the
transport, as a fore channel send does. bc_sendto() returns -EAGAIN
and leaves the connection open.

Closing the svc_xprt does not disconnect the backchannel rpc_xprt,
which keeps XPRT_CONNECTED until svc_delete_xprt() calls bc_close().
A Call retried in that window goes from call_connect() straight back
to call_transmit() and fails again, with no delay between attempts.
Failing the Call does not end the retries either. NFSD requeues a
failed Call at once until nfsd4_conn_lost() marks the callback
channel for update, and nothing calls nfsd4_conn_lost() before
svc_delete_xprt() does.

When the send fails this way, have bc_send_request() wait for write
space, as xs_nospace() does. The failed Call and any later Call on
the rpc_xprt then sleep until bc_close() wakes them, and
call_connect() ends each RPC_TASK_NOCONNECT Call with -ENOTCONN.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/svcsock.h |   3 +
 net/sunrpc/svcsock.c           | 190 ++++++++++++++++++++++++++++-------------
 net/sunrpc/xprtsock.c          |  73 +++++++---------
 3 files changed, 165 insertions(+), 101 deletions(-)

diff --git a/include/linux/sunrpc/svcsock.h b/include/linux/sunrpc/svcsock.h
index 7bb7781d038a..b6800708b157 100644
--- a/include/linux/sunrpc/svcsock.h
+++ b/include/linux/sunrpc/svcsock.h
@@ -61,6 +61,9 @@ static inline u32 svc_sock_final_rec(struct svc_sock *svsk)
  */
 int		svc_recv(struct svc_rqst *rqstp, long timeo);
 void		svc_send(struct svc_rqst *rqstp);
+int		svc_tcp_send(struct svc_xprt *xprt, struct xdr_buf *xdr,
+			     rpc_fraghdr marker, unsigned int msg_flags,
+			     ktime_t *xtime);
 int		svc_addsock(struct svc_serv *serv, struct net *net,
 			    const int fd, char *name_return, const size_t len,
 			    const struct cred *cred);
diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 4dcfeaedc18f..88a32c766784 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1319,61 +1319,56 @@ static int svc_tcp_recvfrom(struct svc_rqst *rqstp)
 #define SVC_TCP_MARKER_BVECS	1
 
 /*
- * MSG_SPLICE_PAGES is used exclusively to reduce the number of
- * copy operations in this path. Therefore the caller must ensure
- * that the pages backing rq_res are unchanging.
+ * The stream record marker is copied into a temporary page fragment
+ * buffer so that it can be included in @bvec. sk_frag_cache has no
+ * lock of its own; the caller serializes access to it.
  */
-static int svc_tcp_sendmsg(struct svc_sock *svsk, struct svc_rqst *rqstp,
-			   rpc_fraghdr marker, unsigned int count)
+static void *svc_tcp_set_marker(struct svc_sock *svsk, struct bio_vec *bvec,
+				rpc_fraghdr marker, gfp_t gfp)
 {
-	struct msghdr msg = {
-		.msg_flags	= MSG_SPLICE_PAGES,
-	};
 	void *buf;
-	int ret;
 
-	/* The stream record marker is copied into a temporary page
-	 * fragment buffer so that it can be included in rq_bvec.
-	 */
-	buf = page_frag_alloc(&svsk->sk_frag_cache, sizeof(marker),
-			      GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-	memcpy(buf, &marker, sizeof(marker));
-	bvec_set_virt(rqstp->rq_bvec, buf, sizeof(marker));
-
-	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, rqstp->rq_bvec,
-		      SVC_TCP_MARKER_BVECS + count,
-		      sizeof(marker) + rqstp->rq_res.len);
-	ret = sock_sendmsg(svsk->sk_sock, &msg);
-	page_frag_free(buf);
-	return ret;
+	buf = page_frag_alloc(&svsk->sk_frag_cache, sizeof(marker), gfp);
+	if (buf) {
+		memcpy(buf, &marker, sizeof(marker));
+		bvec_set_virt(bvec, buf, sizeof(marker));
+	}
+	return buf;
 }
 
-/**
- * svc_tcp_sendto - Send out a reply on a TCP socket
- * @rqstp: completed svc_rqst
- *
- * xpt_mutex ensures @rqstp's whole message is written to the socket
- * without interruption.
- *
- * Returns the number of bytes sent, or a negative errno.
+/*
+ * @bvec holds the record marker ahead of the @count entries describing
+ * the record. With MSG_SPLICE_PAGES, the caller must ensure that the
+ * pages backing the record are unchanging.
  */
-static int svc_tcp_sendto(struct svc_rqst *rqstp)
+static int svc_tcp_sendmsg(struct svc_sock *svsk, struct bio_vec *bvec,
+			   unsigned int count, size_t len,
+			   unsigned int msg_flags)
 {
-	struct svc_xprt *xprt = rqstp->rq_xprt;
-	struct svc_sock	*svsk = container_of(xprt, struct svc_sock, sk_xprt);
-	struct xdr_buf *xdr = &rqstp->rq_res;
-	rpc_fraghdr marker = cpu_to_be32(RPC_LAST_STREAM_FRAGMENT |
-					 (u32)xdr->len);
+	struct msghdr msg = {
+		.msg_flags	= msg_flags,
+	};
+
+	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec,
+		      SVC_TCP_MARKER_BVECS + count, sizeof(rpc_fraghdr) + len);
+	return sock_sendmsg(svsk->sk_sock, &msg);
+}
+
+/*
+ * @bvec has room for SVC_TCP_MARKER_BVECS + @nr entries. @rqstp is NULL
+ * for a backchannel Call, which skips the reply checks for TLS.
+ */
+static int svc_tcp_send_bvec(struct svc_sock *svsk, struct svc_rqst *rqstp,
+			     struct bio_vec *bvec, unsigned int nr,
+			     struct xdr_buf *xdr, rpc_fraghdr marker,
+			     unsigned int msg_flags, ktime_t *xtime)
+{
+	struct svc_xprt *xprt = &svsk->sk_xprt;
 	unsigned long xpt_flags;
 	int count, sent;
+	void *buf;
 
-	svc_sock_release_ctxt(xprt, rqstp->rq_xprt_ctxt);
-	rqstp->rq_xprt_ctxt = NULL;
-
-	BUILD_BUG_ON(SVC_TCP_MARKER_BVECS > RPCSVC_BVEC_HEADROOM);
-	count = svc_rqst_res_to_bvec(rqstp, SVC_TCP_MARKER_BVECS);
+	count = xdr_buf_to_bvec(bvec + SVC_TCP_MARKER_BVECS, nr, xdr);
 
 	mutex_lock(&xprt->xpt_mutex);
 	/* RFC 9289 Section 5.1.1: a plaintext reply does not go out once the
@@ -1385,20 +1380,36 @@ static int svc_tcp_sendto(struct svc_rqst *rqstp)
 	xpt_flags = READ_ONCE(xprt->xpt_flags);
 	if (xpt_flags & (BIT(XPT_DEAD) | BIT(XPT_CLOSE)))
 		goto out_notconn;
-	if (!test_bit(RQ_TLS_SESSION, &rqstp->rq_flags) &&
-	    (xpt_flags & BIT(XPT_TLS_SESSION) ||
-	     (xpt_flags & BIT(XPT_HANDSHAKE) &&
-	      !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))))
-		goto out_spurious;
-	/* Clear XPT_TLS_PROBE before sending a reply without STARTTLS. The
-	 * client can send plaintext Calls as soon as the reply arrives.
-	 */
-	if (test_bit(RQ_TLS_PROBE_RECV, &rqstp->rq_flags) &&
-	    !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))
-		clear_bit(XPT_TLS_PROBE, &xprt->xpt_flags);
+	if (rqstp) {
+		if (!test_bit(RQ_TLS_SESSION, &rqstp->rq_flags) &&
+		    (xpt_flags & BIT(XPT_TLS_SESSION) ||
+		     (xpt_flags & BIT(XPT_HANDSHAKE) &&
+		      !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))))
+			goto out_spurious;
+		/* Clear XPT_TLS_PROBE before sending a reply without
+		 * STARTTLS. The client can send plaintext Calls as soon
+		 * as the reply arrives.
+		 */
+		if (test_bit(RQ_TLS_PROBE_RECV, &rqstp->rq_flags) &&
+		    !test_bit(RQ_TLS_PROBE, &rqstp->rq_flags))
+			clear_bit(XPT_TLS_PROBE, &xprt->xpt_flags);
+	}
+	if (xtime)
+		*xtime = ktime_get();
 	sent = count;
-	if (count >= 0)
-		sent = svc_tcp_sendmsg(svsk, rqstp, marker, count);
+	if (count >= 0) {
+		buf = svc_tcp_set_marker(svsk, bvec, marker,
+					 rpc_task_gfp_mask());
+		/* svc_send() does not retry a reply that fails with -ENOMEM. */
+		if (!buf && !rqstp)
+			goto out_nomem;
+		sent = -ENOMEM;
+		if (buf) {
+			sent = svc_tcp_sendmsg(svsk, bvec, count, xdr->len,
+					       msg_flags);
+			page_frag_free(buf);
+		}
+	}
 	trace_svcsock_tcp_send(xprt, sent);
 	if (sent < 0 || sent != (xdr->len + sizeof(marker)))
 		goto out_close;
@@ -1413,6 +1424,10 @@ static int svc_tcp_sendto(struct svc_rqst *rqstp)
 	svc_xprt_deferred_close(xprt);
 	mutex_unlock(&xprt->xpt_mutex);
 	return -ENOTCONN;
+out_nomem:
+	/* Nothing reached the socket, so the record stream is intact. */
+	mutex_unlock(&xprt->xpt_mutex);
+	return -ENOMEM;
 out_close:
 	pr_notice("rpc-srv/tcp: %s: %s %d when sending %zu bytes - shutting down socket\n",
 		  xprt->xpt_server->sv_name,
@@ -1423,6 +1438,67 @@ static int svc_tcp_sendto(struct svc_rqst *rqstp)
 	return -EAGAIN;
 }
 
+/**
+ * svc_tcp_send - Send an RPC record on a TCP socket
+ * @xprt: the transport to send on
+ * @xdr: the XDR buffer to send
+ * @marker: RPC record marker
+ * @msg_flags: MSG_* flags for the socket write; with MSG_SPLICE_PAGES,
+ *	TCP references the pages behind @xdr until the peer acknowledges
+ *	them, so they stay unchanged until then
+ * @xtime: where to record the time of the socket write, or NULL
+ *
+ * The record is written whole; records from other senders on @xprt
+ * do not interleave with it.
+ *
+ * Context: Process context. May sleep.
+ * Return: the number of bytes sent, or a negative errno.
+ */
+int svc_tcp_send(struct svc_xprt *xprt, struct xdr_buf *xdr,
+		 rpc_fraghdr marker, unsigned int msg_flags, ktime_t *xtime)
+{
+	struct svc_sock *svsk = container_of(xprt, struct svc_sock, sk_xprt);
+	/* head, pages, and tail */
+	unsigned int nr = xdr_buf_pagecount(xdr) + 2;
+
+	/* The backchannel has no svc_rqst, so the bvec array is private
+	 * to each record rather than borrowed from rq_bvec.
+	 */
+	struct bio_vec *bvec __free(kfree) =
+		kmalloc_array(SVC_TCP_MARKER_BVECS + nr, sizeof(*bvec),
+			      rpc_task_gfp_mask());
+
+	if (!bvec)
+		return -ENOMEM;
+	return svc_tcp_send_bvec(svsk, NULL, bvec, nr, xdr, marker,
+				 msg_flags, xtime);
+}
+
+/**
+ * svc_tcp_sendto - Send out a reply on a TCP socket
+ * @rqstp: completed svc_rqst
+ *
+ * Returns the number of bytes sent, or a negative errno.
+ */
+static int svc_tcp_sendto(struct svc_rqst *rqstp)
+{
+	struct svc_xprt *xprt = rqstp->rq_xprt;
+	struct svc_sock *svsk = container_of(xprt, struct svc_sock, sk_xprt);
+	struct xdr_buf *xdr = &rqstp->rq_res;
+	rpc_fraghdr marker = cpu_to_be32(RPC_LAST_STREAM_FRAGMENT |
+					 (u32)xdr->len);
+
+	BUILD_BUG_ON(SVC_TCP_MARKER_BVECS > RPCSVC_BVEC_HEADROOM);
+
+	svc_sock_release_ctxt(xprt, rqstp->rq_xprt_ctxt);
+	rqstp->rq_xprt_ctxt = NULL;
+
+	return svc_tcp_send_bvec(svsk, rqstp, rqstp->rq_bvec,
+				 rqstp->rq_maxpages + RPCSVC_BVEC_HEADROOM -
+				 SVC_TCP_MARKER_BVECS,
+				 xdr, marker, MSG_SPLICE_PAGES, NULL);
+}
+
 static struct svc_xprt *svc_tcp_create(struct svc_serv *serv,
 				       struct net *net,
 				       struct sockaddr *sa, int salen,
diff --git a/net/sunrpc/xprtsock.c b/net/sunrpc/xprtsock.c
index 173e3b0fd7a3..0cc8a1f01fcc 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -3005,66 +3005,51 @@ static void bc_free(struct rpc_task *task)
 	free_page((unsigned long)buf);
 }
 
-static int bc_sendto(struct rpc_rqst *req)
+/*
+ * The svc_xprt is closing. NFSD requeues a Call that fails before
+ * svc_delete_xprt() runs, and the requeued Call fails the same way.
+ * Hold Calls on this rpc_xprt until bc_close() wakes them.
+ */
+static int bc_wait_for_close(struct rpc_xprt *xprt)
 {
-	struct xdr_buf *xdr = &req->rq_snd_buf;
-	struct sock_xprt *transport =
-			container_of(req->rq_xprt, struct sock_xprt, xprt);
-	struct msghdr msg = {
-		.msg_flags	= 0,
-	};
-	rpc_fraghdr marker = cpu_to_be32(RPC_LAST_STREAM_FRAGMENT |
-					 (u32)xdr->len);
-	unsigned int sent = 0;
-	int err;
+	int ret = -ENOTCONN;
 
-	req->rq_xtime = ktime_get();
-	err = xdr_alloc_bvec(xdr, rpc_task_gfp_mask());
-	if (err < 0)
-		return err;
-	err = xprt_sock_sendmsg(transport->sock, &msg, xdr, 0, marker, &sent);
-	xdr_free_bvec(xdr);
-	if (err < 0 || sent != (xdr->len + sizeof(marker)))
-		return -EAGAIN;
-	return sent;
+	/* A wait set after bc_close() holds Calls until they time out. */
+	spin_lock(&xprt->transport_lock);
+	if (xprt_connected(xprt)) {
+		xprt_wait_for_buffer_space(xprt);
+		ret = -EAGAIN;
+	}
+	spin_unlock(&xprt->transport_lock);
+	return ret;
 }
 
 /**
  * bc_send_request - Send a backchannel Call on a TCP socket
  * @req: rpc_rqst containing Call message to be sent
  *
- * xpt_mutex ensures @rqstp's whole message is written to the socket
- * without interruption.
- *
  * Return values:
  *   %0 if the message was sent successfully
- *   %ENOTCONN if the message was not sent
+ *   a negative errno if the message was not sent
  */
 static int bc_send_request(struct rpc_rqst *req)
 {
-	struct svc_xprt	*xprt;
-	int len;
+	struct xdr_buf *xdr = &req->rq_snd_buf;
+	struct svc_xprt *xprt = req->rq_xprt->bc_xprt;
+	rpc_fraghdr marker = cpu_to_be32(RPC_LAST_STREAM_FRAGMENT |
+					 (u32)xdr->len);
+	int ret;
 
 	/*
-	 * Get the server socket associated with this callback xprt
+	 * A retry re-encodes into rq_buffer as soon as the task wakes,
+	 * so TCP copies head[0] here rather than referencing it.
 	 */
-	xprt = req->rq_xprt->bc_xprt;
-
-	/*
-	 * Grab the mutex to serialize data as the connection is shared
-	 * with the fore channel
-	 */
-	mutex_lock(&xprt->xpt_mutex);
-	if (test_bit(XPT_DEAD, &xprt->xpt_flags))
-		len = -ENOTCONN;
-	else
-		len = bc_sendto(req);
-	mutex_unlock(&xprt->xpt_mutex);
-
-	if (len > 0)
-		len = 0;
-
-	return len;
+	ret = svc_tcp_send(xprt, xdr, marker, 0, &req->rq_xtime);
+	if (ret == -EAGAIN || ret == -ENOTCONN)
+		return bc_wait_for_close(req->rq_xprt);
+	if (ret < 0)
+		return ret;
+	return 0;
 }
 
 static void bc_close(struct rpc_xprt *xprt)

-- 
2.56.0

