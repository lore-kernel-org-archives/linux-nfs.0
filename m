Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473022;
	b=FDEMMjbWjEgnJJP5klM7yGMck9SQnEz8BhfEiS0oEpRTqVqgTuixi4R3Y/SIaQxqE2Pj
	 fxG0XfD1Xv+Fu0iElSAqMvJGvy62bXcl3ZflNQkjBRW9JdnTQgzkBlkfAUBTVx0gk29qB
	 66JF+bZ3w90CcOaj4Eows3cqYWGLVIvslda4cQ6cDhdHczn23dL1O3mr1jo8fakDGAfv9
	 eXpjmHd8mv2tv9QUmL1Q/2TnlNpk5qkXrTIVSdksSR2uZw7QoPQyzdj5Z8QBQ2w8cuB4j
	 Z11PRSgzKTY64QS0/d7MQvKTxVB8JSZyMlljmnUSjbHJjWnKROCGa2dCQDNzhrtvhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473022;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iW3Luo6maUfyS47SSUKTSPVYIKBpLjnsQlXrSWx/SxM=;
	b=FGGOJkzhi/qG0u4zxcFdWCFU6LPK4Hvoyc00V4ZPYGHu3W5jNS9Vk7JDwzk6W9Je3I9x
	 u6yqcROmax80PVy8aJe81z+3CYfWpt2ixKFD6wcOpNRO7ajWtAXQX2WyftrkBr+w9feRg
	 38yoC/0N1vKudmVTnvCIZm9/WrvnXkqEq5epblz+dOjD85NPW+lyg9mXNX3wbu1Co07T7
	 dAdEDsQ90vaDmrhTIsrNP/DMCWu8l1SLrwq45yr/6phokjaXhB8piw+HVJ/k2ObgmyalB
	 RTGFhAka16r/nLWu5fOAb+TSdIm9yIuw/lLArPRNUjqMqJsf1iU0eM0xdMybsigbKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVlLdHeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EC2606A685
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 15:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVlLdHeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114471F000DA;
	Mon, 28 Dec 2026 15:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473021;
	bh=iW3Luo6maUfyS47SSUKTSPVYIKBpLjnsQlXrSWx/SxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BVlLdHebVzp7g3OY/NCVcfiDb82LkNCzP8otePCGMeVQN+rVHT7Q05hBYwuRc4PjV
	 5iN0y9UYfn19vm4fMJQElER+NQ1DRGRLBGc6P/YULOE3jnFTka+KUXSVXZOEJg6Sfi
	 pVeW5VHPHlVY53PYWJBcDBneh8LQbLYuJU5V4HVb5iiriabwoa/tuPCJaxlLIFeWHW
	 UcU1oQdpHXV8NpHOx7Su/g+RVq6LZLQOUDKGbdZAkceg1Ch3tVN9EufahxAxHPRfLQ
	 UlgKDfoTvlmi8EFl46UJkwSnkfCGxkzOy487jxEbiN791RiB9zhiyC/f3pQ5DUapGp
	 fdNsA0OrcFu9Q==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 10:50:06 -0500
Subject: [PATCH v2 1/3] NFSD: Do not requeue a callback that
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
Message-Id: <20261228-nfsd-bc-fixes-v2-1-68df1f1bcbb9@kernel.org>
References: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
In-Reply-To: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=11076; i=cel@kernel.org;
 h=from:subject:message-id; bh=DDfsoJ4Ak1CxLFERVGi6COJyOf00O2c6xJ05Zq0Elio=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMoU7i9jKV11Tcf3u+XYfJwBgsu7t6b/jVGEWj
 kbwPw8g7JGJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKFOwAKCRAzarMzb2Z/
 l0HCEACm79DP37rpdlK69nbc/SUCeDqeu8dXlzpoExQRDsFmH3dw/1M/rXIq8m+S/ocFEROmHjO
 13Cg/Bb9Jrqpud51Bl70SKaeuoV1Lob6WmKEms70bC9s529WsFpjbOYapSMZ+6Cr/6bEzd3XMSk
 ++SF/HHJw1ssF77oowRZKPb1ptOlRRPGV4h+Z9tu/T3/PFA1rRmHpd20k3tyo82Dm3Ww+TlcjZa
 c9yOWKaZBfY9rx+/NW9hUeIrm2cNj0JW7I3cO3+pIOsfqESXOnx/aDThKd3OIpc1Ju8ZxRrzTa6
 HqMdBIBq9cKB6/nehWn3XurSF8dHiHxmChjKn1qNpcLLNroBlQGunavpwtOy2J/HLHTqUYYs2TQ
 hgdtOrQKKKhfUltHEhOYRjXD3X7OliQQvW7J67sauc/sKTHQuicO//IWMwdlTWUYlytA0c76uUt
 vSFfVzEMDmHV9Dwb/WvSzkxJ+7Ny8EhWq0qwN2NKnCkvvyne2Hff5ixMygGIKzoEpK+NA0fMFNl
 734tomQpRJ2SgYRPWK6ayDOuDUa2XL2hMc+Lg0dH+PKup5G67haLOsKcDszEZtERVs8kZW6fLIr
 UcYwQWYILhLX8F/NNvACPP49AqItvd1fR19vq2DVJvgeYkgrrYRFv7qKYIdRilHb6NfIPz3GM7D
 RJQMhoQkzZ+lPGg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

rpc_call_async() fails only when rpc_new_task() cannot allocate an
rpc_task, and rpc_new_task() runs the release callback before it
returns that error. nfsd4_cb_release() calls nfsd41_destroy_cb(),
which can free the object embedding the nfsd4_callback.
nfsd4_run_cb_work() then requeues that nfsd4_callback, so the
callback workqueue later runs a work item in freed memory. A
requeued probe decrements cl_cb_inflight a second time.

The allocation falls back to a GFP_NOWAIT mempool allocation and
can fail under memory pressure. The defect was found by inspection
and has not been reproduced.

Do not touch the nfsd4_callback after rpc_call_async() fails. After
the change, NFSD does not retry a CB_COMPOUND whose rpc_task could
not be allocated unless the callback has an ->undelivered method.
For a CB_RECALL, the laundromat revokes the delegation once the
lease period ends, though the NFS client never received the recall.

nfsd4_cb_layout_release() returns the layouts, and an NFS client
that never received the CB_LAYOUTRECALL can still write through
them. Set NFSD4_CALLBACK_UNSENT before rpc_call_async() and clear
the flag in nfsd4_cb_done(). When nfsd4_cb_release() finds
NFSD4_CALLBACK_UNSENT still set, call ->undelivered, as
nfsd4_run_cb_work() does for a client that has no backchannel.
nfsd4_cb_layout_undelivered() keeps the recall and retries it until
the layouts are returned or the NFS client is fenced. Set
NFSD4_CALLBACK_REQUEUE on a kept callback so the retry skips
->prepare and the recall keeps its stateid seqid.

Without an rpc_task, ->done does not run. Mark the callback channel
down in nfsd4_cb_probe_release() when cl_cb_state is still
NFSD4_CB_UNKNOWN. Set ncn_undelivered while dequeued directory
events await a reply, and recall the delegation from
nfsd4_cb_notify_release() when ncn_undelivered is still set. Make
each test only in the callback's own work item, because a release
on rpciod can race with a later probe or ->prepare. A CB_NOTIFY
that nfsd4_cb_sequence_done() abandons without calling ->done is
usually released on rpciod, and its delegation is still not
recalled.

NFSD offers a delegation to an NFSv4.0 client only after a probe
succeeds. NFSD probes an NFSv4.0 client again only at
SETCLIENTID_CONFIRM, and RENEW returns NFS4ERR_CB_PATH_DOWN only to
a client that holds a delegation. Flag a probe that got no
rpc_task, and send it when NFSD next decides whether to offer that
client a delegation. NFSD4_CLIENT_CB_REPROBE is bit 6 of cl_flags
because the stable trees that need this change still define bit 5
as NFSD4_CLIENT_UPCALL_LOCK.

Fixes: ff383e8f9440 ("nfsd: handle errors from rpc_call_async()")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c | 57 +++++++++++++++++++++++++++++++++++++++++---------
 fs/nfsd/nfs4state.c    | 17 +++++++++++++++
 fs/nfsd/state.h        | 10 +++++++--
 3 files changed, 72 insertions(+), 12 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 6348960dd3cd..7065efe4bf30 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1332,13 +1332,21 @@ static void nfsd4_cb_probe_release(void *calldata)
 {
 	struct nfs4_client *clp = container_of(calldata, struct nfs4_client, cl_cb_null);
 
+	/*
+	 * nfsd4_cb_probe_done() does not run when rpc_call_async()
+	 * fails. Outside the probe's own work item, a later probe can already
+	 * have reset cl_cb_state.
+	 */
+	if (current_work() == &clp->cl_cb_null.cb_work &&
+	    clp->cl_cb_state == NFSD4_CB_UNKNOWN) {
+		nfsd4_mark_cb_down(clp);
+		set_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags);
+	}
 	nfsd41_cb_inflight_end(clp);
 
 }
 
 static const struct rpc_call_ops nfsd4_cb_probe_ops = {
-	/* XXX: release method to ensure we set the cb channel down if
-	 * necessary on early failure? */
 	.rpc_call_done = nfsd4_cb_probe_done,
 	.rpc_release = nfsd4_cb_probe_release,
 };
@@ -1355,6 +1363,26 @@ void nfsd4_probe_callback(struct nfs4_client *clp)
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
+	nfsd4_mark_cb_state(clp, NFSD4_CB_UNKNOWN);
+	nfsd4_run_cb(&clp->cl_cb_null);
+}
+
 void nfsd4_probe_callback_sync(struct nfs4_client *clp)
 {
 	nfsd4_probe_callback(clp);
@@ -1693,6 +1721,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	struct nfs4_client *clp = cb->cb_clp;
 
 	trace_nfsd_cb_rpc_done(clp);
+	clear_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags);
 
 	if (!clp->cl_minorversion) {
 		/*
@@ -1738,8 +1767,17 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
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
+		/* ->prepare has already run for the call the retry sends. */
+		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
+		return;
+	}
 
 	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
@@ -1865,7 +1903,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 		container_of(work, struct nfsd4_callback, cb_work);
 	struct nfs4_client *clp = cb->cb_clp;
 	struct rpc_clnt *clnt;
-	int flags, ret;
+	int flags;
 
 	trace_nfsd_cb_start(clp);
 
@@ -1906,12 +1944,11 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
-	ret = rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
-			     cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
-	if (ret != 0) {
-		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
-		nfsd4_queue_cb(cb);
-	}
+	if (cb->cb_ops)
+		set_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags);
+	/* On failure, the release callback has already disposed of cb. */
+	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
+		       cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
 }
 
 void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 7f91405f3f8f..f6eddbc15449 100644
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
@@ -3994,6 +3999,17 @@ nfsd4_cb_notify_release(struct nfsd4_callback *cb)
 	struct nfs4_delegation *dp =
 			container_of(ncn, struct nfs4_delegation, dl_cb_notify);
 
+	/*
+	 * The events ->prepare dequeued are lost, so recall the delegation as
+	 * ->done does. Outside the callback's own work item, ->prepare for a
+	 * later batch can already have set ncn_undelivered.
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
@@ -7476,6 +7492,7 @@ nfs4_open_delegation(struct svc_rqst *rqstp, struct nfsd4_open *open,
 	int status = 0;
 	int cb_up;
 
+	nfsd4_retry_probe(clp);
 	cb_up = nfsd4_cb_channel_good(oo->oo_owner.so_client);
 	open->op_recall = false;
 	switch (open->op_claim_type) {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 3e2349738d54..70216ba7a74b 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -107,6 +107,8 @@ struct nfsd4_callback {
 #define NFSD4_CALLBACK_RUNNING		(0)
 #define NFSD4_CALLBACK_WAKE		(1)
 #define NFSD4_CALLBACK_REQUEUE		(2)
+/* Still set in nfsd4_cb_release() when no rpc_task was allocated */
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

