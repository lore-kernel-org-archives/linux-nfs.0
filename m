Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829668;
	b=r2elaO6XrKMW7Nxk7/XO9QouDLQBgtcbqBYR9O3OwUkgMDrmf/rwwrlj1Jgyp+b7MhZL
	 Q6xSxlI/E2ngrsrJRvIzda5liIaGlnNIiYkaoLrozcpoXrfiUGJctpWul31gzfib9oYPP
	 xDKqTcIszbRt/BKZIPGvmv0enCpVJJlp42jewgSOreGAUC5CyxEY/avzwoArvCDtOc1uk
	 SWYEfrQPx7GOtVvXAZaJdn6bA6GFLhCRCZhU5nxPpfj8JXLs+WjhlB1Erw4r7H9XFbTd1
	 S222xgbhDEZbqBPaDcQwTJlQNYDkpTf9rnn8XSr3q8OP1e4UNYgOFnnbil7CovHQZ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829668;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HnuzJHJIOwN8wxawEh0tTM++EikqSr4CLNb98CnHecY=;
	b=s9UVClQeSre4Uj6tcC2kGHylw8CgN0zQkB3LFfO8wFvbZeD4Z2+NZhfzhGotzxMpb5yJ
	 Ffy1ywX7DZxV/jlYY9M4E+fFo8of+7sUNp2ezw6m/8PBOmg7TY5oga2Ylhuxqhwd9ad5D
	 9ch2GCV2CDhilLX3QdAXnZgVM6+MEGUbWKE7KnZjsOYC899evXWwoXwMnWXFyJw8yoo39
	 GqnuxQvZhJywlTYwOfXQVsBaH7ChIrCzJoI68fNlCZzD1vzeuC351DJZeq9Iu5SNyW/Lk
	 dTzVatGN9ZVfRehaNzy9FiwWxSDq8LpATikXb6oWZojIdTUxzIP6QG/oepIHc3SpmVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fol+2LwC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC250606A680
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 15:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fol+2LwC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357791F00A15;
	Wed,  9 Dec 2026 15:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829667;
	bh=HnuzJHJIOwN8wxawEh0tTM++EikqSr4CLNb98CnHecY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fol+2LwCOIliiTfHaz1e9H4YxJ99f85LjJMQi70D7TeQseQU4jYsjwF7PuOzP3o6e
	 9FhQdzWadNKrwN3XoKqE5UheMuqgcWf3xkFKUPHv2r/fBAxG/Ivztq7Sbk6AnHVeaK
	 ++N7c3VPRWRrz0WwvozZcifZzGalF6V3Aaj5Crehtu1e8BLmFTcxpC5Z/lNUAS30bR
	 vX3SgEGW80+g7sQ+TFJdea+DVcul3iqauB29TdtrILv4hQAPxJ62tnB6sS7ybenqcr
	 2qYJJqzJr5mo1KjqSeDihBVng5oa1LPQH61CJWPz+D92YwocUvAEyo6TZknVZ4GorJ
	 3VxDhUb2Xk5Nw==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 09 Dec 2026 10:20:57 -0500
Subject: [PATCH v4 1/3] SUNRPC: Send backchannel Calls through the server's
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
Message-Id: <20261209-svctcp-next-v4-1-0b62c56c01ef@kernel.org>
References: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
In-Reply-To: <20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=14990; i=cel@kernel.org;
 h=from:subject:message-id; bh=mZoWqSV6HJD09xdCvYC/fwoLlToo2BS10mqhqyQOvXY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGXHhj6kpIZirtD+Hl1f0PfdLNRbc/B+J5kenT
 2N5RftcBHeJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxlx4QAKCRAzarMzb2Z/
 l4+CD/0UBYMfUc8tZ8GaYWhKOyCAiRHO4Kg+X01ltKOvsP9Cs9sE04ZShQ92uNq05O4WXztXJcG
 V6yETw0xEbtQ0YvHES7sRXV8aL711uTndxM05D57IVfgv1JJkbgkdhjzk+OH/osfqA2UBApKFti
 9aLM3AAZ9nsX9WQuEJ7i2OpFeuxBb04171/JGbhzKqJgqGz2ExztkTZff8c0Sm+tsPxvjjTkZ56
 gTTSWteOHJmbI5Lo3ljL6NNANikJGHmWeMNYZHY8f54wYBWGwt/qoDSnoXqFgRjaqhRgm3w9/S/
 oUCdZOzGByIKvu/B/TfJBms6OCPcFxS8U3Bc2Q6dfKAR9L3rphVK7hDn0UkaUscfOeV89E0XHU4
 2OB9cS8n7ttyNATjxNqvZQ2loXE1g+aA5sROC5ubd4NsOOMd3/G0SXuS7biQh5fHAn2lbUlA/eL
 4550nW3H8M+e9I4oQi/so94X3bYwh7lZg/y08mpvi54hzgx2/J+Sc1PFZAKC9fCYryBwf5GF3og
 nRODwn2KYgdsp2bxcBJnEcTH3djKXHlZj0jyqZp4+QtAKFoSg+FcORQDHUc0ysXog4eqKRhtV7R
 Tcz53pkRe2SXrcxFQh+Gpj9erSD2hHWqzw208P2SSlwxLEXSb3gHrkQgMtyfMD6qdugkoiGOv3i
 TtdclsM9NnMWcYw==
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
Clear XPRT_CONNECTED in bc_send_request() when the send fails this
way, so call_connect() ends the RPC_TASK_NOCONNECT Call with -ENOTCONN.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/svcsock.h |   3 +
 net/sunrpc/svcsock.c           | 190 ++++++++++++++++++++++++++++-------------
 net/sunrpc/xprtsock.c          |  69 +++++----------
 3 files changed, 157 insertions(+), 105 deletions(-)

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
index 173e3b0fd7a3..91277d194e9a 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -3005,66 +3005,39 @@ static void bc_free(struct rpc_task *task)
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
+	if (ret == -EAGAIN || ret == -ENOTCONN) {
+		/*
+		 * The svc_xprt is closing, but XPRT_CONNECTED stays set until
+		 * svc_delete_xprt() calls bc_close(). Clear the bit here so
+		 * call_connect() fails the Call instead of resending it.
+		 */
+		xprt_disconnect_done(req->rq_xprt);
+		return -ENOTCONN;
+	}
+	if (ret < 0)
+		return ret;
+	return 0;
 }
 
 static void bc_close(struct rpc_xprt *xprt)

-- 
2.56.0

