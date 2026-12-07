Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681187;
	b=TkGD6gS37YpwbEp3qQNSKp2RJZKr25NGVkH6E20dEYvVWVanMi1iyJzKnKYjY1QThRPR
	 gb7/eGI737Tly3WdsxeKj+myIKYes5mfg6dVNLORvdsQYtEA5YhUZENReu9Qi1wkhVDS4
	 gszhKdrUBocFvpyM5H2rwpOXTt94ckVGiBxfFufFxDEGoRHceywe/5ILScnOrKo0CpqwG
	 NjSMh77UpyESituCNIxnpsBOCEwhuv1onQengu5mdLj+qmh3mgPmEV5mAIA6AwDHMflr2
	 ftn9BJbvO3uNZcfk/CpagFWy01X5+YXvf8oFiXX8q5OMH4ceRMbgVZpCNHdW3nksszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681187;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fSSOUX1iRi+JKcE5ebvS8kVFmAag/HdTUcNCqmFb6MI=;
	b=gxqLzMC44BAbustymDU042S/l4QxMEjsCZdV0Kw+om4m5AbQAgs6Asjyq6j5fathcips
	 O3MuNkIrJWXBTnp4oxhKRTnyzlBnjTc7Ycv5f9GcFEeCTgh7DHc19FKrDPj6yTLCW+Yat
	 3kNvceVXwEBq/MpY6nOP6oHf+ToWhvDWOEPIEMrgylCT5/pcZgybXF6NqZ6aqs/HA7aQP
	 qDgbn8Zg9dDSHJCQBWHJkhH788/Vi0LOXOBPAmU+DTnWrF8Kc6rWYQ3/AAH+NKevkVZo6
	 ozxGVBmAt18ytFLVYKYlEcPT4jZ5pu7rHtRdPjhYv7i5qIubIfNfC/us83px4+uQcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3t1kEtN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764FF606A336
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 22:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3t1kEtN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5367B1F0093B;
	Mon,  7 Dec 2026 22:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681187;
	bh=fSSOUX1iRi+JKcE5ebvS8kVFmAag/HdTUcNCqmFb6MI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C3t1kEtNrCFALT+So/Eytm0wHHp5lAyjgr0ReUBki1haZciWlIPknr0nhhgfGjB7p
	 FRt/AjXQXmz2EyUzIBrv40wEFJ6JwrPzaGxiArKj6TpHTTEfb7maIaXnMbLFv2/Sts
	 MpHVTD4kIWAyvJMeRhH8ZLbxyKTCHqu9WyPbB3mIUGcGnaoGWBFOtyasRFq/A71TwU
	 r5S8MZYnkC0jnANIIbQJu5kZacVWgjJ+BDCJFHa3xxMRqs7q57sG9QG95oina9r6hs
	 7RwtFe0zO1KErWhiqPWiAnPGZVBw1y+2xCAZjvV3AIIvvuYwyGclkWW86t2Y6r0cIV
	 BGRJYRaENTQSg==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 07 Dec 2026 17:06:15 -0500
Subject: [PATCH v3 1/3] SUNRPC: Send backchannel Calls through the server's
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
Message-Id: <20261207-svctcp-next-v3-1-9782b891082c@kernel.org>
References: <20261207-svctcp-next-v3-0-9782b891082c@kernel.org>
In-Reply-To: <20261207-svctcp-next-v3-0-9782b891082c@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=14250; i=cel@kernel.org;
 h=from:subject:message-id; bh=LF56cxNdFORoqJVcMnNt0CwnTWSMLiEVoP314pqL/s0=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrFy3gk34LH4tigHPfnW7LRsH45G222TXftt9Vr
 FDGgbJpcD2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxct4AAKCRAzarMzb2Z/
 l4IvD/9us+pL9aJJbu4xOAVHhJC1gq50+0H206fZah0NVj0tKTEkvH90VZ2hmSdIp+zwkmsMZe3
 66Wg450mWoqp/7Q7w9axurSotPZwsttaYZtekN3HiYIxm4b+APBPd+Z5+uo26XpumrvMxAlLF5y
 nyLHcW6idzA1S6wdMmNagIML+GhLQkxXqh2i3wD/UNEVNa3E531CNHZmjcKpRak27CYX3/1eu4K
 GrzQKYZwBajZUn8j9/pTdnp0Lfc+AJidgNCSc7NQO7UVXQVq7NTxfxn4YeBkPxzDjVdElp8xddl
 88svFktPIWXSAGJeqHmJamkfZTFT8Jk80Nf+UnJWFmON06nfIGpwawWlTk9XwcBq4Oo5bVztPru
 KP8UaiTcDbmQD/JRDqTmkTaSY8hT1lf9NMyxOT4gfZEO42qRdigkRzr7QnTYpzNJ0Z+19rZAi0a
 3+DC7uVyfUfYW5T9N9Ipgem5ZDU1n8gkYThtKL12vBC4bcXiyP+0rgJ4mOf/rkNlBzASAYblqIX
 Q6REErRvV+CZk6WaxGM3Wj4Dy/Lsx6AR6+QMozzn5oiLYOvojZxLbhJCNYlJVhCX7QH50Y+eua5
 CNKXHq0AWB5xa7lo+lLJehF54Or71+v/SIL/EFZ87tWhNOw4tCS4zrW84hwj2eS3Naz1RARNa+6
 J1b5s0z5Hfb19Jw==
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
the connection open for call_bc_transmit_status() to retry. A reply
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

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/svcsock.h |   3 +
 net/sunrpc/svcsock.c           | 190 ++++++++++++++++++++++++++++-------------
 net/sunrpc/xprtsock.c          |  60 +++----------
 3 files changed, 148 insertions(+), 105 deletions(-)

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
index 173e3b0fd7a3..40df0be02bae 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -3005,66 +3005,30 @@ static void bc_free(struct rpc_task *task)
 	free_page((unsigned long)buf);
 }
 
-static int bc_sendto(struct rpc_rqst *req)
-{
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
-
-	req->rq_xtime = ktime_get();
-	err = xdr_alloc_bvec(xdr, rpc_task_gfp_mask());
-	if (err < 0)
-		return err;
-	err = xprt_sock_sendmsg(transport->sock, &msg, xdr, 0, marker, &sent);
-	xdr_free_bvec(xdr);
-	if (err < 0 || sent != (xdr->len + sizeof(marker)))
-		return -EAGAIN;
-	return sent;
-}
-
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
+	if (ret < 0)
+		return ret;
+	return 0;
 }
 
 static void bc_close(struct rpc_xprt *xprt)

-- 
2.56.0

