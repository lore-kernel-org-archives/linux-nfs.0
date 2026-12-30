Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660526;
	b=fg1WMTbp/ZXVrHEext1pzM2golD5xVRvvXbtDFhuIV6tOAgdz8b5iBd8qekWbr3lwgVn
	 6ByLV3IC2ELSGF53t6ICoMb7zwL6VlKu30wAnXjYn0qP2hbRz7y8Zkuf/nfA4H3ReRd39
	 uZMwP3zzL0l20R4QOZgXVbVDo2L7vguI3N8/l2Duh6OssanXX4YDtRcBy27n9/NySKNGN
	 Lc+9NUCZ6Ww+8fP8tBbYrFlw6Pqw6tenK31RUgwzYlRqsiyW1VnsBJwq5Xyagh6VtheQ+
	 Q5kMYrHTXty+uV00P73fv+TuX8R0zb9KE28x73+6N/AIyE5hzZqS22OxY0347EwIjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660526;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XBtgoIXmRnrnEFveM/6SgbRGsPyARw5+BweawdFbeRk=;
	b=oKY2GrqRchEBQyeFD3I6b29PtwEf6t+5KmCu3sl0m+8EO/5+1Y/wyPw5dpPj1AxXABdJ
	 DFRNU4MSOeiSC53EzzlNM/qLT62U83wBsUc+IiUrh05FP/quHeiQ1CPgmbwPaMpuXP2vx
	 LGE0TwjZ+rzvVJGSrm3aGaZQCfWRcOsHbQSCjJinqkerZV9W4MvHmwx/j2mKorAn2RwLZ
	 g5pXmECzdCQkzQW0OGRFuiykYvLs/u/TADIP5/wri1Dv5rB+YRVSHOsm4zJEOha1H0e1a
	 C/rXeXMZW99cE9Gz+6fcpOfb1B/kro5WcQiXQvK7ZQzxWyU1b8KouMIAhbe3urVWqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A1TMH7/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB7F606A688
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1TMH7/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB131F000DB;
	Wed, 30 Dec 2026 19:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660526;
	bh=XBtgoIXmRnrnEFveM/6SgbRGsPyARw5+BweawdFbeRk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A1TMH7/5U3+n+0VOjLELQUCCPF1eB1wDEYIjZiT7+qOvP4hwzB+x5q47bssIzrU+l
	 tmH6hYQSR+zEjq9l8u/pQwuobkaMHYiwys6gPU/Y9zjHtpvS0irxxHGf+vHs0PhVDK
	 c6zFXCkoBpcKw4GTB/CmSLfqzWTptCZ5mtPtIEqBYBzWEsQa17igj6EiT8zCh09eqa
	 wX7YUgkOIFwyLb7iFXy5ZP8dqkB5nw1X6Rje6tU80ohi0hbG9X4GWEasOylQCrkVGW
	 V8de69htQroU0/Kfu3dbSXrI6sEgIjp+S4b0NZOb3n1o0O8KJg77be4XW+yt5sbAEu
	 hcIbBBN/IrMzw==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 30 Dec 2026 14:55:15 -0500
Subject: [PATCH v3 1/5] NFSD: Do not requeue a callback that
 rpc_call_async() released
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
Message-Id: <20261230-nfsd-bc-fixes-v3-1-2260221d95e2@kernel.org>
References: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
In-Reply-To: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=10667; i=cel@kernel.org;
 h=from:subject:message-id; bh=b2fzKo0th7UfnsyhdyDhD64kkVWgeQHJaG05W3X9Big=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGrz4qe/WEvT79P1pASuhoWU8MMHxGlIH2Z8
 HJV2TgmLEKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhqwAKCRAzarMzb2Z/
 l23XD/4jzX+xkPfdjYFnd8lLn0i3DqbU2k1EnqaPFGqeolLbEmB1scmy69fKiZCfgljyKgqKt+L
 o6+iMU/wYw1P0BobNnUh/N1DAXqvgDwPlRZetQdgTJxOWg+1wZ9STDaSK0wIkR02DU5laShQcim
 pgHJfqMKejw0grc8J4pluh26E+RdC+LDugHpoHBzzsYlNecUQHUIfG4OQpoOVXEycBXwT5qPJqb
 H36zpzT4YYNcmyfpcYckg1nEcNEwxu/OCeum90pTaUuIR3tZVNvxtCo3HqoGv01HrNg3f2aU5Y3
 2YzDG8DYKTkpz2TyWY4C3grHFC6l2/P13rYroniVs+rqrIS2HZJHdjqYSWhgN7IzxMq4Zdzo/94
 BtHS039V5hZXgdgYIdnY7IPR3aWT0cppCJAmWUY0Ic7gwlD6Ro69wtE1l3qPYJgf6HQcG54eMoM
 cN00xyuIw3w/tudk/gVQpJzQ3sTXDTQOc+eUM9Qv2qogKwRwbAxHDFFSIcjr08CLYKPkQTiNkdH
 viY1iufvIuJYvHg/waGK0epE9n5JHu9fqW3ibIt1dFGBPx8U3FtynWCr29bf2ok4vy0SEdCSMoW
 YuC5kesVlSYPO8cvZMswNUZUIBleIR7OSoX1oHWVx5OWtRi7hOumc7zdJDA/qgQJT6Jw7WFRs0b
 PWqjP94qekwIsrQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

rpc_call_async() fails only when rpc_new_task() cannot allocate an
rpc_task, and rpc_new_task() runs the release callback before it
returns that error. nfsd4_cb_release() calls nfsd41_destroy_cb(),
which can free the object embedding the nfsd4_callback.
nfsd4_run_cb_work() then requeues that nfsd4_callback, so the
callback workqueue later runs a work item in freed memory. A
requeued probe decrements cl_cb_inflight a second time. The defect
was found by inspection and has not been reproduced.

Removing the requeue is not sufficient. nfsd4_cb_layout_release()
returns the layouts, but an NFS client that never received the
CB_LAYOUTRECALL can still write through them. The directory events
that nfsd4_cb_notify_prepare() dequeued are lost. A failed probe
does not run ->done, so the callback channel is not marked down.
NFSD probes an NFSv4.0 client again only at SETCLIENTID_CONFIRM, and
does not offer the client a delegation until a probe succeeds.

Do not touch the nfsd4_callback after rpc_call_async() fails, and
have the release callbacks retry an unsent layout recall and recall
the delegation whose directory events were lost. Mark the callback
channel down when a probe gets no rpc_task, and probe again when
NFSD next decides whether to offer the client a delegation. After
the change, NFSD does not retry an unsent CB_RECALL, CB_GETATTR,
CB_RECALL_ANY, CB_NOTIFY_LOCK, or CB_OFFLOAD, and the laundromat
revokes a delegation that NFSD did not recall once the lease period
ends.

Fixes: ff383e8f9440 ("nfsd: handle errors from rpc_call_async()")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c | 62 ++++++++++++++++++++++++++++++++++++++++++--------
 fs/nfsd/nfs4layouts.c  |  2 +-
 fs/nfsd/nfs4state.c    | 16 +++++++++++++
 fs/nfsd/state.h        | 10 ++++++--
 4 files changed, 78 insertions(+), 12 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 6348960dd3cd..fbdc28602e76 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1337,8 +1337,6 @@ static void nfsd4_cb_probe_release(void *calldata)
 }
 
 static const struct rpc_call_ops nfsd4_cb_probe_ops = {
-	/* XXX: release method to ensure we set the cb channel down if
-	 * necessary on early failure? */
 	.rpc_call_done = nfsd4_cb_probe_done,
 	.rpc_release = nfsd4_cb_probe_release,
 };
@@ -1351,10 +1349,31 @@ void nfsd4_probe_callback(struct nfs4_client *clp)
 {
 	trace_nfsd_cb_probe(clp);
 	nfsd4_mark_cb_state(clp, NFSD4_CB_UNKNOWN);
+	clear_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags);
 	set_bit(NFSD4_CLIENT_CB_UPDATE, &clp->cl_flags);
 	nfsd4_run_cb(&clp->cl_cb_null);
 }
 
+/**
+ * nfsd4_retry_probe - send a CB_NULL probe that rpc_call_async() did not send
+ * @clp: client whose callback channel is to be probed
+ *
+ * Does nothing unless an earlier probe of @clp ended without an rpc_task.
+ *
+ * Context: does not sleep.
+ */
+void nfsd4_retry_probe(struct nfs4_client *clp)
+{
+	/* An OPEN with no retry pending does not write cl_flags. */
+	if (!test_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags) ||
+	    !test_and_clear_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags))
+		return;
+	if (clp->cl_cb_state != NFSD4_CB_DOWN)
+		return;
+	/* Without an rpc_clnt, nothing resolves NFSD4_CB_UNKNOWN. */
+	nfsd4_run_cb(&clp->cl_cb_null);
+}
+
 void nfsd4_probe_callback_sync(struct nfs4_client *clp)
 {
 	nfsd4_probe_callback(clp);
@@ -1693,6 +1712,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	struct nfs4_client *clp = cb->cb_clp;
 
 	trace_nfsd_cb_rpc_done(clp);
+	clear_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags);
 
 	if (!clp->cl_minorversion) {
 		/*
@@ -1738,8 +1758,17 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 static void nfsd4_cb_release(void *calldata)
 {
 	struct nfsd4_callback *cb = calldata;
+	struct nfs4_client *clp = cb->cb_clp;
 
-	trace_nfsd_cb_rpc_release(cb->cb_clp);
+	trace_nfsd_cb_rpc_release(clp);
+
+	if (test_and_clear_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags) &&
+	    !test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags) &&
+	    cb->cb_ops->undelivered && cb->cb_ops->undelivered(cb)) {
+		/* ->prepare has already run for this call. */
+		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
+		return;
+	}
 
 	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
@@ -1865,7 +1894,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 		container_of(work, struct nfsd4_callback, cb_work);
 	struct nfs4_client *clp = cb->cb_clp;
 	struct rpc_clnt *clnt;
-	int flags, ret;
+	int flags;
 
 	trace_nfsd_cb_start(clp);
 
@@ -1906,12 +1935,27 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
-	ret = rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
-			     cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
-	if (ret != 0) {
-		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
-		nfsd4_queue_cb(cb);
+	if (!cb->cb_ops) {
+		/* nfsd4_cb_probe_release() drops the count that pins clp. */
+		nfsd41_cb_inflight_begin(clp);
+		if (rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
+				   &nfsd4_cb_probe_ops, cb)) {
+			nfsd4_mark_cb_down(clp);
+			/*
+			 * Order the cl_cb_state store before the flag. Pairs
+			 * with test_and_clear_bit() in nfsd4_retry_probe().
+			 */
+			smp_mb__before_atomic();
+			set_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags);
+		}
+		nfsd41_cb_inflight_end(clp);
+		return;
 	}
+
+	set_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags);
+	/* On failure, the release callback has already freed or kept cb. */
+	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags, &nfsd4_cb_ops,
+		       cb);
 }
 
 void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index 9854f4e1b532..13133215e75b 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -1102,7 +1102,7 @@ static void nfsd4_layout_recall_retry(struct work_struct *work)
 }
 
 /*
- * The client can still write through its layouts while it has no backchannel,
+ * The client can still write through its layouts while a recall cannot be sent,
  * so keep the recall. Retry once a second, like the first retry of the fence
  * worker, until the layouts are returned or the client is fenced.
  */
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 7f91405f3f8f..dcbc27c2648b 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3942,6 +3942,7 @@ nfsd4_cb_notify_prepare(struct nfsd4_callback *cb)
 	}
 	if (!error) {
 		ncn->ncn_nf_cnt = count;
+		ncn->ncn_undelivered = true;
 		nfsd_file_put(nf);
 		return true;
 	}
@@ -3958,6 +3959,8 @@ nfsd4_cb_notify_done(struct nfsd4_callback *cb,
 	struct nfsd4_cb_notify *ncn = container_of(cb, struct nfsd4_cb_notify, ncn_cb);
 	struct nfs4_delegation *dp = container_of(ncn, struct nfs4_delegation, dl_cb_notify);
 
+	ncn->ncn_undelivered = false;
+
 	if (dp->dl_stid.sc_status)
 		return 1;
 
@@ -3973,6 +3976,8 @@ nfsd4_cb_notify_done(struct nfsd4_callback *cb,
 
 	switch (task->tk_status) {
 	case -NFS4ERR_DELAY:
+		/* The restarted call carries the same events. */
+		ncn->ncn_undelivered = true;
 		rpc_delay(task, 2 * HZ);
 		return 0;
 	default:
@@ -3994,6 +3999,16 @@ nfsd4_cb_notify_release(struct nfsd4_callback *cb)
 	struct nfs4_delegation *dp =
 			container_of(ncn, struct nfs4_delegation, dl_cb_notify);
 
+	/*
+	 * The dequeued events are lost, so recall the delegation. On rpciod, a
+	 * later ->prepare can already have set ncn_undelivered.
+	 */
+	if (current_work() == &cb->cb_work && ncn->ncn_undelivered) {
+		ncn->ncn_undelivered = false;
+		if (!dp->dl_stid.sc_status)
+			nfsd_break_one_deleg(dp);
+	}
+
 	/*
 	 * Drain events that arrived while this callback was in flight, but
 	 * don't requeue against a revoked delegation: there's no point in
@@ -7476,6 +7491,7 @@ nfs4_open_delegation(struct svc_rqst *rqstp, struct nfsd4_open *open,
 	int status = 0;
 	int cb_up;
 
+	nfsd4_retry_probe(clp);
 	cb_up = nfsd4_cb_channel_good(oo->oo_owner.so_client);
 	open->op_recall = false;
 	switch (open->op_claim_type) {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 3e2349738d54..fca404d1ecf1 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -107,6 +107,8 @@ struct nfsd4_callback {
 #define NFSD4_CALLBACK_RUNNING		(0)
 #define NFSD4_CALLBACK_WAKE		(1)
 #define NFSD4_CALLBACK_REQUEUE		(2)
+/* Still set in the release callback when no rpc_task was allocated */
+#define NFSD4_CALLBACK_UNSENT		(3)
 	unsigned long cb_flags;
 	const struct nfsd4_callback_ops *cb_ops;
 	struct work_struct cb_work;
@@ -124,8 +126,8 @@ struct nfsd4_callback_ops {
 	void (*release)(struct nfsd4_callback *cb);
 	/*
 	 * Called when @cb cannot be sent because the client has no backchannel
-	 * or is in courtesy state. Return true to keep @cb, then requeue it
-	 * with nfsd4_queue_cb().
+	 * or is in courtesy state, or because no rpc_task could be allocated.
+	 * Return true to keep @cb, then requeue it with nfsd4_queue_cb().
 	 */
 	bool (*undelivered)(struct nfsd4_callback *cb);
 	uint32_t opcode;
@@ -280,6 +282,7 @@ struct nfsd4_cb_notify {
 	struct notify4			*ncn_nf;	// array of notify4's to be sent
 	u32				*ncn_masks;	// host-order notify_mask backing for ncn_nf[]
 	bool				ncn_encode_err;	// did encoding fail?
+	bool				ncn_undelivered; // events dequeued, not yet delivered
 	struct nfsd4_callback		ncn_cb;		// notify4 callback
 };
 
@@ -611,6 +614,8 @@ struct nfs4_client {
 #define NFSD4_CLIENT_CONFIRMED		(4)	/* client is confirmed */
 #define NFSD4_CLIENT_CB_FLAG_MASK	(1 << NFSD4_CLIENT_CB_UPDATE | \
 					 1 << NFSD4_CLIENT_CB_KILL)
+/* nfsd4_retry_probe() resends a CB_NULL probe that got no rpc_task */
+#define NFSD4_CLIENT_CB_REPROBE		(6)
 	unsigned long		cl_flags;
 
 	struct workqueue_struct *cl_callback_wq;
@@ -971,6 +976,7 @@ extern struct nfs4_client_reclaim *nfsd4_find_reclaim_client(struct xdr_netobj n
 							struct nfsd_net *nn);
 extern __be32 nfs4_check_open_reclaim(struct nfs4_client *);
 extern void nfsd4_probe_callback(struct nfs4_client *clp);
+extern void nfsd4_retry_probe(struct nfs4_client *clp);
 extern void nfsd4_probe_callback_sync(struct nfs4_client *clp);
 extern void nfsd4_change_callback(struct nfs4_client *clp, struct nfs4_cb_conn *);
 extern void nfsd41_cb_referring_call(struct nfsd4_callback *cb,

-- 
2.56.1

