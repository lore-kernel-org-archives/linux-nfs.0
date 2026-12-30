Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660529;
	b=rRCOwCQyHIq7MY3tsovzqw7zNEBzoUuOnYRoUKtDEsnwdH3l8pqFXJqUXd6jbeg5UcU1
	 RpAlxjvc98YfqZZMynAOIZ+QhscIPKxXCPo1O9c4d0xtHqidInLGBIBZV3uCweHBv+9vk
	 cBG0EP6sXdgN8s9nHBrulBr5ii1HghlajU9C7XB+YcFlupKPBMVo3lA1Jez6aHRLEtcNM
	 Z56m5p2Ub9pZscapVavGy9g69uB64+qvkmNCqhfdbRGYB6n8suWoPCq1RxSfTOz9/h6ZL
	 vTWA/RXYDtUV5uT7HnDBdgzjD66WpbG+1/w7sI+HLg8vhPi2Yjyd/ebFG0LoxDmnOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660529;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1ZTKbEWugFdSWDpLTrjyrUy4uiNrmVhPbGlM05jrQ9U=;
	b=2+ECBJyyhKeDoQB2y+VWk4IZgGRqVqLPBv1oY8+XTjMKKXunH51GOm4vNh17mca6Zd5n
	 et/NGmPuURF439XjuHy1SZNho4x+H7MCpVCJhZaSzqfpuTrPuRiyAa8WOK9mAYj+RW8zq
	 uUNOrxxkjdjkqJRZcwWXS18HWCFMkR4WJttfklKed5awUWXMvoxtPc8qEsEcCCGqKtHOe
	 a380omDez31BrQgg2OwSF++QlxAJ0bBG/0NTIeGCWJ/i87JRayt0Sf13RGcl4u4FA0Uw4
	 IcfAEskyCuHu3lbwbOt8iFNMcDHrtsmg69q2WqcU169YD86O6qPvoemLgrmMm93N+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqX6ZwAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0A2606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqX6ZwAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408691F000DD;
	Wed, 30 Dec 2026 19:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660529;
	bh=1ZTKbEWugFdSWDpLTrjyrUy4uiNrmVhPbGlM05jrQ9U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZqX6ZwAVTqJhR3Tot7btzwONNmeDQVjZldAzZcyjfPPIXS2XjMqZVUqiOxUOxOgLC
	 t4F2rtsm+M1W679LZOZerU/0lbnbJOocKE0bAFHj+jaTrZ4coPow/BvK2T2/xVk4R0
	 BVoTLNmozzxGusWu+hYds+TC9h6c98PG5H2/bXWLvesZP98WxD9EjiPZULtJPByibe
	 UjnkwWUu8AQm8pVyMYzbfhSDuVxM1dQX+AZftXh3wyJ1Nkh3VvDATt/9BDPyllTj1Y
	 AuXbqucfd8vm49AFIQxqLPmKIGuWsZUXZlsu+XbRAnDQdbwvahKencmKlDNVF/b04l
	 QMLau5g+x84GQ==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 30 Dec 2026 14:55:18 -0500
Subject: [PATCH v3 4/5] SUNRPC: Do not bind a backchannel rpc_xprt to a
 dead svc_xprt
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
Message-Id: <20261230-nfsd-bc-fixes-v3-4-2260221d95e2@kernel.org>
References: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
In-Reply-To: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4809; i=cel@kernel.org;
 h=from:subject:message-id; bh=0rd0rkq6niJf9wBtvG/VauVulIzDpuaTQCOpfBmEn1o=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGrF370OhpvgieuY62MAUamP4RJU6yN2HH+1
 NLXgIU8XjeJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhqwAKCRAzarMzb2Z/
 l51nD/97NDkzXblxdmm7WI6Jcqu7qWgQ+1/fi5sM1qxKv3mzSrzKsTT9i7cEu/bmAsXp7wziPcq
 y8TxGntN+VQXzodcZfujwpd9VLJep1hHJy4MLGQEfJU+WFFAVaf67PD+/tW1vL0GHGm4Nq5cabD
 ZKs5zNREKm9iVQnHr4ZCImY0DXa0mXweI/ZntAgk28nVC0rMqrGDlsQ0KO7MAF7CEJz9AZKcbbz
 nRyBqWqArmK4U5Yszk65DNWcJ48l8/WBh8spwVu6TxKBTI1F2of5pperp0PJ6Vkdv30c5xawSMF
 8/xHIgnuakp9qde8sWewn2Um1Egr1Wjpz0/wxRJC8yfLgv0RJw2PaBJxcvV7ar6mZyMyqxmEnCK
 iHFU2WRrj7+7WzBgNDwWSg32TTVFSXwum7uZgul2pWQlmX+KYMjayhRMA0TzskMTmFNR+KonZN1
 hGtfsNCQZu9jsqdy8v1STuScEim+DMOeLQpr5uegqgQdLf+gzrRVgVll18fo92TSNkLC9ZwpDqz
 zA9R4dyF4JGA1ArWVJAfdaFo8zVoG4jUJIzgaNUumSHkH2iZyauLQsz+rgY5w3XxY7H1EyizTF6
 F3z4XR+YT+DZwmvamJTBlTM4Jlh3TzrNvlsJYMcHfu8PZo8OcQixF5LAIjLNjOSJrD1ZRMkumij
 iUpXJNIZaPag1zA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svc_delete_xprt() sets XPT_DEAD and then closes xpt_bc_xprt without
a lock. When nfsd4_process_cb_update() creates the first rpc_clnt on
a connection that is closing, xs_setup_bc_tcp() or
xprt_setup_rdma_bc() can bind a new rpc_xprt to xpt_bc_xprt after
svc_delete_xprt() has read the field. svc_delete_xprt() does not
close the new rpc_xprt, which stays marked connected. A callback sent
on the stale rpc_clnt then gets -ENOTCONN and loops through
call_transmit() without a delay until nfsd4_conn_lost() queues the
probe that shuts the rpc_clnt down.

Refusing to bind to a dead svc_xprt is not sufficient. A dead
svc_xprt stays on its session's connection list until
nfsd4_conn_lost() runs. If nfsd4_process_cb_update() selects the dead
svc_xprt, the nfs4_client has no rpc_clnt, and nfsd4_run_cb_work()
destroys a CB_RECALL even when another connection can carry the
backchannel.

Hold xpt_bc_mutex while closing xpt_bc_xprt, and test XPT_DEAD under
the mutex before creating the rpc_clnt. Skip dead connections when
selecting a backchannel, and select again when the svc_xprt dies
before its rpc_clnt is created.

Fixes: 6221f1d9b63f ("SUNRPC: Fix backchannel RPC soft lockups")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c          | 12 ++++++++++++
 include/linux/sunrpc/svc_xprt.h |  5 ++++-
 net/sunrpc/svc_xprt.c           | 10 ++++++++--
 3 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 5c268184b88f..f40cee59733d 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1857,6 +1857,9 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
 
 	list_for_each_entry(s, &clp->cl_sessions, se_perclnt) {
 		list_for_each_entry(c, &s->se_conns, cn_persession) {
+			/* A dead conn stays listed until nfsd4_conn_lost() */
+			if (test_bit(XPT_DEAD, &c->cn_xprt->xpt_flags))
+				continue;
 			if (c->cn_flags & NFS4_CDFC4_BACK)
 				return c;
 		}
@@ -1943,6 +1946,7 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
 	WARN_ON(!(clp->cl_flags & NFSD4_CLIENT_CB_FLAG_MASK));
 	clear_bit(NFSD4_CLIENT_CB_UPDATE, &clp->cl_flags);
 
+retry:
 	memcpy(&conn, &cb->cb_clp->cl_cb_conn, sizeof(struct nfs4_cb_conn));
 	c = __nfsd4_find_backchannel(clp);
 	if (c) {
@@ -1955,6 +1959,14 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
 
 	err = setup_callback_client(clp, &conn, ses);
 	if (err) {
+		/* Another connection might still carry the backchannel */
+		if (cb_xprt && test_bit(XPT_DEAD, &cb_xprt->xpt_flags)) {
+			svc_xprt_put(cb_xprt);
+			cb_xprt = NULL;
+			ses = NULL;
+			spin_lock(&clp->cl_lock);
+			goto retry;
+		}
 		nfsd4_mark_cb_down(clp);
 		if (cb_xprt)
 			svc_xprt_put(cb_xprt);
diff --git a/include/linux/sunrpc/svc_xprt.h b/include/linux/sunrpc/svc_xprt.h
index 6a66028dadc4..50837d4ab317 100644
--- a/include/linux/sunrpc/svc_xprt.h
+++ b/include/linux/sunrpc/svc_xprt.h
@@ -85,7 +85,10 @@ struct svc_xprt {
 	struct rpc_xprt		*xpt_bc_xprt;	/* NFSv4.1 backchannel */
 	struct rpc_xprt_switch	*xpt_bc_xps;	/* NFSv4.1 backchannel */
 
-	/* Serializes the test and set of xpt_bc_xprt and xpt_bc_xps */
+	/*
+	 * Serializes the test and set of xpt_bc_xprt and xpt_bc_xps, and the
+	 * close of xpt_bc_xprt.
+	 */
 	struct mutex		xpt_bc_mutex;
 };
 
diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 8782bc0c3d40..983b0c73cb48 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -224,7 +224,7 @@ EXPORT_SYMBOL_GPL(svc_xprt_init);
  * Callers that pass the same bc_xprt share one rpc_xprt and rpc_xprt_switch.
  *
  * Context: Process context. Takes and releases xpt_bc_mutex. May sleep.
- * Return: a new rpc_clnt, or an ERR_PTR.
+ * Return: a new rpc_clnt, or an ERR_PTR (-ENOTCONN if the svc_xprt is dead).
  */
 struct rpc_clnt *svc_xprt_create_bc_clnt(struct rpc_create_args *args)
 {
@@ -232,7 +232,11 @@ struct rpc_clnt *svc_xprt_create_bc_clnt(struct rpc_create_args *args)
 	struct rpc_clnt *clnt;
 
 	mutex_lock(&xprt->xpt_bc_mutex);
-	clnt = rpc_create(args);
+	/* svc_delete_xprt() might have closed xpt_bc_xprt already */
+	if (test_bit(XPT_DEAD, &xprt->xpt_flags))
+		clnt = ERR_PTR(-ENOTCONN);
+	else
+		clnt = rpc_create(args);
 	mutex_unlock(&xprt->xpt_bc_mutex);
 	return clnt;
 }
@@ -1280,8 +1284,10 @@ static void svc_delete_xprt(struct svc_xprt *xprt)
 
 	trace_svc_xprt_detach(xprt);
 	xprt->xpt_ops->xpo_detach(xprt);
+	mutex_lock(&xprt->xpt_bc_mutex);
 	if (xprt->xpt_bc_xprt)
 		xprt->xpt_bc_xprt->ops->close(xprt->xpt_bc_xprt);
+	mutex_unlock(&xprt->xpt_bc_mutex);
 
 	spin_lock_bh(&serv->sv_lock);
 	list_del_init(&xprt->xpt_list);

-- 
2.56.1

