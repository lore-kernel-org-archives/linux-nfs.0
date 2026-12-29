Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516861;
	b=X2Mnm97a7EzFdqTXp1tB9gLahzNc/Jr2k/ppgBzqOsTuoFtsvLvFwHeGGSK9tBFJab2T
	 y33DXPrNUrXsDoZ5JXLKC9yKiDnfcjVpF4cCPSuJbM57UhCU5dQCTWHyDSsyANh0SHLtN
	 x/UDgPrBpNx3wdFsxYvwrQv4Vr7AM4oaZPsktAfI6XR13EoNaV5Qx4ytQD3/Ai38vUDwa
	 fvQ4vmguXlMr0lhdNxLcKjfnY2TiEXnMxIpQP+w+qowQgY21PEgVci9M1Q4KYJ/lHuUgW
	 Dee8fJTJB21PU69TRJdhj2cYKvoAU6u+r1yd0iTJiIWW7+h0eX8gsZbMAqskzLKGLJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516861;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=2dNdWRl3zQxbRTUmd/G2VNRJRnDC1IZ31mjnSbvYmB8=;
	b=09Y4o+OKl61R6mk5yBsuxP3TeRkY7ZcweNiMn/z13D3yAtC631jkJjZuvL+xgHnsB0Hm
	 Jt+BL8M8dkWDBUVsETY3hkaRIoiNK2BeimjtUVo7OUHtIawqzjwYWn2mhRH8Vg9eqp3z4
	 pKc/VgegGxO7mvdQnUHpHKmANHfp1FO51sGWFCBV1xOBHI8PJuQx9GO7we3hpSbpryfeY
	 Dkcu3JC7TeTyvivl5qDyeG5PK9qk9aedCP5qIjUXECp2QUtODI8Gg689QHT25Vxvxyuhj
	 C7iwj4CJA2CUGPNVvKVhgUNhUuJfxYALXFuGAMnKuiKwp8TwmJPyagtY8nTGDTzjWBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnsV1rTP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F595606A31F;
	Tue, 29 Dec 2026 04:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnsV1rTP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798516861;
	b=ErLXx+F2uHn1/s0Z20b/kZsFMMjGCecXVg+PXy4fIMajQSgV4VNuHASlF+QOhIXsYxZv
	 dgAKyJEVQPmn7Fgc+Sb6rRDB8HHqfMtzAThfwe2ARXiIeroA+gO0h7QdbhpKAX9r6Ys9C
	 E4klHBu0kGhTxfrxcQCOufH7tago3Dssj/U31B6kugVNyq7OILfgMPqPe0QwF+pxWL9ku
	 AUKwqSN/raSy0Gf4ZiOvS+ZFzOkW05x5TuwEl/pTH+as7vj8aXhr9vjWvnpgoY7jkY19j
	 zZ7Q1UGRz11b0tjeiuN40Ezx2zRVWu8iqqE7anuv5rRpCITSnjm7ioO4g6B/ChjOACA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798516861;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=2dNdWRl3zQxbRTUmd/G2VNRJRnDC1IZ31mjnSbvYmB8=;
	b=NjssPIdVq1zgUubEiBiaCmVDFmuV92ToEtJI2+4Q2Xdtj9qz/5O9Ezyhf2TkqvBr+5CH
	 XEUQLwT+Msh9qFDv8eOY40nasNcA6ZUIcysaiokr2cVmYMdByHeuxLGtZP0mhPScFYZkS
	 wWFAZCwA/MuQ2NZfhUsfipyHv4AGk2VfSIijBLi+5uY28Ak4DuXVgfwvP1DGVb/JhGPNA
	 1jfQHzFaffdpsDwRfZ97CpB2YIISywAbQCCfbnwHLTYGetJyoBbuh9MIYok/NIACgBTeD
	 tb9Yx2MVFHpNR79FxLWVDbM3mtKpOxkgdrirUxkbkrbRKfXQAOIa4qRCjML1M9Iex7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2794F1F000D9;
	Tue, 29 Dec 2026 04:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798516860;
	bh=2dNdWRl3zQxbRTUmd/G2VNRJRnDC1IZ31mjnSbvYmB8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EnsV1rTPz0dM6Cg12dLH6FXWDf4m9Frt++TA0Q1090L9nOlEu5bB9Wr4+7F9M/vQW
	 D7A5oWB3JNuwVHDKBuD6iyfDpRq3+hr04yLcxuJNMP77GG7Ypu1yqo2OS1esGMVW7f
	 GSDC53JUF1IP2fCee8SFwoWgjeWvHuh6B7/9pt3BHyFmnL1k3kRr54iZbQNDQ7hNux
	 J1iWDVr28lTqJBKoAeE5bBzYDQu35s4Nl5tVUUh91GacIw6rZuvsddikUXd/D+f98Z
	 u11R87FJTscZVnlPXPpK59NaY/p1rYGjsizhScYYvV3LJDh3SegEOxAC7hhIREciJd
	 SmU6nKb3zcoMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CD0C5853E;
	Tue, 29 Dec 2026 04:00:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 11:56:54 +0800
Subject: [PATCH v2] SUNRPC: protect svcsock socket callbacks with RCU
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <179851685818.406.5988451803327213506.sunrpc-svcsock-rcu-v2@b4>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798516858; l=10614;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=xc3sTIX0woc18hCHO2xYqoJU3MjnXRHliDskEGLrd4w=;
 b=mIEkjssgOi766Ht+4u4wPSca7bZ4eqMQGWe8TamVtIH8AMB6rzxWZAo60wnAEkaoMLvLzktrO
 AQ4b78qkfT3AW0yIrNc8ULRb38jmk0WeYZHELgvlBDpYnqm+KJJ3UZA
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

svc_sock_detach() restores the original socket callbacks and clears
sk->sk_user_data under lock_sock(sk), assuming this prevents callbacks
from accessing the struct svc_sock before svc_sock_free() frees it.

However, three callback paths run without holding lock_sock(sk):
- __udp_enqueue_schedule_skb() invokes sk->sk_data_ready() in softirq
  context without lock_sock() or bh_lock_sock(),
- tcp_child_process() invokes parent->sk_data_ready() on a listening
  TCP socket without locking the parent socket, and
- sock_wfree() invokes sk->sk_write_space() without lock_sock().

As a result, svc_data_ready(), svc_tcp_listen_data_ready(), and
svc_write_space() can dereference svsk concurrently with
svc_sock_detach() and svc_sock_free(). Found by static analysis and
reproduced in a KVM guest over loopback using NFSD netlink listener
churn:

  BUG: KASAN: slab-use-after-free in svc_data_ready+0xe8/0x3c0
  Read of size 8 at addr ffff88800b9fc038 by task svcsock_uaf_qa/117
  Call Trace:
   <IRQ>
   svc_data_ready+0xe8/0x3c0
   __udp_enqueue_schedule_skb+0x9a7/0x12d0
   udp_queue_rcv_one_skb+0x6cd/0xc50
   ...
  Freed by task 108:
   kfree+0x303/0x530
   svc_xprt_free+0x216/0x420
   svc_xprt_destroy_all+0x1c5/0x400
   nfsd_nl_listener_set_doit+0x5c1/0x3680

Protect sk->sk_user_data with RCU instead of adding a lock to the
receive path:
- Read sk->sk_user_data via rcu_dereference_sk_user_data() under
  rcu_read_lock() in svc_data_ready(), svc_write_space(),
  svc_tcp_listen_data_ready(), and svc_tcp_state_change() (so all
  readers follow the same protocol and the wmb()/rmb() pair can be
  removed), keeping each callback's existing call order intact.
- Publish and clear sk->sk_user_data with rcu_assign_sk_user_data()
  after svc_xprt_init() in svc_udp_init()/svc_tcp_init(), in
  svc_tcp_accept(), and in svc_sock_detach().
- Free struct svc_sock with kfree_rcu() in svc_sock_free().
- Call synchronize_rcu() in svc_destroy() before freeing serv and
  serv->sv_pools so an in-flight svc_udp_has_wspace() that passed the
  XPT_BUSY check in svc_xprt_ready() just before teardown cannot read
  serv->sv_max_mesg after svc_destroy() frees serv.

Once svc_delete_xprt() starts teardown, XPT_BUSY stays set permanently
so svc_xprt_enqueue() and svc_xprt_deferred_close() return early;
struct socket (sock_free_inode) and struct net are already RCU-freed,
and cleanup_sunrpc() already calls rcu_barrier().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Switch from sk_callback_lock to RCU (rcu_dereference_sk_user_data /
  rcu_assign_sk_user_data / kfree_rcu) per Chuck Lever's suggestion to
  avoid rwlock overhead on the TCP receive path and preserve callback
  ordering (notably sk_owspace() before svc_xprt_enqueue() in
  svc_write_space()).
- Add synchronize_rcu() in svc_destroy() before freeing serv/sv_pools
  to guard svc_udp_has_wspace() reading serv->sv_max_mesg during RCU
  grace periods.
- Drop svc_tcp_state_change() from the list of unlocked callers in the
  commit message (all TCP sk_state_change callers hold the socket lock).
- Update Fixes tag to 1da177e4c3f4 ("Linux-2.6.12-rc2") and document
  how the issue was discovered.

Link to v1: https://lore.kernel.org/r/179845953719.383.14510169410070925043.sunrpc-svcsock-callback-lock-v1@b4
 include/linux/sunrpc/svcsock.h |  2 +
 net/sunrpc/svc.c               |  1 +
 net/sunrpc/svcsock.c           | 74 +++++++++++++++++-----------------
 3 files changed, 40 insertions(+), 37 deletions(-)

diff --git a/include/linux/sunrpc/svcsock.h b/include/linux/sunrpc/svcsock.h
index 372a008..1dda087 100644
--- a/include/linux/sunrpc/svcsock.h
+++ b/include/linux/sunrpc/svcsock.h
@@ -43,6 +43,8 @@ struct svc_sock {
 
 	struct completion	sk_handshake_done;
 
+	struct rcu_head		sk_rcu;
+
 	/* received data */
 	unsigned long		sk_maxpages;
 	struct page *		sk_pages[] __counted_by(sk_maxpages);
diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index f4ec419..ae23fb6 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -549,6 +549,7 @@ svc_destroy(struct svc_serv **servp)
 	if (serv->sv_is_pooled)
 		svc_pool_map_put();
 
+	synchronize_rcu();
 	kfree(serv->sv_pools);
 	kfree(serv);
 }
diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 5744235..a89c42a 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -345,20 +345,20 @@ static void svc_sock_secure_port(struct svc_rqst *rqstp)
  */
 static void svc_data_ready(struct sock *sk)
 {
-	struct svc_sock	*svsk = (struct svc_sock *)sk->sk_user_data;
+	struct svc_sock *svsk;
 
 	trace_sk_data_ready(sk);
 
+	rcu_read_lock();
+	svsk = rcu_dereference_sk_user_data(sk);
 	if (svsk) {
-		/* Refer to svc_setup_socket() for details. */
-		rmb();
 		svsk->sk_odata(sk);
 		trace_svcsock_data_ready(&svsk->sk_xprt, 0);
-		if (test_bit(XPT_HANDSHAKE, &svsk->sk_xprt.xpt_flags))
-			return;
-		if (!test_and_set_bit(XPT_DATA, &svsk->sk_xprt.xpt_flags))
+		if (!test_bit(XPT_HANDSHAKE, &svsk->sk_xprt.xpt_flags) &&
+		    !test_and_set_bit(XPT_DATA, &svsk->sk_xprt.xpt_flags))
 			svc_xprt_enqueue(&svsk->sk_xprt);
 	}
+	rcu_read_unlock();
 }
 
 /*
@@ -366,15 +366,16 @@ static void svc_data_ready(struct sock *sk)
  */
 static void svc_write_space(struct sock *sk)
 {
-	struct svc_sock	*svsk = (struct svc_sock *)(sk->sk_user_data);
+	struct svc_sock *svsk;
 
+	rcu_read_lock();
+	svsk = rcu_dereference_sk_user_data(sk);
 	if (svsk) {
-		/* Refer to svc_setup_socket() for details. */
-		rmb();
 		trace_svcsock_write_space(&svsk->sk_xprt, 0);
 		svsk->sk_owspace(sk);
 		svc_xprt_enqueue(&svsk->sk_xprt);
 	}
+	rcu_read_unlock();
 }
 
 static int svc_tcp_has_wspace(struct svc_xprt *xprt)
@@ -775,8 +776,9 @@ static void svc_udp_init(struct svc_sock *svsk, struct svc_serv *serv)
 	svc_xprt_init(sock_net(svsk->sk_sock->sk), &svc_udp_class,
 		      &svsk->sk_xprt, serv);
 	clear_bit(XPT_CACHE_AUTH, &svsk->sk_xprt.xpt_flags);
-	svsk->sk_sk->sk_data_ready = svc_data_ready;
-	svsk->sk_sk->sk_write_space = svc_write_space;
+	WRITE_ONCE(svsk->sk_sk->sk_data_ready, svc_data_ready);
+	WRITE_ONCE(svsk->sk_sk->sk_write_space, svc_write_space);
+	rcu_assign_sk_user_data(svsk->sk_sk, svsk);
 
 	/* initialise setting must have enough space to
 	 * receive and respond to one request.
@@ -808,7 +810,7 @@ static void svc_udp_init(struct svc_sock *svsk, struct svc_serv *serv)
  */
 static void svc_tcp_listen_data_ready(struct sock *sk)
 {
-	struct svc_sock	*svsk = (struct svc_sock *)sk->sk_user_data;
+	struct svc_sock *svsk;
 
 	trace_sk_data_ready(sk);
 
@@ -823,16 +825,17 @@ static void svc_tcp_listen_data_ready(struct sock *sk)
 	 * In case of 2, we should ignore it silently and DO NOT
 	 * dereference svsk.
 	 */
-	if (sk->sk_state != TCP_LISTEN)
+	if (READ_ONCE(sk->sk_state) != TCP_LISTEN)
 		return;
 
+	rcu_read_lock();
+	svsk = rcu_dereference_sk_user_data(sk);
 	if (svsk) {
-		/* Refer to svc_setup_socket() for details. */
-		rmb();
 		svsk->sk_odata(sk);
 		set_bit(XPT_CONN, &svsk->sk_xprt.xpt_flags);
 		svc_xprt_enqueue(&svsk->sk_xprt);
 	}
+	rcu_read_unlock();
 }
 
 /*
@@ -840,16 +843,17 @@ static void svc_tcp_listen_data_ready(struct sock *sk)
  */
 static void svc_tcp_state_change(struct sock *sk)
 {
-	struct svc_sock	*svsk = (struct svc_sock *)sk->sk_user_data;
+	struct svc_sock *svsk;
 
+	rcu_read_lock();
+	svsk = rcu_dereference_sk_user_data(sk);
 	if (svsk) {
-		/* Refer to svc_setup_socket() for details. */
-		rmb();
 		svsk->sk_ostate(sk);
 		trace_svcsock_tcp_state(&svsk->sk_xprt, svsk->sk_sock);
 		if (sk->sk_state != TCP_ESTABLISHED)
 			svc_xprt_deferred_close(&svsk->sk_xprt);
 	}
+	rcu_read_unlock();
 }
 
 /*
@@ -889,9 +893,10 @@ static struct svc_xprt *svc_tcp_accept(struct svc_xprt *xprt)
 	slen = err;
 
 	/* Reset the inherited callbacks before calling svc_setup_socket */
-	newsock->sk->sk_state_change = svsk->sk_ostate;
-	newsock->sk->sk_data_ready = svsk->sk_odata;
-	newsock->sk->sk_write_space = svsk->sk_owspace;
+	WRITE_ONCE(newsock->sk->sk_state_change, svsk->sk_ostate);
+	WRITE_ONCE(newsock->sk->sk_data_ready, svsk->sk_odata);
+	WRITE_ONCE(newsock->sk->sk_write_space, svsk->sk_owspace);
+	rcu_assign_sk_user_data(newsock->sk, NULL);
 
 	/* make sure that a write doesn't block forever when
 	 * low on memory
@@ -1422,12 +1427,14 @@ static void svc_tcp_init(struct svc_sock *svsk, struct svc_serv *serv)
 		strcpy(svsk->sk_xprt.xpt_remotebuf, "listener");
 		set_bit(XPT_LISTENER, &svsk->sk_xprt.xpt_flags);
 		set_bit(XPT_RPCB_UNREG, &svsk->sk_xprt.xpt_flags);
-		sk->sk_data_ready = svc_tcp_listen_data_ready;
+		WRITE_ONCE(sk->sk_data_ready, svc_tcp_listen_data_ready);
+		rcu_assign_sk_user_data(sk, svsk);
 		set_bit(XPT_CONN, &svsk->sk_xprt.xpt_flags);
 	} else {
-		sk->sk_state_change = svc_tcp_state_change;
-		sk->sk_data_ready = svc_data_ready;
-		sk->sk_write_space = svc_write_space;
+		WRITE_ONCE(sk->sk_state_change, svc_tcp_state_change);
+		WRITE_ONCE(sk->sk_data_ready, svc_data_ready);
+		WRITE_ONCE(sk->sk_write_space, svc_write_space);
+		rcu_assign_sk_user_data(sk, svsk);
 
 		svsk->sk_marker = xdr_zero;
 		svsk->sk_tcplen = 0;
@@ -1528,13 +1535,6 @@ static struct svc_sock *svc_setup_socket(struct svc_serv *serv,
 	svsk->sk_ostate = inet->sk_state_change;
 	svsk->sk_odata = inet->sk_data_ready;
 	svsk->sk_owspace = inet->sk_write_space;
-	/*
-	 * This barrier is necessary in order to prevent race condition
-	 * with svc_data_ready(), svc_tcp_listen_data_ready(), and others
-	 * when calling callbacks above.
-	 */
-	wmb();
-	inet->sk_user_data = svsk;
 
 	/* Initialize the socket */
 	if (sock->type == SOCK_DGRAM)
@@ -1697,10 +1697,10 @@ static void svc_sock_detach(struct svc_xprt *xprt)
 
 	/* put back the old socket callbacks */
 	lock_sock(sk);
-	sk->sk_state_change = svsk->sk_ostate;
-	sk->sk_data_ready = svsk->sk_odata;
-	sk->sk_write_space = svsk->sk_owspace;
-	sk->sk_user_data = NULL;
+	WRITE_ONCE(sk->sk_state_change, svsk->sk_ostate);
+	WRITE_ONCE(sk->sk_data_ready, svsk->sk_odata);
+	WRITE_ONCE(sk->sk_write_space, svsk->sk_owspace);
+	rcu_assign_sk_user_data(sk, NULL);
 	release_sock(sk);
 }
 
@@ -1739,5 +1739,5 @@ static void svc_sock_free(struct svc_xprt *xprt)
 
 	page_frag_cache_drain(&svsk->sk_frag_cache);
 	kfree(svsk->sk_bvec);
-	kfree(svsk);
+	kfree_rcu(svsk, sk_rcu);
 }


