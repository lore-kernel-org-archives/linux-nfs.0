Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000506;
	b=fV7FLgXxZqiwIiXUx/zsirlv6hP3vCT9XW2v0s9ikvr3RJlHzWmoKA/hTFqHLlXDj9Wb
	 VqyusL2fT16+VY1QUdGMy4YyfrURdoYxcaY44t+1RoYxhrnYbK4akmE6o2iKEVkg4C4Lj
	 9DYKRy5XiZ9Jy/88nN51a0nsULgCw/e1w+LFHOlg8PKNGk+7ZvepnMBGhLHIhXHvRhhK8
	 T86+Exox1PYLai0177jUJNoCkiPLibO55XW0lzoHcXl654ZoOpU/sqJfslVyfHMLBAVEh
	 2HpEDYwTRFse/PVByOrQPpYjUt4W4tfBQ0vW5BWrCdkfnuiDKPrtuTCmEt8et9qjliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000506;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KAwLIG5kYcVz2HnCFzdHY23noGKo0UVj9lIrwStYk3U=;
	b=n/QJZtVO73fFWgDbydZ7nGd/3mD+KUc7uhBFGDmLocezWqx9YWM65wl1RmvvY/DDjdaC
	 KU9swz0Q+fS+Avti0BPKC4RD7LcsAO9hWcsgih7m5eNSrA4kwJ/nQzEFMxZB5ARmVPt03
	 bpwY44ShBUZ2VLmBEAbhtSJNk9ZX0XkhU3oi4TDGH8iSO8vjAzIX+BdngHRCot0+7ZGrD
	 07Lf6QUmGqqgyzd7TYMfFS9hpF5U0SA0u1PuIns8l8vY1C8t+j/JFrQ1gHAxnbqsCw0SC
	 6q12wvQvm8Ep9o1Y05cxU+Cl1IterZviOlJeRBZf1ZE5xdrl3XlIqJZHqK/MSXjyMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ruxe82m0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60AF606A33F;
	Fri, 11 Dec 2026 14:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ruxe82m0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046081F0156B;
	Fri, 11 Dec 2026 14:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000506;
	bh=KAwLIG5kYcVz2HnCFzdHY23noGKo0UVj9lIrwStYk3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ruxe82m0B+ULnZgXGZZ5zjXoOEw/WrIINrUTE5oqaup0bvlbCcs+cZiQwFm6NiD5c
	 PY0dcIfsi/4prgVCN3dy6oae1TPRH7OSgyB8uNJx30AsNEv2+ygPrgQL64qiyS/+Wd
	 kf0xph4VohMsqKl5QPMYGs4goXDDTMWw4JzWbhqUQz64jgvFyiZ+LzodfIfHq50b9Y
	 ENw2n1STcmd0nbtSFE/liyCb2Crpdm4psPUvtl+0UGAR34M+Ex2w9LSP0TJYCpxQ5m
	 OhFUilUDG7EKmrGjiE6LNOKkEe1TTFCNjdmDORw0cnmjcvAgV6Ck2i5OkqbD73aLCj
	 +fkR2q/9ZkhOw==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 11 Dec 2026 09:48:05 -0500
Subject: [PATCH net-next v4 04/10] handshake: Add a session-tags argument
 to the TLS done callback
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
Message-Id: <20261211-tls-session-tags-v4-4-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
To: Donald Hunter <donald.hunter@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Sabrina Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org, 
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=6425; i=cel@kernel.org;
 h=from:subject:message-id; bh=D7lg0uXEmGJ0Bjws+udfFbNj6fZ94HvrdHd02GTHBXA=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrHA0rt8K+sOhvfxAIZhtcSZV+biVEsfA/snwHe
 V2RlD8Go1iJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxwNKwAKCRAzarMzb2Z/
 l+9SEACXaPYxbC+BLzUJ5hvcLrHRvOn1AhrrF1ioIwrq+CeTxYnfdOlu0fW6uqjpmGgpRmsqv5q
 OeXa72slHUtzTFZFW+4wO50boFuQuuJKevnvLUoTKFaFL3gWq1NfDUpA5R3TVOs+1C1xSaPn9XQ
 EH0h7y7Bp+Axl/rg2h3vIUG2X1b1kzhUOnXQjbm1Xstfqs2NarrkQbOBQNrRQN49RF8LATpuavZ
 Cipu6APWuBcH5sYT59nD1cEKu4Blar2GIaGC6fsrib/NIh6KAl7bQ2U7rWBREZyMSfOf0gfOb+y
 G45o4qEwuq4AMC9KEucuYlcnZe3txZAUdvNh2QyFlzsmNgkuxgVmjdgnRVHBPgws9M1US0I7OE2
 wF707v3p4EfRBy4C76opW/UVgkmBSSc2m7KQped4E4Va8wxMGDqiFTfjVIUNHU7bZfYPGfNdvtJ
 QoXev+IOgrJv90ClfdjiylH8qsHcyBIREILPe8SdVnah0RxGhAJiueXZMnHC4ae0CzZ9k2Ppj0y
 EwhHTIGeWSw5lBXqRN8zKEKz81flIdYlPKq+djcJINX9kWCAW+i2Mi++mBNO0g3YvfJx9CBrz1c
 zbPuAL9PIowPxAun/sVI/1ovMGJoPbgb/gqb5aOHfIEUSO2fszdR78ABfT6GRb16HpVS6ytLEk1
 qUf9VGGzVpNk/Cg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Session tags arriving in the DONE downcall have to reach handshake
consumers for authorization decisions. The completion callback is
the only path to a consumer, so carrying the tags there requires a
new argument on tls_done_func_t. That signature change ripples
through every existing TLS handshake consumer in the tree.

Add the @tags parameter ahead of the functional change. No consumer
reads it yet and the handshake core passes NULL, so behavior is
unchanged. Isolating the mechanical signature churn confines the
tag-collection patch that follows to the handshake core.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 Documentation/networking/tls-handshake.rst |  3 ++-
 drivers/nvme/host/tcp.c                    |  3 ++-
 drivers/nvme/target/tcp.c                  |  3 ++-
 include/net/handshake.h                    | 16 +++++++++++++++-
 net/handshake/tlshd.c                      |  5 +++--
 net/sunrpc/svcsock.c                       |  4 +++-
 net/sunrpc/xprtsock.c                      |  4 +++-
 7 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/Documentation/networking/tls-handshake.rst b/Documentation/networking/tls-handshake.rst
index 4f7bc1087df9..7e9f4bd659b4 100644
--- a/Documentation/networking/tls-handshake.rst
+++ b/Documentation/networking/tls-handshake.rst
@@ -169,7 +169,8 @@ The synopsis of this function is:
 .. code-block:: c
 
   typedef void	(*tls_done_func_t)(void *data, int status,
-                                   key_serial_t peerid);
+                                   key_serial_t peerid,
+                                   const struct stringset *tags);
 
 The consumer provides a cookie in the @ta_data field of the
 tls_handshake_args structure that is returned in the @data parameter of
diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7a..479639b404f7 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2022,7 +2022,8 @@ static void nvme_tcp_set_queue_io_cpu(struct nvme_tcp_queue *queue)
 		qid, queue->io_cpu);
 }
 
-static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid)
+static void nvme_tcp_tls_done(void *data, int status, key_serial_t pskid,
+			      const struct stringset *tags)
 {
 	struct nvme_tcp_queue *queue = data;
 	struct nvme_tcp_ctrl *ctrl = queue->ctrl;
diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index cfc0e462d81f..28f01a7cdd0c 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -1892,7 +1892,8 @@ static int nvmet_tcp_tls_key_lookup(struct nvmet_tcp_queue *queue,
 }
 
 static void nvmet_tcp_tls_handshake_done(void *data, int status,
-					 key_serial_t peerid)
+					 key_serial_t peerid,
+					 const struct stringset *tags)
 {
 	struct nvmet_tcp_queue *queue = data;
 
diff --git a/include/net/handshake.h b/include/net/handshake.h
index 8ebd4f9ed26e..c227d42bd767 100644
--- a/include/net/handshake.h
+++ b/include/net/handshake.h
@@ -10,6 +10,8 @@
 #ifndef _NET_HANDSHAKE_H
 #define _NET_HANDSHAKE_H
 
+#include <linux/stringset.h>
+
 enum {
 	TLS_NO_KEYRING = 0,
 	TLS_NO_PEERID = 0,
@@ -17,8 +19,20 @@ enum {
 	TLS_NO_PRIVKEY = 0,
 };
 
+/**
+ * typedef tls_done_func_t - TLS handshake completion callback
+ * @data: opaque context pointer set via tls_handshake_args.ta_data
+ * @status: zero on success, otherwise a negative errno
+ * @peerid: serial number of peer identity key, or TLS_NO_PEERID
+ * @tags: session tags assigned by the handshake agent
+ *
+ * The @tags pointer is valid only for the duration of this callback.
+ * A consumer requiring persistent access must copy the set with
+ * stringset_copy().
+ */
 typedef void	(*tls_done_func_t)(void *data, int status,
-				   key_serial_t peerid);
+				   key_serial_t peerid,
+				   const struct stringset *tags);
 
 struct tls_handshake_args {
 	struct socket		*ta_sock;
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150c2a4f..997edc3fe31c 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -26,7 +26,8 @@
 
 struct tls_handshake_req {
 	void			(*th_consumer_done)(void *data, int status,
-						    key_serial_t peerid);
+						    key_serial_t peerid,
+						    const struct stringset *tags);
 	void			*th_consumer_data;
 
 	int			th_type;
@@ -105,7 +106,7 @@ static void tls_handshake_done(struct handshake_req *req,
 		set_bit(HANDSHAKE_F_REQ_SESSION, &req->hr_flags);
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
-			       treq->th_peerid[0]);
+			       treq->th_peerid[0], NULL);
 }
 
 #if IS_ENABLED(CONFIG_KEYS)
diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 498c5096eef9..f21522dd51f2 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -414,13 +414,15 @@ static void svc_tcp_kill_temp_xprt(struct svc_xprt *xprt)
  * @data: address of xprt to wake
  * @status: status of handshake
  * @peerid: serial number of key containing the remote peer's identity
+ * @tags: session tags assigned by the handshake agent
  *
  * If a security policy is specified as an export option, we don't
  * have a specific export here to check. So we set a "TLS session
  * is present" flag on the xprt and let an upper layer enforce local
  * security policy.
  */
-static void svc_tcp_handshake_done(void *data, int status, key_serial_t peerid)
+static void svc_tcp_handshake_done(void *data, int status, key_serial_t peerid,
+				   const struct stringset *tags)
 {
 	struct svc_xprt *xprt = data;
 	struct svc_sock *svsk = container_of(xprt, struct svc_sock, sk_xprt);
diff --git a/net/sunrpc/xprtsock.c b/net/sunrpc/xprtsock.c
index 173e3b0fd7a3..06a1817eb42b 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -2593,9 +2593,11 @@ static int xs_tcp_tls_finish_connecting(struct rpc_xprt *lower_xprt,
  * @data: address of xprt to wake
  * @status: status of handshake
  * @peerid: serial number of key containing the remote's identity
+ * @tags: session tags assigned by the handshake agent
  *
  */
-static void xs_tls_handshake_done(void *data, int status, key_serial_t peerid)
+static void xs_tls_handshake_done(void *data, int status, key_serial_t peerid,
+				  const struct stringset *tags)
 {
 	struct rpc_xprt *lower_xprt = data;
 	struct sock_xprt *lower_transport =

-- 
2.56.0

