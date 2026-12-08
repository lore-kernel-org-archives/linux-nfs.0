Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765422;
	b=4JwX+eBgw9XpLLY2+OEUJFHyJvUdYI2hW2MmpNXX69hRLQC+LHXEa0oL4IW6QJYUm6U+
	 rzhRglTWJMwroiQhIjGtsR4uyW57AbI2gMH+xoJ85dJrzeNvDSQYrN8fcZ4VRh1pCigwP
	 eaQK1J4A+8DLNZ0Z2HlLzF5NXDSLezPUh2sh4p6AInPjDc+e42gjPUjnPj2KcOk6HAVy0
	 ttc2NdsvuD9ukSIH7susXJvq5mMHsUgg1pzI2zfWjM+au4Ko0f5/lxcG5IRce9PMWjGZL
	 qelXNm5j6GEXJkCIH/VMmnMbLhYq5eHq8rD0uLo1jVi05b1bCH9zkJEJquDhan2IAuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPiXgO/a9WGQsuHkhK8ltrtWtz+MOKMK4FbUFSkNCWU=;
	b=qA8vjcnGSfY4lEovJDwuHQndQNWNPV2gA47LFEmUGEI5P32V7OSpbacBvQHJ1eZWIerB
	 cdPtKnwlvCp4hSixxVed+5VrZ7NZpIiznx9uJeDa68Avh+5YxVfTyHUddPmysYoKm54Wl
	 BDhvQA07x18Ef/0ty7lpbHTUqAFEPG6ySKsfTvSf7E5tGwNSwQiPq4dxwAlwHBRa+Px5B
	 PzrIyl/9t7M9/zyB0dqiM5cBlNM0UlVhboFhGH0eQbXw0p+SJqBqkqcRIkWQWG6634zo/
	 s6d8u/O9DEzH4zPlf5/pZ2xPZ8Zc8jxTBiBdaqh7t4qvTxYD5fa4+vZhPaDbi3jPNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7E3ZQWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B63606A338
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 21:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7E3ZQWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0921F00A12;
	Tue,  8 Dec 2026 21:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765422;
	bh=IPiXgO/a9WGQsuHkhK8ltrtWtz+MOKMK4FbUFSkNCWU=;
	h=From:To:Cc:Subject:Date;
	b=M7E3ZQWVvbE7wXHH9meffG9xaEBnaAGM2Mso8lAVjIOLp8H/Mch9pgJZV/D2rhVn1
	 b0cRyAfNXFp7O6v/+AZr4EUUZTyoQQV3A0np0B3QpSOdf4zwzIlEyjpJPvJUCvJVBl
	 2gDmvXyZy2Tvuou8LRuZmTsQDxcvQOeDy6HhTXMze4gPzT1iQlIttER/EW0W3bTwAL
	 EnQc9EtsDa+2pkLKM9WoEgDwh+TlZ3ddIAUfQB9JHMhxkcQL132Uq9OC03/euOf/3e
	 ponJUOlu5CDGSLjmJgVLt9UjNdk0ykAd/BJuF5z6COvmLng04ZWYMeT6HL6WOsFUNy
	 argmRxeWnSN8w==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH] SUNRPC: Add a Kconfig option for the legacy rpc.svcgssd upcall
Date: Tue,  8 Dec 2026 16:30:20 -0500
Message-ID: <20261208213020.515860-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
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

Distributions now establish server-side RPCSEC_GSS contexts through
gssproxy instead of rpc.svcgssd. The legacy rpc.svcgssd upcall,
through the auth.rpcsec.init and auth.rpcsec.context channels, sees
little use or testing yet still draws vulnerability reports.

Begin deprecating the legacy upcall mechanism. The CONFIG default
leaves the mechanism in place for now. With the option off, an
RPCSEC_GSS INIT that arrives before gssproxy registers no longer
latches the server into legacy mode. The RPC server closes the
connection, or drops the request when the INIT arrives over UDP, so
gssproxy can still register after nfsd starts.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 .../filesystems/nfs/rpc-server-gss.rst        | 18 +++++++++++----
 net/sunrpc/Kconfig                            | 19 ++++++++++++++++
 net/sunrpc/auth_gss/svcauth_gss.c             | 22 +++++++++++++++----
 3 files changed, 51 insertions(+), 8 deletions(-)

diff --git a/Documentation/filesystems/nfs/rpc-server-gss.rst b/Documentation/filesystems/nfs/rpc-server-gss.rst
index 5c1a1c58fc27..4d1ec77975ae 100644
--- a/Documentation/filesystems/nfs/rpc-server-gss.rst
+++ b/Documentation/filesystems/nfs/rpc-server-gss.rst
@@ -80,8 +80,9 @@ suffer from the size limitations of the legacy protocol.
 Negotiating Upcall Mechanisms
 =============================
 
-To provide backward compatibility, the kernel defaults to using the
-legacy mechanism.  To switch to the new mechanism, gss-proxy must bind
+To provide backward compatibility, a kernel built with
+CONFIG_SUNRPC_GSS_LEGACY_UPCALL=y defaults to using the legacy
+mechanism.  To switch to the new mechanism, gss-proxy must bind
 to /var/run/gssproxy.sock and then write "1" to
 /proc/net/rpc/use-gss-proxy.  If gss-proxy dies, it must repeat both
 steps.
@@ -89,5 +90,14 @@ steps.
 Once the upcall mechanism is chosen, it cannot be changed.  To prevent
 locking into the legacy mechanisms, the above steps must be performed
 before starting nfsd.  Whoever starts nfsd can guarantee this by reading
-from /proc/net/rpc/use-gss-proxy and checking that it contains a
-"1"--the read will block until gss-proxy has done its write to the file.
+from /proc/net/rpc/use-gss-proxy until it contains a "1".  The read
+does not block.  It returns "-1" while no upcall mechanism has been
+chosen.
+
+The legacy mechanism is deprecated. A kernel built with
+CONFIG_SUNRPC_GSS_LEGACY_UPCALL=n has no legacy mechanism. It does
+not create the auth.rpcsec.init cache, and auth.rpcsec.context has
+no channel file. Until gss-proxy has written "1" to
+/proc/net/rpc/use-gss-proxy, the kernel closes any connection that
+carries a context establishment request, or drops the request when
+it arrives over UDP. Starting gss-proxy after nfsd is then safe.
diff --git a/net/sunrpc/Kconfig b/net/sunrpc/Kconfig
index 28c454d6aa95..6ea09e5ce664 100644
--- a/net/sunrpc/Kconfig
+++ b/net/sunrpc/Kconfig
@@ -33,6 +33,25 @@ config RPCSEC_GSS_KRB5
 
 	  If unsure, say Y.
 
+config SUNRPC_GSS_LEGACY_UPCALL
+	bool "Legacy rpc.svcgssd upcall for RPC servers (DEPRECATED)"
+	depends on SUNRPC_GSS
+	default y
+	help
+	  RPC servers such as NFSD can establish RPCSEC_GSS contexts in
+	  one of two ways: through gssproxy, or through the legacy
+	  rpc.svcgssd upcall and its /proc/net/rpc/auth.rpcsec.init and
+	  auth.rpcsec.context channels. Current distributions run
+	  gssproxy, and the legacy upcall is deprecated.
+
+	  Choose N here to remove the legacy upcall. The kernel then
+	  establishes server-side contexts only after gssproxy has
+	  registered by writing "1" to /proc/net/rpc/use-gss-proxy.
+
+	  Choose Y if this system still runs rpc.svcgssd.
+
+	  If unsure, say Y.
+
 config SUNRPC_DEBUG
 	bool "RPC: Enable dprintk debugging"
 	depends on SUNRPC && SYSCTL
diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index c26dd593a625..4464848f0706 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -589,7 +589,8 @@ static const struct cache_detail rsc_cache_template = {
 	.name		= "auth.rpcsec.context",
 	.cache_put	= rsc_put,
 	.cache_upcall	= rsc_upcall,
-	.cache_parse	= rsc_parse,
+	.cache_parse	= PTR_IF(IS_ENABLED(CONFIG_SUNRPC_GSS_LEGACY_UPCALL),
+				 rsc_parse),
 	.match		= rsc_match,
 	.init		= rsc_init,
 	.update		= update_rsc,
@@ -1366,6 +1367,13 @@ static bool use_gss_proxy(struct net *net)
 {
 	struct sunrpc_net *sn = net_generic(net, sunrpc_net_id);
 
+	/*
+	 * Without the legacy upcall, leave use_gss_proxy undefined so
+	 * that gssproxy can still register after an early INIT.
+	 */
+	if (!IS_ENABLED(CONFIG_SUNRPC_GSS_LEGACY_UPCALL))
+		return sn->use_gss_proxy == 1;
+
 	/* If use_gss_proxy is still undefined, then try to disable it */
 	if (sn->use_gss_proxy == -1)
 		set_gss_proxy(net, 0);
@@ -1392,9 +1400,11 @@ svcauth_gss_proc_init(struct svc_rqst *rqstp, struct rpc_gss_wire_cred *gc)
 		return SVC_DENIED;
 	}
 
-	if (!use_gss_proxy(SVC_NET(rqstp)))
-		return svcauth_gss_legacy_init(rqstp, gc);
-	return svcauth_gss_proxy_init(rqstp, gc);
+	if (use_gss_proxy(SVC_NET(rqstp)))
+		return svcauth_gss_proxy_init(rqstp, gc);
+	if (!IS_ENABLED(CONFIG_SUNRPC_GSS_LEGACY_UPCALL))
+		return SVC_CLOSE;
+	return svcauth_gss_legacy_init(rqstp, gc);
 }
 
 #ifdef CONFIG_PROC_FS
@@ -2044,6 +2054,8 @@ static int rsi_cache_create_net(struct net *net)
 	struct cache_detail *cd;
 	int err;
 
+	if (!IS_ENABLED(CONFIG_SUNRPC_GSS_LEGACY_UPCALL))
+		return 0;
 	cd = cache_create_net(&rsi_cache_template, net);
 	if (IS_ERR(cd))
 		return PTR_ERR(cd);
@@ -2061,6 +2073,8 @@ static void rsi_cache_destroy_net(struct net *net)
 	struct sunrpc_net *sn = net_generic(net, sunrpc_net_id);
 	struct cache_detail *cd = sn->rsi_cache;
 
+	if (!cd)
+		return;
 	sn->rsi_cache = NULL;
 	cache_purge(cd);
 	cache_unregister_net(cd, net);
-- 
2.56.0

