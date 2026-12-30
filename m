Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660527;
	b=jxQTtpQwaE/LIyyZ9n/EBK1rzzD0nMYHdgJ398Pw33PEaLhuGV/+uPKXKw/W7hjeHULY
	 kvs6XQ3CVpCaXPHjO36hYZrzVY72D3ndM/PLUOV+1Q1v/4jD3pTiwrBTzaSPDNWSNxhWw
	 rDSvfhZzraSwCAsXw2vTyrS4LbCYK3vnAhQCV7ke7CwCnqGAAuxDQhU3Tg1AJJerg9M4e
	 eV11lS1E0AgLF22MN1VEbf9f7/rBumx3lV8IrUu1a1y7WgUxElQJxZSTBbYWEqJGxLlO6
	 VRDkmEsn88ewFC+KrxRsNGh7qcHZgaAtipOXyE8ZJY//FRSoiDFHUFT4ZAfl2UyHF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660527;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F6Kkf9QUtme0KUZNDjgIPRR6Dg2KACVJL0YnwA9I2Fk=;
	b=F9DcXJDFR9qTZ3wpVyY18BrkCkmJM0Mdo3B51z3B5fITwU4Dj6cwhR421iYEflO1UO9Q
	 DnOIw6b62RmEEh35DAbhuuxTmkQTxTK7jS763PVFGmn6FbmHtfUmOYndTrFgEyDJJqhJO
	 STlcJCE4D6BoRY1TCzC0coNzzVLA+GIyJFqKTxyYy6XMegrVcI2snd827RHT6PzG4eEII
	 ot5ZZe6WPTCXPC39GTXWDplA6WefbdJkrYmzwKH8An0+ZtaMt4dg6FWBucvNzTIMo8EvB
	 E+WSlKAq4cQa/zCoj4Unkfhr4Q8W1SPpT9uQTfcm60FUMWkMESrtS/Dp/wJAzvH5wnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I0DJWhw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364D4606A688
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0DJWhw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50DB41F000DC;
	Wed, 30 Dec 2026 19:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660527;
	bh=F6Kkf9QUtme0KUZNDjgIPRR6Dg2KACVJL0YnwA9I2Fk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I0DJWhw/0Ml2LAKYOUE5kN1bGoZM8zPjnm8ztQpTbm9bvquN94ODA8LvNc7ECHrLu
	 A+lgwarBp50kbMCBJrw4e0xXOHhf7/6Qk1n/MiyBa03aWFVCWfO+uh8kmhPnxY6skI
	 9ZGBIF0qi6+Bg0QER39y1p/q90zG9LHq3YHeqUEJfn9G2hW+ykXtgH2lmkfv701ODe
	 VlPpA4r3Rr3Oxbxyk247lDtOkSoG4+dUlfHdPRGpN9xJG6MS2l4wL8rLKNPeEr2gXt
	 Dy7MWqwfDXlGUdKp1GIKFkEFNq3LVxGup46nyM+6SMvoohHF0J5LuBwgTzgV9NxX3R
	 2uxFYezVwL7Lg==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 30 Dec 2026 14:55:16 -0500
Subject: [PATCH v3 2/5] NFSD: Serialize creation of backchannel rpc_clnts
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
Message-Id: <20261230-nfsd-bc-fixes-v3-2-2260221d95e2@kernel.org>
References: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
In-Reply-To: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=5070; i=cel@kernel.org;
 h=from:subject:message-id; bh=sfixlwFuugHsn2AgfKlQQexwismv0srBP1GgGcdInwA=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGrJLcRwQnDtf7LK+0ydG+bX/sEfpE6nHNHu
 +6q3qL4BE+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhqwAKCRAzarMzb2Z/
 lx2fEACpvNcw2RozYgSctR44SRgmvJvnJzw0R7wMK1yM6ZaDKKULGrDXmVlyZF0ARi3gdzQ5N9q
 T3ryRV9IoYxTn2OKy0UVhuceRMvDAGJBmxMyvjMxLri9AoWnAsQrXXCLGN9jlah+3PqV5c2GqBc
 X/UX89Ne6gx5oa1hPkwOCMunr8oetWR7lJ6v/uQHU5xQWPLbgsRsls5VPcLNR5vqIoOIporF+aR
 7hxlxG+mUVLVmgLB8Mwhg/J2ZVsFkg0V+S6TbWKmEvQw2XvNPs+J58HdMQRp+2p11rYHM/5H8eB
 4HFVgGv+pPwk3S9d6rD4k9fgjzhdNsChfPAsZClLoFftQ0ANA0v8oWXI1CJJCfZgBoTbtLITtPL
 JQ/NY7TUV/biRaFVNqKR/OdU/U77G/P/6H7odzKOxL5vpqBWD6QB6UzqAg2wY540gtJYyLgfXYx
 mjYz4Ylqe/wgNr3UqFw5CJ4lzclu/c1WxswAKGMAeYEWjr+Ey1lnbvEmCEer7N47qq4GLKa9yQr
 yWw7DaGmtg3ZM9ebyLaKn/YNGzWTo7oAvcvuVBDljaHNq/tIxJSKO41OykYVSpYPLjg2ikJ9b7B
 fjNS7UkC2kzAE+NRzQGPi7Xf5lb5ypW/8qAiAYxf8Jkjggep1Zy1kQlJB3btTYdujq/8tbssaQD
 NedemRLLB19b4MA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfs4_clients with sessions on one connection share that svc_xprt's
xpt_bc_xprt and xpt_bc_xps. rpc_create() tests each field and sets it
later without a lock. Since commit 38f080f3cd19 ("NFSD: Move
callback_wq into struct nfs4_client"), two such clients can run
setup_callback_client() concurrently, and the second store overwrites
the first. The overwritten rpc_xprt and rpc_xprt_switch leak. A Call
sent on the overwritten rpc_xprt times out, since receive_cb_reply()
and svc_rdma_handle_bc_reply() search only xpt_bc_xprt.

Hold a new per-svc_xprt mutex across rpc_create() when creating a
backchannel rpc_clnt. RPC_CLNT_CREATE_NOPING keeps rpc_create() from
waiting on the network with the mutex held.

Fixes: 38f080f3cd19 ("NFSD: Move callback_wq into struct nfs4_client")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c          |  8 +++++++-
 include/linux/sunrpc/svc_xprt.h |  6 ++++++
 net/sunrpc/svc_xprt.c           | 23 +++++++++++++++++++++++
 3 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index fbdc28602e76..7e677fb08e4b 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1271,7 +1271,10 @@ static int setup_callback_client(struct nfs4_client *clp, struct nfs4_cb_conn *c
 		args.authflavor = ses->se_cb_sec.flavor;
 	}
 	/* Create RPC client */
-	client = rpc_create(&args);
+	if (args.bc_xprt)
+		client = svc_xprt_create_bc_clnt(&args);
+	else
+		client = rpc_create(&args);
 	if (IS_ERR(client)) {
 		trace_nfsd_cb_setup_err(clp, PTR_ERR(client));
 		return PTR_ERR(client);
@@ -1823,6 +1826,9 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
  * access of cl_cb_client, and all calls to rpc_create or
  * rpc_shutdown_client.
  *
+ * nfs4_clients with sessions on one connection share a svc_xprt, so
+ * svc_xprt_create_bc_clnt() serializes their rpc_create() calls.
+ *
  * cl_cb_session is written only from cl_callback_wq (via
  * rcu_assign_pointer) and read from rpciod under rcu_read_lock (via
  * rcu_dereference) by encode_cb_sequence4args(), decode_cb_sequence4resok(),
diff --git a/include/linux/sunrpc/svc_xprt.h b/include/linux/sunrpc/svc_xprt.h
index c10dea8c42a2..6a66028dadc4 100644
--- a/include/linux/sunrpc/svc_xprt.h
+++ b/include/linux/sunrpc/svc_xprt.h
@@ -11,6 +11,8 @@
 #include <linux/sunrpc/svc.h>
 
 struct module;
+struct rpc_clnt;
+struct rpc_create_args;
 
 struct svc_xprt_ops {
 	struct svc_xprt	*(*xpo_create)(struct svc_serv *,
@@ -82,6 +84,9 @@ struct svc_xprt {
 	const struct cred	*xpt_cred;
 	struct rpc_xprt		*xpt_bc_xprt;	/* NFSv4.1 backchannel */
 	struct rpc_xprt_switch	*xpt_bc_xps;	/* NFSv4.1 backchannel */
+
+	/* Serializes the test and set of xpt_bc_xprt and xpt_bc_xps */
+	struct mutex		xpt_bc_mutex;
 };
 
 /* flag bits for xpt_flags */
@@ -165,6 +170,7 @@ int	svc_reg_xprt_class(struct svc_xprt_class *);
 void	svc_unreg_xprt_class(struct svc_xprt_class *);
 void	svc_xprt_init(struct net *, struct svc_xprt_class *, struct svc_xprt *,
 		      struct svc_serv *);
+struct rpc_clnt *svc_xprt_create_bc_clnt(struct rpc_create_args *args);
 int	svc_xprt_create_from_sa(struct svc_serv *serv, const char *xprt_name,
 				struct net *net, struct sockaddr *sap,
 				int flags, const struct cred *cred);
diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 4e7e49e0392f..8782bc0c3d40 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -12,6 +12,7 @@
 #include <linux/slab.h>
 #include <net/sock.h>
 #include <linux/sunrpc/addr.h>
+#include <linux/sunrpc/clnt.h>
 #include <linux/sunrpc/stats.h>
 #include <linux/sunrpc/svc_xprt.h>
 #include <linux/sunrpc/svcsock.h>
@@ -208,6 +209,7 @@ void svc_xprt_init(struct net *net, struct svc_xprt_class *xcl,
 	INIT_LIST_HEAD(&xprt->xpt_deferred);
 	INIT_LIST_HEAD(&xprt->xpt_users);
 	mutex_init(&xprt->xpt_mutex);
+	mutex_init(&xprt->xpt_bc_mutex);
 	spin_lock_init(&xprt->xpt_lock);
 	set_bit(XPT_BUSY, &xprt->xpt_flags);
 	xprt->xpt_net = get_net_track(net, &xprt->ns_tracker, GFP_ATOMIC);
@@ -215,6 +217,27 @@ void svc_xprt_init(struct net *net, struct svc_xprt_class *xcl,
 }
 EXPORT_SYMBOL_GPL(svc_xprt_init);
 
+/**
+ * svc_xprt_create_bc_clnt - Create an rpc_clnt for a backchannel
+ * @args: rpc_create() arguments; @args->bc_xprt is not NULL
+ *
+ * Callers that pass the same bc_xprt share one rpc_xprt and rpc_xprt_switch.
+ *
+ * Context: Process context. Takes and releases xpt_bc_mutex. May sleep.
+ * Return: a new rpc_clnt, or an ERR_PTR.
+ */
+struct rpc_clnt *svc_xprt_create_bc_clnt(struct rpc_create_args *args)
+{
+	struct svc_xprt *xprt = args->bc_xprt;
+	struct rpc_clnt *clnt;
+
+	mutex_lock(&xprt->xpt_bc_mutex);
+	clnt = rpc_create(args);
+	mutex_unlock(&xprt->xpt_bc_mutex);
+	return clnt;
+}
+EXPORT_SYMBOL_GPL(svc_xprt_create_bc_clnt);
+
 /**
  * svc_xprt_received - start next receiver thread
  * @xprt: controlling transport

-- 
2.56.1

