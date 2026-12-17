Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467336;
	b=EIQxreMR8qsqNm9YW0iSMyPJiPC5n99QOMIXQWWClybHw6smRe8i8BDPUpogTpOJhRUb
	 7maL2nQp7nnhJQV0gyIQlOGiCy4Vll/QpFccoqi4038LF5sGNLf8Dnv/fjAl8lQdbuEHW
	 8HYypHRKHDE8hpijMKuMHGuWSRRwJLa/q4eZNAv1V0EGUSP9GFAxrGT9GwaTWOPJND9z7
	 M9GorM+jo4vheMNsNsyxDr1wxD5TTz+IBvZwhngpXWeu/K9IpSWJ5lLBmCcnw40wV/frO
	 P3+i6PsVipk1SyJ2bXdpU6HOvVbQhaWASfeGKhnuExTBjBF1Sy0u7Yx3X6kv0RbGMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XLu4RGkC9WQWzn7pnmYXJreISpL398nr/nzEPkSG++k=;
	b=xyeXriWVh9YWVGRN1ed/fI4Sb53/VYangcYyi2Eu+lEH1vESl0MpbUS15oH4qANEMYtd
	 u13wBUCFPjKf/UveJ4Ftnlmjb6/iOkT13D8Z9FKvUlDRjgS5YPyXLyq95MN5TsFi/9gT9
	 kfLAzef3Qf2QgBra8oRJp9qE/zTJrjWbje2MqX9tf2lWzjjEmMU8RA0jsXHMCH3JXmLqn
	 joklA9QMr4oiCz7VwR2bOhcgKX0BbGr7ISGz0chKOJjpGZ3VwTAQtU8OFMX2sng9Led3y
	 5B/kSQ2HZpbgX1BpaFJgAxHWB3QhOtXeghb0XI6t0DuivSvlr2SaLMjF1A804xGQHsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/jUIhId";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16C8606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 00:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/jUIhId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5553A1F00936;
	Thu, 17 Dec 2026 00:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467335;
	bh=XLu4RGkC9WQWzn7pnmYXJreISpL398nr/nzEPkSG++k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q/jUIhIdgx1ngCDe3SF1+Dnu+TmJFMoYhpQwhIvJOwk6R5ykbtA0WZhp1toqmfeq1
	 +EiRDuPjdIBR9QyQWEZ75iKcwCkg1k/BSz5BJEfRc04mxEgFg0ieZtAtH0XxqDh1VY
	 O9ssF+N+JE5kawzEoFmdN3vpSkAOaM5k7kR6piDybTfXMY2Wt7dzvrJh1i3RZiEXXU
	 XwY03IKiqpCVFGFWIZ0kcGu7MIWaDm0IrO9cj/EYGISYSUDrV3QoQQaos+mdFZB7a2
	 aiHWpzklW2KGH4O4q2KPKqjmCqtvpmqMjv0VEMMaPZnsAG7EqSnqK2Q0fpSfqjz2ks
	 eaixcPU6MA8DA==
Date: Wed, 16 Dec 2026 19:28:54 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>, linux-nfs@vger.kernel.org
Subject: [PATCH v2] SUNRPC: Splice a request's pages into the TCP socket
Message-ID: <ayMsxsKtSsjA2quQ@kernel.org>
References: <20261113001611.90519-1-snitzer@kernel.org>
 <20261113001611.90519-3-snitzer@kernel.org>
 <ea496fb4-06a8-4ac4-a174-8c2d612704ca@app.fastmail.com>
 <avfKhr21mjJVNFR7@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <avfKhr21mjJVNFR7@kernel.org>

xprt_sock_sendmsg() sends a request's page array to the socket as a
bvec, and tcp_sendmsg_locked() copies every byte of it into the
socket's skbs under the socket lock.  For an NFS WRITE that is the
whole payload, copied by rpciod one request at a time a transport: at
1 MiB a WRITE it comes to about 3 GB/s a connection, and on a client
with 24 connections to a server whose storage takes more, it is the
ceiling of the rate, with 18% of the client's 48 CPUs in memcpy under
tcp_sendmsg_locked().

Until commit 0472e4766049 ("SUNRPC: Convert socket page send code to
use iov_iter()") the client sent the pages with kernel_sendpage(), so
the socket held them and copied nothing.  Send them with
MSG_SPLICE_PAGES, as the server's svc_tcp_sendmsg() has since
commit 5df5dd03a8f7 ("sunrpc: Use sendmsg(MSG_SPLICE_PAGES) rather then
sendpage"), and the socket holds them again.  Only the page array is
spliced: the head and the tail are kvecs over the request's buffer,
memory the socket may not hold a reference to, and are copied as
before.

A request's pages are the caller's until the reply, so a first
transmission is safe to splice.  A retransmission is not: the reply to
the first transmission may complete the call and release the pages to
be rewritten while the socket still holds them for the second, the
corruption that commit a6b31d18b02f ("SUNRPC: Fix a data corruption
issue when retransmitting RPC calls") found with kernel_sendpage().  So
a retransmission is copied, as it was then, and only the TCP transport
asks for the splice: UDP and AF_LOCAL copy as before.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 net/sunrpc/socklib.c  | 17 +++++++++++++----
 net/sunrpc/xprtsock.c |  7 +++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

v2: removed or reduced code comments based on Anna's feedback

diff --git a/net/sunrpc/socklib.c b/net/sunrpc/socklib.c
index d8d8842c7de5c..72bbe7263a703 100644
--- a/net/sunrpc/socklib.c
+++ b/net/sunrpc/socklib.c
@@ -173,11 +173,17 @@ static int xprt_send_kvec(struct socket *sock, struct msghdr *msg,
 }
 
 static int xprt_send_pagedata(struct socket *sock, struct msghdr *msg,
-			      struct xdr_buf *xdr, size_t base)
+			      struct xdr_buf *xdr, size_t base,
+			      unsigned int splice)
 {
+	int ret;
+
 	iov_iter_bvec(&msg->msg_iter, ITER_SOURCE, xdr->bvec, xdr_buf_pagecount(xdr),
 		      xdr->page_len + xdr->page_base);
-	return xprt_sendmsg(sock, msg, base + xdr->page_base);
+	msg->msg_flags |= splice;
+	ret = xprt_sendmsg(sock, msg, base + xdr->page_base);
+	msg->msg_flags &= ~MSG_SPLICE_PAGES;
+	return ret;
 }
 
 /* Common case:
@@ -221,6 +227,7 @@ int xprt_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 {
 	unsigned int rmsize = marker ? sizeof(marker) : 0;
 	unsigned int remainder = rmsize + xdr->len - base;
+	unsigned int splice = msg->msg_flags & MSG_SPLICE_PAGES;
 	unsigned int want;
 	int err = 0;
 
@@ -229,6 +236,7 @@ int xprt_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	if (unlikely(!sock))
 		return -ENOTSOCK;
 
+	msg->msg_flags &= ~MSG_SPLICE_PAGES;
 	msg->msg_flags |= MSG_MORE;
 	want = xdr->head[0].iov_len + rmsize;
 	if (base < want) {
@@ -256,7 +264,7 @@ int xprt_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 		remainder -= len;
 		if (remainder == 0)
 			msg->msg_flags &= ~MSG_MORE;
-		err = xprt_send_pagedata(sock, msg, xdr, base);
+		err = xprt_send_pagedata(sock, msg, xdr, base, splice);
 		if (remainder == 0 || err != len)
 			goto out;
 		*sent_p += err;
@@ -266,10 +274,11 @@ int xprt_sock_sendmsg(struct socket *sock, struct msghdr *msg,
 	}
 
 	if (base >= xdr->tail[0].iov_len)
-		return 0;
+		goto out;
 	msg->msg_flags &= ~MSG_MORE;
 	err = xprt_send_kvec(sock, msg, &xdr->tail[0], base);
 out:
+	msg->msg_flags |= splice;
 	if (err > 0) {
 		*sent_p += err;
 		err = 0;
diff --git a/net/sunrpc/xprtsock.c b/net/sunrpc/xprtsock.c
index 392ee46a17440..6a55b35ad9f33 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -1217,6 +1217,13 @@ static int xs_tcp_send_request(struct rpc_rqst *req)
 
 	xs_set_srcport(transport, transport->sock);
 
+	/* A retransmission is copied: the reply to the first transmission
+	 * may complete the call and release the pages while the socket
+	 * still holds them.
+	 */
+	if (!RPC_WAS_SENT(req->rq_task))
+		msg.msg_flags |= MSG_SPLICE_PAGES;
+
 	/* Continue transmitting the packet/record. We must be careful
 	 * to cope with writespace callbacks arriving _after_ we have
 	 * called sendmsg(). */
-- 
2.52.0

