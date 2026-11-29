Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982416;
	b=Ut5B+DyVhjU0uI65NrAweuB0RMrZ50NtWCcS2FkEe0ZO6aIOdyZMUJhQKB1K1ny5enMZ
	 wWzSOEWazoozF9PaGU9DUdm8Orjm9BqcpqMijyoSgZyqziRjr814Mfy/Ch7xGKAY/HZ2w
	 LTtNbA3WpmE66xfzNDyuzy2LrPYE6Wt+HIUWkbJC7ErBgzi9kAaMt/Dz21HV4U9/YhTO2
	 8mtM+EQgP3ADuIsGjdndxsO9ww+k6eyVqeXZPMdGk8WCOgxqCVbahrLQ9m0u3KA15QF31
	 ibCzpoPdALwy3KLoYMwQw9Z6zGgBq39EM7VJqIlFh+b4stnE6+8qMERWYwGUisOmTKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982416;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e3BEbyrljbIEfU8699xlsrkzU30qNxYNjBlBgUnPabs=;
	b=LmC1x+xR5NKCjkd/j9d35csklu+/CsC7LrX1Gk2AFRWtSUVr0IbaHFcd27EO62vR43jE
	 r1LyLVW2GNZQcA6lt8qML66h304m0pjmBpVHZWufRiLE9Y6vCIg3tY+qzwlKgClvzIl5E
	 NSDbYuKRkvz00bgD7xm8Tv+MOIS/WLme8g8911D4dsfv6EbJUR3d++mLEEO+TJb7D08Kc
	 9QnBabqORZeE6o6vMNUrBzbyM2P2W1L9v2gSAXzj9S/vTsGdatwBmaM8CgRj5hDiNhPxC
	 353P+5EUDPran1eK5mFZ8Y5QdxeDtFxERhXRzE5fnckS5KTGhmsH6k6t+r8orRafjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW2qyKzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552DB606A327
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 20:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IW2qyKzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2D31F0089A
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 20:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795982415;
	bh=e3BEbyrljbIEfU8699xlsrkzU30qNxYNjBlBgUnPabs=;
	h=From:To:Subject:Date;
	b=IW2qyKzZyDVh64WCllADXg89gpFy04CtaBt3ytph5gLonMXOb3yNjMII9ovrvJRH3
	 aJHbHUxlb3T3iC0/9KbCRi4azzGEEWIyeIA5HXlXbiFtMKzypvcqH4HfArW4/cE5Ab
	 kszj8uTk13RqNgZoNDIZiunpAhBabDH0VFScmzz6A5Z7mtEoNtosYpR2DnaAsaAdhQ
	 XdKi9eJe1v5tSRUqIvpqfBzXU8jeXCTWgu3KjmUJmVHgIE8n7hI/nHzrWPet6o5tlX
	 4xjmB0GM50SEf5BhO9JxCcZHBykgYa1hchXktRM6kx09S/OytKW+9e43aIVSZgeMxG
	 as1IA6pHdSjsg==
From: Trond Myklebust <trondmy@kernel.org>
To: linux-nfs@vger.kernel.org
Subject: [PATCH] SUNRPC: Handle short record fragments
Date: Sun, 29 Nov 2026 14:57:54 -0500
Message-ID: <a97be83ec302f2aada93d7a13fdaa69ea3f65bac.1795980518.git.trond.myklebust@hammerspace.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Trond Myklebust <trond.myklebust@hammerspace.com>

At the start of each record, xs_read_stream() reads the record marker
together with the XID and the call direction, 12 bytes in one go. That
assumes that the first fragment of every record carries at least 8
bytes. RFC 5531, Section 11 allows a fragment to carry anywhere from 0
to 2^31 - 1 bytes. If a record starts with a shorter fragment, or is
empty, the client consumes the next record marker as if it were part of
the RPC header.

Keep the 12-byte read, but parse what it returns instead of assuming its
layout. When a fragment turns out to be shorter than 8 bytes, the bytes
read past its end are the next record marker, possibly followed by more
fragment data or by further short fragments. Move them into place as the
next record marker and as the continuation of the XID and call
direction. Reads made while the header is still incomplete are sized and
parsed the same way. A record that ends before its XID and call
direction are complete cannot be an RPC message, so it is dropped
without losing framing. The common case still takes a single 12-byte
read per record.

recv.copied now counts the XID and call direction as soon as they are
consumed. xs_read_header() copies them from transport->recv into a
receive buffer that holds nothing beyond them yet, and the checks for a
receive buffer that was reset during a partial read only fire once data
past the header has been delivered.

Group the XID and call direction with struct_group() so that
FORTIFY_SOURCE sees the bounds of the copies into and out of them.

Fixes: 277e4ab7d530 ("SUNRPC: Simplify TCP receive code by switching to using iterators")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Trond Myklebust <trond.myklebust@hammerspace.com>
---
 include/linux/sunrpc/xprtsock.h |  10 ++-
 net/sunrpc/xprtsock.c           | 139 +++++++++++++++++++++++++-------
 2 files changed, 117 insertions(+), 32 deletions(-)

diff --git a/include/linux/sunrpc/xprtsock.h b/include/linux/sunrpc/xprtsock.h
index 700a1e6c047c..4d5fc2827d9d 100644
--- a/include/linux/sunrpc/xprtsock.h
+++ b/include/linux/sunrpc/xprtsock.h
@@ -31,9 +31,13 @@ struct sock_xprt {
 	 */
 	struct {
 		struct {
-			__be32	fraghdr,
-				xid,
-				calldir;
+			__be32	fraghdr;
+
+			/* the RPC message's XID and call direction */
+			struct_group(rpchdr,
+				__be32	xid;
+				__be32	calldir;
+			);
 		} __attribute__((packed));
 
 		u32		offset,
diff --git a/net/sunrpc/xprtsock.c b/net/sunrpc/xprtsock.c
index 173e3b0fd7a3..534b15d4c04a 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -545,20 +545,24 @@ xs_read_xdr_buf(struct socket *sock, struct msghdr *msg, int flags,
 	goto out;
 }
 
-static void
-xs_read_header(struct sock_xprt *transport, struct xdr_buf *buf)
+/* Every RPC message starts with its XID and call direction */
+#define XS_RPC_HDRLEN sizeof_field(struct sock_xprt, recv.rpchdr)
+
+/*
+ * xs_read_stream() has already consumed the XID and call direction into
+ * transport->recv. Copy them to the front of @buf until data that follows
+ * them has been received. Repeating the copy is harmless, and it fills in
+ * a buffer that was reset after only these bytes had been delivered.
+ */
+static void xs_read_header(struct sock_xprt *transport, struct xdr_buf *buf)
 {
-	if (!transport->recv.copied) {
-		if (buf->head[0].iov_len >= transport->recv.offset)
-			memcpy(buf->head[0].iov_base,
-					&transport->recv.xid,
-					transport->recv.offset);
-		transport->recv.copied = transport->recv.offset;
-	}
+	if (transport->recv.copied == XS_RPC_HDRLEN &&
+	    buf->head[0].iov_len >= XS_RPC_HDRLEN)
+		memcpy(buf->head[0].iov_base, &transport->recv.rpchdr,
+		       XS_RPC_HDRLEN);
 }
 
-static bool
-xs_read_stream_request_done(struct sock_xprt *transport)
+static bool xs_read_stream_request_done(struct sock_xprt *transport)
 {
 	return transport->recv.fraghdr & cpu_to_be32(RPC_LAST_STREAM_FRAGMENT);
 }
@@ -610,17 +614,9 @@ xs_read_stream_request(struct sock_xprt *transport, struct msghdr *msg,
 	return ret < 0 ? ret : read;
 }
 
-static size_t
-xs_read_stream_headersize(bool isfrag)
-{
-	if (isfrag)
-		return sizeof(__be32);
-	return 3 * sizeof(__be32);
-}
-
-static ssize_t
-xs_read_stream_header(struct sock_xprt *transport, struct msghdr *msg,
-		int flags, size_t want, size_t seek)
+static ssize_t xs_read_stream_header(struct sock_xprt *transport,
+				     struct msghdr *msg, int flags, size_t want,
+				     size_t seek)
 {
 	struct kvec kvec = {
 		.iov_base = &transport->recv.fraghdr,
@@ -629,9 +625,86 @@ xs_read_stream_header(struct sock_xprt *transport, struct msghdr *msg,
 	return xs_read_kvec(transport->sock, msg, flags, &kvec, want, seek);
 }
 
+/*
+ * Parse @n bytes that were read while the XID and call direction of the
+ * current record were still incomplete. RFC 5531, Section 11 allows a
+ * record fragment to carry anywhere from zero to 2^31 - 1 bytes, so these
+ * bytes may also contain further record markers, and even the end of a
+ * record too short to be an RPC message. Such a record is dropped.
+ *
+ * xs_read_stream_rpchdr() never reads more than the rest of one record
+ * marker plus the rest of the XID and call direction, so they can only
+ * be completed by the last of the @n bytes.
+ */
+static void xs_parse_stream_rpchdr(struct sock_xprt *transport, const u8 *p,
+				   size_t n)
+{
+	const size_t fraglen = sizeof(transport->recv.fraghdr);
+	u8 *fraghdr = (u8 *)&transport->recv.fraghdr;
+	u8 *rpchdr = (u8 *)&transport->recv.rpchdr;
+	size_t k;
+
+	while (n) {
+		if (transport->recv.len == 0) {
+			k = min_t(size_t, n, fraglen - transport->recv.offset);
+			memcpy(fraghdr + transport->recv.offset, p, k);
+			transport->recv.offset += k;
+			p += k;
+			n -= k;
+			if (transport->recv.offset < fraglen)
+				return;
+			transport->recv.len =
+				be32_to_cpu(transport->recv.fraghdr) &
+				RPC_FRAGMENT_SIZE_MASK;
+			transport->recv.offset = 0;
+		}
+
+		k = min_t(size_t, n,
+			  transport->recv.len - transport->recv.offset);
+		memcpy(rpchdr + transport->recv.copied, p, k);
+		transport->recv.offset += k;
+		transport->recv.copied += k;
+		p += k;
+		n -= k;
+		if (transport->recv.offset < transport->recv.len ||
+		    transport->recv.copied == XS_RPC_HDRLEN)
+			return;
+
+		/* This fragment ended before the XID and call direction did */
+		if (xs_read_stream_request_done(transport))
+			transport->recv.copied = 0;
+		transport->recv.offset = 0;
+		transport->recv.len = 0;
+	}
+}
+
+/*
+ * Read the rest of the current record's XID and call direction, along with
+ * the rest of the record marker if that is incomplete. Normally the
+ * fragment is long enough, so a new record needs just one 12-byte read.
+ */
+static ssize_t xs_read_stream_rpchdr(struct sock_xprt *transport,
+				     struct msghdr *msg, int flags)
+{
+	u8 buf[sizeof(transport->recv.fraghdr) + XS_RPC_HDRLEN];
+	struct kvec kvec = {
+		.iov_base = buf,
+		.iov_len = XS_RPC_HDRLEN - transport->recv.copied,
+	};
+	ssize_t ret;
+
+	if (transport->recv.len == 0)
+		kvec.iov_len += sizeof(transport->recv.fraghdr) -
+				transport->recv.offset;
+	ret = xs_read_kvec(transport->sock, msg, flags, &kvec, kvec.iov_len, 0);
+	if (ret > 0)
+		xs_parse_stream_rpchdr(transport, buf, ret);
+	return ret;
+}
+
 #if defined(CONFIG_SUNRPC_BACKCHANNEL)
-static ssize_t
-xs_read_stream_call(struct sock_xprt *transport, struct msghdr *msg, int flags)
+static ssize_t xs_read_stream_call(struct sock_xprt *transport,
+				   struct msghdr *msg, int flags)
 {
 	struct rpc_xprt *xprt = &transport->xprt;
 	struct rpc_rqst *req;
@@ -647,7 +720,7 @@ xs_read_stream_call(struct sock_xprt *transport, struct msghdr *msg, int flags)
 		printk(KERN_WARNING "Callback slot table overflowed\n");
 		return -ESHUTDOWN;
 	}
-	if (transport->recv.copied && !req->rq_private_buf.len)
+	if (transport->recv.copied > XS_RPC_HDRLEN && !req->rq_private_buf.len)
 		return -ESHUTDOWN;
 
 	ret = xs_read_stream_request(transport, msg, flags, req);
@@ -676,7 +749,8 @@ xs_read_stream_reply(struct sock_xprt *transport, struct msghdr *msg, int flags)
 	/* Look up and lock the request corresponding to the given XID */
 	spin_lock(&xprt->queue_lock);
 	req = xprt_lookup_rqst(xprt, transport->recv.xid);
-	if (!req || (transport->recv.copied && !req->rq_private_buf.len)) {
+	if (!req || (transport->recv.copied > XS_RPC_HDRLEN &&
+		     !req->rq_private_buf.len)) {
 		msg->msg_flags |= MSG_TRUNC;
 		goto out;
 	}
@@ -703,10 +777,17 @@ xs_read_stream(struct sock_xprt *transport, int flags)
 	size_t want, read = 0;
 	ssize_t ret = 0;
 
-	if (transport->recv.len == 0) {
-		want = xs_read_stream_headersize(transport->recv.copied != 0);
+	if (transport->recv.copied < XS_RPC_HDRLEN) {
+		ret = xs_read_stream_rpchdr(transport, &msg, flags);
+		if (ret <= 0)
+			goto out_err;
+		if (transport->recv.copied < XS_RPC_HDRLEN)
+			return ret;
+		read = ret;
+	} else if (transport->recv.len == 0) {
+		want = sizeof(transport->recv.fraghdr);
 		ret = xs_read_stream_header(transport, &msg, flags, want,
-				transport->recv.offset);
+					    transport->recv.offset);
 		if (ret <= 0)
 			goto out_err;
 		transport->recv.offset = ret;
-- 
2.56.1

