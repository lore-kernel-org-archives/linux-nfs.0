Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752341;
	b=wr0m1ofLvisSvouBxvwKQwY9/3ZFWXdN0fhJE7jIJ5lQFQhCM7ZKoTG4VUzQ1A+YGbau
	 /SNK1CsGFSEdyCWbhNQnPCw6IbkZuI0EQGmm7fNnYBWloXqyRtH6XczEVgL3QISguENqz
	 4wYV/SpjKLr50BXCaPq5xkw11rNn5aNqVDWYoHQEyX/1qRdZPtcSuodnfiafgvYEybNuo
	 jvoPp79twE21bDRB1DjH3OUfWtviYs6k6ZGlNyWwoawWNL+0RomHG5zWM1/DKJu4d7R0o
	 9QrRbdIMxV5f420cmyzf6hV0qwm2WrBhQueai/5TuPArXjuegl8QUuRW9keEXeOVmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752341;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9wkzSEiWNhtYY6W6kMudSokIlxcCAXR5SOR8LxUqiYI=;
	b=IAkl+0GCkAan3vu9AwngEd+R/YZJAkbo710y7zBBb2OcW1C7OEaCCoAqfDIkVmRRMxZB
	 JXN3kxgW3ThE5bOg2QLMSbLhLI4NkXIAPvw8oueDarFNqSXYK9au/886IK2zvk8qhk4xs
	 KXd0ZAGGUrM2DkvYhhtU8HHWeMlS4o68U+YidETjxFmWdvtLYKTy79v55Kgxu00xTbpWJ
	 c3DfhFFPGTLiQ+00uVzkRvjmcsB1BSJHyLHxV0pFALCRrf36S83IUL22CrreJWOyqiEnR
	 wAUjSwQcmJUmzUIfgZYRUWIRkAP3vg7gwehnVSsjUTY+Eu3IQVnd5ZJP8WFXmBlH64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/oEW2V3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC14606A697;
	Thu, 31 Dec 2026 21:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/oEW2V3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5821A1F000CA;
	Thu, 31 Dec 2026 21:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752341;
	bh=9wkzSEiWNhtYY6W6kMudSokIlxcCAXR5SOR8LxUqiYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a/oEW2V3NwfKCYR8BcLrqIF2E3ubq42BHuMaoDTO6dER5iIjOEiLbQuYQm+qKFHEw
	 3mWFBNA7dSLGTYLHSbjh47TsrPeh4dNU9GEhLAzl5X5Xe98vchsz7czAvmGLeHfte4
	 1BfKT6ZcQbVcnB0gN2x5zc8jRgzfw664ll3C/7vERMIDNmPeUvkoDBuP2QIfXB3cZm
	 wLImmQDLbiSCymLNzcpMNyBLB6dA0KsxkU1xL15Dw1+RSaHozWmx03phG6DPm1zHCu
	 UA2Y9WR9t0aeBnap9DI3PdYmS20dSnOT229WE362lP8iV0hkJ473nQY00+VA7uz+kj
	 XS0KOS0iKtJ0Q==
From: Chuck Lever <cel@kernel.org>
Date: Thu, 31 Dec 2026 16:25:31 -0500
Subject: [PATCH v3 2/2] SUNRPC: Protect svcsock socket callbacks with RCU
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
Message-Id: <20261231-intake-v3-2-c2bdf11f6013@kernel.org>
References: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
In-Reply-To: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Bin Luo <luob87709@gmail.com>
Cc: NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 linux-nfs@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=9272; i=cel@kernel.org;
 h=from:subject:message-id; bh=wlhXdnwbUKBewAo1mlpX4fAeQ3vMmNDTejO/NMUas18=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNshRrsgCan89G+IURlnlv2s/f+GgfT9K4ACW2
 1PIdy+5lRuJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazbIUQAKCRAzarMzb2Z/
 l878D/9r85k1Y/hVbhVNHS4wjnn0qBWx/vsqGWGivxoXSEKSFbxX484dCVII/Spr+8SbW1eIm1G
 Xh+k94OJjORHKGX4mnnbKNU/5Pd7Yl7Y8ohFoz3oDfDevHcVeeX2Rat/+GMxaEoyBKaZ9dIb3OW
 8/uEvyrYLbcLPiquj6e0RhCbkJGG+t6TQYttewNI0OQ0DsfFgEktoFgtBin40aRdRH9F0970M2H
 A0Tw+cxaFPV5Xu0ySjRQ8pOjwM1gpKvgv3h2rexUUacp4hUsMyrPyHBpxVK6KGmZrqKTveQx5/n
 YSaLXI3mCggMWn9sMRVhE5Ji/n32XtEzY4d7DK02M364Hjiyv91iIHjGAwnYGmzdN26WVH3ytTy
 NM++8Fk/PJfLz3EulVSeZMNRNHWXaLTFxcmI3DUsVyu4jEpR8dyKhoIM98XTcFq0e4Oz+J7YMcQ
 /YOmHsyAOAWVFRzsa8rvnXtkAg8b2R14o1wsCIocb5H3E91sKANakpBDP2gML8fMVrd7Au4XAYg
 S5oI3/knqskVPqFWWoazXG5czmw5xJFS1wr/IpA6gOjqZEhYDZ/15mzd1/+BkQoNsprFJqSrU0X
 +zQOV0xwIH+212Fw3mFaZR+XaRU5eWftkBpHLuUDNEp8Ln4nZB0R5Tr2hOTONvmZ29qBqbRfXft
 9dNGn+6QxJGSY9A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svc_sock_detach() restores the socket's original callbacks and
clears sk_user_data under lock_sock(). Some callers invoke those
callbacks without lock_sock(). For example,
__udp_enqueue_schedule_skb() calls sk_data_ready() in softirq
context, tcp_child_process() calls sk_data_ready() on a listener
without locking the listener, and sock_wfree() calls
sk_write_space(). svc_data_ready(), svc_tcp_listen_data_ready(), and
svc_write_space() can therefore still be using the svc_sock when
svc_sock_free() frees it.

TCP invokes the callbacks of a connected socket with the socket lock
held, so lock_sock() in svc_sock_detach() excludes those calls. A
connected TCP socket is not affected.

Bin Luo reproduced the use-after-free in a KVM guest over loopback
by adding and removing NFSD listeners through netlink:

  BUG: KASAN: slab-use-after-free in svc_data_ready+0xe8/0x3c0
  Call Trace:
   <IRQ>
   svc_data_ready+0xe8/0x3c0
   __udp_enqueue_schedule_skb+0x9a7/0x12d0
   udp_queue_rcv_one_skb+0x6cd/0xc50
  Freed by task 108:
   kfree+0x303/0x530
   svc_xprt_free+0x216/0x420
   svc_xprt_destroy_all+0x1c5/0x400
   nfsd_nl_listener_set_doit+0x5c1/0x3680

Read sk_user_data under rcu_read_lock() in the four socket
callbacks, and publish the svc_sock with rcu_assign_sk_user_data().
Call synchronize_rcu() after clearing sk_user_data when detaching a
UDP socket or a TCP listener, so that no callback is still using the
svc_sock, the svc_serv, or a svc_pool when svc_delete_xprt()
continues. The RCU primitives replace the wmb()/rmb() pair.

After the change, closing a UDP socket or a TCP listener waits for
one grace period. Closing a TCP connection does not wait.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Co-developed-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svcsock.c | 96 +++++++++++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 42 deletions(-)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 48c4c0ad720e..fd98f057fa63 100644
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
@@ -782,8 +783,8 @@ static void svc_udp_init(struct svc_sock *svsk, struct svc_serv *serv)
 	svc_xprt_init(sock_net(svsk->sk_sock->sk), &svc_udp_class,
 		      &svsk->sk_xprt, serv);
 	clear_bit(XPT_CACHE_AUTH, &svsk->sk_xprt.xpt_flags);
-	svsk->sk_sk->sk_data_ready = svc_data_ready;
-	svsk->sk_sk->sk_write_space = svc_write_space;
+	WRITE_ONCE(svsk->sk_sk->sk_data_ready, svc_data_ready);
+	WRITE_ONCE(svsk->sk_sk->sk_write_space, svc_write_space);
 
 	/* initialise setting must have enough space to
 	 * receive and respond to one request.
@@ -815,7 +816,7 @@ static void svc_udp_init(struct svc_sock *svsk, struct svc_serv *serv)
  */
 static void svc_tcp_listen_data_ready(struct sock *sk)
 {
-	struct svc_sock	*svsk = (struct svc_sock *)sk->sk_user_data;
+	struct svc_sock *svsk;
 
 	trace_sk_data_ready(sk);
 
@@ -830,16 +831,17 @@ static void svc_tcp_listen_data_ready(struct sock *sk)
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
@@ -847,16 +849,17 @@ static void svc_tcp_listen_data_ready(struct sock *sk)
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
@@ -896,9 +899,9 @@ static struct svc_xprt *svc_tcp_accept(struct svc_xprt *xprt)
 	slen = err;
 
 	/* Reset the inherited callbacks before calling svc_setup_socket */
-	newsock->sk->sk_state_change = svsk->sk_ostate;
-	newsock->sk->sk_data_ready = svsk->sk_odata;
-	newsock->sk->sk_write_space = svsk->sk_owspace;
+	WRITE_ONCE(newsock->sk->sk_state_change, svsk->sk_ostate);
+	WRITE_ONCE(newsock->sk->sk_data_ready, svsk->sk_odata);
+	WRITE_ONCE(newsock->sk->sk_write_space, svsk->sk_owspace);
 
 	/* make sure that a write doesn't block forever when
 	 * low on memory
@@ -1492,12 +1495,12 @@ static void svc_tcp_init(struct svc_sock *svsk, struct svc_serv *serv)
 		strcpy(svsk->sk_xprt.xpt_remotebuf, "listener");
 		set_bit(XPT_LISTENER, &svsk->sk_xprt.xpt_flags);
 		set_bit(XPT_RPCB_UNREG, &svsk->sk_xprt.xpt_flags);
-		sk->sk_data_ready = svc_tcp_listen_data_ready;
+		WRITE_ONCE(sk->sk_data_ready, svc_tcp_listen_data_ready);
 		set_bit(XPT_CONN, &svsk->sk_xprt.xpt_flags);
 	} else {
-		sk->sk_state_change = svc_tcp_state_change;
-		sk->sk_data_ready = svc_data_ready;
-		sk->sk_write_space = svc_write_space;
+		WRITE_ONCE(sk->sk_state_change, svc_tcp_state_change);
+		WRITE_ONCE(sk->sk_data_ready, svc_data_ready);
+		WRITE_ONCE(sk->sk_write_space, svc_write_space);
 
 		svsk->sk_marker = xdr_zero;
 		svsk->sk_tcplen = 0;
@@ -1598,13 +1601,7 @@ static struct svc_sock *svc_setup_socket(struct svc_serv *serv,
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
+	rcu_assign_sk_user_data(inet, svsk);
 
 	/* Initialize the socket */
 	if (sock->type == SOCK_DGRAM)
@@ -1761,6 +1758,19 @@ static struct svc_xprt *svc_create_socket(struct svc_serv *serv,
 	return ERR_PTR(error);
 }
 
+static void svc_sock_reset_callbacks(struct svc_sock *svsk)
+{
+	struct sock *sk = svsk->sk_sk;
+
+	/* put back the old socket callbacks */
+	lock_sock(sk);
+	WRITE_ONCE(sk->sk_state_change, svsk->sk_ostate);
+	WRITE_ONCE(sk->sk_data_ready, svsk->sk_odata);
+	WRITE_ONCE(sk->sk_write_space, svsk->sk_owspace);
+	rcu_assign_sk_user_data(sk, NULL);
+	release_sock(sk);
+}
+
 /*
  * Detach the svc_sock from the socket so that no
  * more callbacks occur.
@@ -1768,15 +1778,10 @@ static struct svc_xprt *svc_create_socket(struct svc_serv *serv,
 static void svc_sock_detach(struct svc_xprt *xprt)
 {
 	struct svc_sock *svsk = container_of(xprt, struct svc_sock, sk_xprt);
-	struct sock *sk = svsk->sk_sk;
 
-	/* put back the old socket callbacks */
-	lock_sock(sk);
-	sk->sk_state_change = svsk->sk_ostate;
-	sk->sk_data_ready = svsk->sk_odata;
-	sk->sk_write_space = svsk->sk_owspace;
-	sk->sk_user_data = NULL;
-	release_sock(sk);
+	svc_sock_reset_callbacks(svsk);
+	/* Wait for callbacks that have already loaded sk_user_data. */
+	synchronize_rcu();
 }
 
 /*
@@ -1788,9 +1793,16 @@ static void svc_tcp_sock_detach(struct svc_xprt *xprt)
 
 	tls_handshake_close(svsk->sk_sock);
 
-	svc_sock_detach(xprt);
+	svc_sock_reset_callbacks(svsk);
 
-	if (!test_bit(XPT_LISTENER, &xprt->xpt_flags)) {
+	if (test_bit(XPT_LISTENER, &xprt->xpt_flags)) {
+		/*
+		 * tcp_child_process() invokes a listener's sk_data_ready
+		 * without the listener's socket lock, so lock_sock() does
+		 * not exclude that call.
+		 */
+		synchronize_rcu();
+	} else {
 		svc_tcp_clear_pages(svsk);
 		kernel_sock_shutdown(svsk->sk_sock, SHUT_RDWR);
 	}

-- 
2.56.1

