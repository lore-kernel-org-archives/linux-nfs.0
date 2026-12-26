Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299601;
	b=uXHeZIxL82ojCKaNjTPyB3Iboweq1EGTbSSDXYXS1qehk4HBXThvXISo+GIeG+BScOw+
	 d4ehMRPxzi44ZZ35a+mdqdEDWSFgL5OKC11KGpp0lw6PqyuwXqnO3fi2X598yY3Kaf+n5
	 EEiEPd/1Jhx8tvu0wfdDzLvHxWiuewE+7CLYu4cMopzTbsMFRzvEgNuoTNuGdpyO873o7
	 6iyrLvtzWggoJb+MZivh2SGABIGHRUWyW6UyT+pleT2VAh7baNXshFxBtNuKlDEUbE8nU
	 t+o6VirNOf4nXBZYHpHcJPiGlnXxZI1GEspEeQfHFCMsd78E8CT67K4man4/+y6cIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sV2YSAxIhCDTqcJprnp/LaCTOJM6IFRHxL2ILHyITzA=;
	b=y0sBA0s+JRlJ1XWlD/kHm6EDDbRXWcmvYFqW5dtEpj/t+94Ijn3Cp1/bfICsRdj00PSs
	 8myY/pgBprqUWJSGCnQ1ciB13kcbYkDb1dxCOX0S9VPLuiUPQ2GA0hO0fUBFg44SXrCzF
	 xfvCm0ZDhk8m0pfB9X7kK6IBIqZMtzP0+YsbWhmGy68xjzmUR7muyRGoOlZ5wIE7DCfIU
	 ZQPDfUZw88HylI4QNl00fi0ERV0BSwuaVDUjJoqF+0RIaLIs+yueSoMWCEKAGyHDmUJrq
	 yXEv5qcuO9Pvtt8HgOHOewW8+nmQAIt2PR3013F+yiGW5tMAVu9WWbyssnDKBWHb9XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRgQ5zCY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CB9606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 15:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRgQ5zCY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F204D1F000D9;
	Sat, 26 Dec 2026 15:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299600;
	bh=sV2YSAxIhCDTqcJprnp/LaCTOJM6IFRHxL2ILHyITzA=;
	h=From:To:Cc:Subject:Date;
	b=DRgQ5zCYeYb1HOyh3UyXdcfWmKevokoV3ZEoGhmjhhQB/+y2/Sr0+p3DZidqFW/h/
	 EpMmMhnzVBL6NnPFLa8TlbQ8cdU1xtTaLvhB+xFAy+6M21YshdT0YO5Rsj7bYveGIX
	 wWtVgTJ1Z2BjPRNJnh4lTvz4BZS1lnp/9kwFnJwDINQ/+HPV99NdiS7RI5AUxp6HMw
	 Og7imtLHbW773QETMtigtTBmgdnjF+6qDuo4RhAdt6b6fStMulOMi/iC0uaP9i5L7Q
	 D2NOMyCNW60LG2GcyYHu7BohixD7u8edCtjl/cP4qr/ddffcWyZVL052Up93k0UDGQ
	 WAn07f2M3AaeA==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	dwdnlzj@gmail.com
Subject: [PATCH 1/3] NFSD: Do not requeue a callback that rpc_call_async() released
Date: Sat, 26 Dec 2026 10:39:57 -0500
Message-ID: <20261226153959.1898064-1-cel@kernel.org>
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
not be allocated. For a CB_RECALL, the laundromat revokes the
delegation once the lease period ends, though the NFS client never
received the recall. For a CB_LAYOUTRECALL,
nfsd4_cb_layout_release() still returns the layouts, though NFSD
has neither sent the recall nor fenced the NFS client.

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
 fs/nfsd/nfs4callback.c | 41 ++++++++++++++++++++++++++++++++---------
 fs/nfsd/nfs4state.c    | 17 +++++++++++++++++
 fs/nfsd/state.h        |  4 ++++
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 6348960dd3cd..5e26b27f934f 100644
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
@@ -1355,6 +1363,24 @@ void nfsd4_probe_callback(struct nfs4_client *clp)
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
+	if (!test_and_clear_bit(NFSD4_CLIENT_CB_REPROBE, &clp->cl_flags))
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
@@ -1865,7 +1891,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 		container_of(work, struct nfsd4_callback, cb_work);
 	struct nfs4_client *clp = cb->cb_clp;
 	struct rpc_clnt *clnt;
-	int flags, ret;
+	int flags;
 
 	trace_nfsd_cb_start(clp);
 
@@ -1906,12 +1932,9 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
-	ret = rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
-			     cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
-	if (ret != 0) {
-		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
-		nfsd4_queue_cb(cb);
-	}
+	/* On failure, the release callback has already disposed of cb. */
+	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
+		       cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
 }
 
 void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 5e589d00da0b..b036765b448c 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -3933,6 +3933,7 @@ nfsd4_cb_notify_prepare(struct nfsd4_callback *cb)
 	}
 	if (!error) {
 		ncn->ncn_nf_cnt = count;
+		ncn->ncn_undelivered = true;
 		nfsd_file_put(nf);
 		return true;
 	}
@@ -3949,6 +3950,8 @@ nfsd4_cb_notify_done(struct nfsd4_callback *cb,
 	struct nfsd4_cb_notify *ncn = container_of(cb, struct nfsd4_cb_notify, ncn_cb);
 	struct nfs4_delegation *dp = container_of(ncn, struct nfs4_delegation, dl_cb_notify);
 
+	ncn->ncn_undelivered = false;
+
 	if (dp->dl_stid.sc_status)
 		return 1;
 
@@ -3964,6 +3967,8 @@ nfsd4_cb_notify_done(struct nfsd4_callback *cb,
 
 	switch (task->tk_status) {
 	case -NFS4ERR_DELAY:
+		/* The restarted call carries the same events. */
+		ncn->ncn_undelivered = true;
 		rpc_delay(task, 2 * HZ);
 		return 0;
 	default:
@@ -3985,6 +3990,17 @@ nfsd4_cb_notify_release(struct nfsd4_callback *cb)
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
@@ -7456,6 +7472,7 @@ nfs4_open_delegation(struct svc_rqst *rqstp, struct nfsd4_open *open,
 	int status = 0;
 	int cb_up;
 
+	nfsd4_retry_probe(clp);
 	cb_up = nfsd4_cb_channel_good(oo->oo_owner.so_client);
 	open->op_recall = false;
 	switch (open->op_claim_type) {
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index e6def89366f1..87898ab13c9a 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -280,6 +280,7 @@ struct nfsd4_cb_notify {
 	struct notify4			*ncn_nf;	// array of notify4's to be sent
 	u32				*ncn_masks;	// host-order notify_mask backing for ncn_nf[]
 	bool				ncn_encode_err;	// did encoding fail?
+	bool				ncn_undelivered; // events dequeued, not yet delivered
 	struct nfsd4_callback		ncn_cb;		// notify4 callback
 };
 
@@ -606,6 +607,8 @@ struct nfs4_client {
 #define NFSD4_CLIENT_CONFIRMED		(4)	/* client is confirmed */
 #define NFSD4_CLIENT_CB_FLAG_MASK	(1 << NFSD4_CLIENT_CB_UPDATE | \
 					 1 << NFSD4_CLIENT_CB_KILL)
+/* nfsd4_retry_probe() resends a CB_NULL probe that got no rpc_task */
+#define NFSD4_CLIENT_CB_REPROBE		(6)
 	unsigned long		cl_flags;
 
 	struct workqueue_struct *cl_callback_wq;
@@ -966,6 +969,7 @@ extern struct nfs4_client_reclaim *nfsd4_find_reclaim_client(struct xdr_netobj n
 							struct nfsd_net *nn);
 extern __be32 nfs4_check_open_reclaim(struct nfs4_client *);
 extern void nfsd4_probe_callback(struct nfs4_client *clp);
+extern void nfsd4_retry_probe(struct nfs4_client *clp);
 extern void nfsd4_probe_callback_sync(struct nfs4_client *clp);
 extern void nfsd4_change_callback(struct nfs4_client *clp, struct nfs4_cb_conn *);
 extern void nfsd41_cb_referring_call(struct nfsd4_callback *cb,
-- 
2.56.1

