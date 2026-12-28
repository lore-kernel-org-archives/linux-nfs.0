Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473023;
	b=Usybr1tnSlI4GtmFl3O8I41IEIjl5WtUKfD0WcdcMkIh8Uz++J1Mlvg4gUPQlPhTp/Em
	 9yHgT/9nY0hXbMzXf5PcOwYpZAHdV4C4s58L7PfetJ38LKgBkckumec2HeV2HaDIf4P1U
	 sXNxqptSxOJruxKlYx+0EJcYbjc82el+bS/aIQhp1FHeaV4kCDsZPLd2ha5PtESx8gVcY
	 Rn0ysqEnfIlmzWx1O4BbWYsDyz9gBzEypOR2RSZZxXVrHt+mqlokwVfJa43BQh0ivg6r9
	 v4Oeov6fSPBuhu3ZNQh9p3axMfhnHfVqdy+OD0d+9edldXcOyWurlmyj9YGWWdvfqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xCUk45GvctAnwvqU86WYqklNHUL8HYl/2imPVDOOnj4=;
	b=NYfaQnP8PSZSLx1b0EZyJShkZ8tSC7BRLnXLfOffPQHZ9fUJ2rwxHkzFG9g65t5Utu2D
	 9l4V3l+xPYTgSZ4BRR3V6dIJNjj6AQhIHdjG7htVAWRpFZbc5HWlcbAv7xnJRTrpbcZrz
	 thaNVEzhCar4eyydnBS79Q4hIq60LRy//xzGqPs412Or7EoJoS2MVAMURBZp16fvE/UkV
	 HOqupmC2MxTcJ1Nr+buoIFgVLJsgsDoSvLdvE30NeAG76Qa/jH3MO6mqe4NzZS6gVJ+kR
	 7EojeLfnE1Qz/Tl8e2qHIIq44KQnusLjwGK6mVQt7rgWzvZFKaomHon4SXpFU//83BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcgfUWFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF797606A689
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcgfUWFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029221F000E8;
	Mon, 28 Dec 2026 15:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473023;
	bh=xCUk45GvctAnwvqU86WYqklNHUL8HYl/2imPVDOOnj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LcgfUWFXC13kSBMMp2FI8K7jeEdUbsFBZrs6KZk6rGV8qqNY6sKwVSCno+MNmd9LC
	 TG1buLmI0ble+318sXrIiSHPY2oaqiNYSBZsKGgo9I12diikhoMOGRo7s6Yhr/1pgT
	 +vnCqZt2vQZQRTU/+3QYNHk2EwGf2qEeN6MIyO8NeKRyHAgbgWw98XS5OIdxDgPmgS
	 U54YWKJsaijP8MXg4PrAwsFxQ7ccXWkJzpY1dkEDySqYfMVrirR3c43tGTqnCbKZt+
	 BF3X+7uROrnJiFrWmHOJQNeXxvLbXMSg2VPldSX//2pA9ix0vy7o6fYbmx++ufLUpc
	 GtkG2VP/osLTg==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 10:50:08 -0500
Subject: [PATCH v2 3/3] NFSD: Wait for callback RPCs before releasing the
 backchannel svc_xprt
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
Message-Id: <20261228-nfsd-bc-fixes-v2-3-68df1f1bcbb9@kernel.org>
References: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
In-Reply-To: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=11478; i=cel@kernel.org;
 h=from:subject:message-id; bh=H7lBVIsNA5oe3M2zxk9/rNNB8cIr/vndxXt5E5XSZQ8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMoU7BTmXWBxIh2g7zaMVtYihyuXFj5vpUM2Ua
 kCVE5yC1KKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKFOwAKCRAzarMzb2Z/
 l/PbD/9XmiWn2khVgSQRLxlimSXGWAjj1VLIqmgDeCmkP6j8OUXWO2wD86CmOqIlzoES+JACsjJ
 LedT9jfYxtFMVUz2PccLhua3MCZ9uYUgVhj9U0ooHVTFISJQNfXXVW0MYREvo+7MnPIdmryBKkW
 1ZqmACBryKmjrRpxIfZSmR+/kg9WkaxeVdNuR/UY5cuQG4QwHOlN86/CqJoC3wlmqOqRTf/zSkT
 Nw5oXADyEZRnrfMbOX8cpWSjOrdE0UDbJ8tbTQK6NyTWSwjLGUpPwELONewhkvUFuU8XOY8fKIO
 ibz8ApJHjX1oCOC9LdQF0jn0w2BvJSiOsr1Ld8qBY+7Q8oXYpvzbZsNdJVnHrB9b4ehhyU5s5+7
 ZGhYWpjU86E193C+qF1NSAUtKXLLhBYeQvJ+S1xc6DqA8LksGL/UNoxeXDqSelGBGFv9oLh62ss
 ENBI/RBT257UY4tANXsNVuy4B/CODBgGhfc0gzSREs6VpU6qCBqF3eT3k29t+9NhSHH7VvRWYhJ
 4nKFpE0LdsW7aufdKhH6bWv+Lvrt2/BuaSoRUsBBcBezDNJcrUPyYGk5cjUJnSDH8qUVyOKiQ5r
 QPX5/mMHhshR8sNNWZTzXY/huJX9obnPcOv4zbZLg9gpd7kHnxU3WlEF2bI/rtOAwiyIoPr+mTC
 FslGhZKHMD/mCaA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

bc_send_request() uses the svc_xprt named by rpc_xprt->bc_xprt without
taking a reference. The reference in cl_cb_conn.cb_xprt keeps that
svc_xprt valid, and nfsd4_process_cb_update() puts the reference once
rpc_shutdown_client() returns. Commit e0537c9f828d ("SUNRPC: only put
task on cl_tasks list after the RPC call slot is reserved.") made
rpc_shutdown_client() wait at most one second for an rpc_task that has
not yet reserved an rpc_rqst. A callback that reserves its rpc_rqst
after rpc_shutdown_client() gives up can call bc_send_request() when
the svc_xprt has already been freed.

The window was found by code inspection and has not been reproduced.
The connection has to close after the late rpc_task finds the rpc_xprt
connected.

Count each nfs4_client's callback rpc_tasks, and wait until the count
is zero before calling rpc_shutdown_client(). Record each callback's
rpc_task when the rpc_task first runs nfsd4_cb_prepare(), and signal
each recorded rpc_task. Have nfsd4_cb_prepare() end an rpc_task that
starts later instead of letting it wait for a session slot. NFSD
requeues a callback ended either way, as it does when there is no
session. NFSv4.0 callbacks do not use a svc_xprt, so shutdown of an
NFSv4.0 callback client does not change.

Drop the record in nfsd4_cb_done() when the rpc_task is not restarted,
because rpc_release_task() clears tk_client before nfsd4_cb_release()
runs, and rpc_signal_task() reads tk_client. Increment the count
before rpc_call_async(), because rpc_call_async() runs
nfsd4_cb_release() when the rpc_task allocation fails. Decrement the
count in nfsd4_cb_release() ahead of the NFSD4_CALLBACK_UNSENT test,
because nfsd4_cb_release() returns from that test when ->undelivered
keeps the callback. nfsd4_cb_done() clears NFSD4_CALLBACK_UNSENT for
an rpc_task that NFSD ends during shutdown, so after the change
nfsd4_cb_release() requeues that rpc_task's callback.

rpc_killall_tasks() does not reach an rpc_task that waits on
xprt->backlog for an rpc_rqst, and every nfs4_client with a session on
the connection shares that queue. A loop that relies on
rpc_killall_tasks() waits for the callbacks of those other
nfs4_clients to time out. nfsd4_probe_callback_sync() flushes
cl_callback_wq, so an nfsd thread processing CREATE_SESSION,
BIND_CONN_TO_SESSION, or DESTROY_SESSION waits as long. Export
rpc_signal_task() so that NFSD can end an rpc_task on any queue.

The wait does not have a time limit, since giving up would release the
svc_xprt under a running rpc_task.

Fixes: e0537c9f828d ("SUNRPC: only put task on cl_tasks list after the RPC call slot is reserved.")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c | 89 ++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfsd/nfs4state.c    |  1 +
 fs/nfsd/state.h        | 10 ++++++
 net/sunrpc/sched.c     |  8 +++++
 4 files changed, 105 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index d7f4350417bc..65e39ca6d789 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1201,6 +1201,39 @@ static void nfsd41_cb_inflight_end(struct nfs4_client *clp)
 	atomic_dec_and_wake_up(&clp->cl_cb_inflight);
 }
 
+static void nfsd4_cb_task_end(struct nfs4_client *clp)
+{
+	atomic_dec_and_wake_up(&clp->cl_cb_tasks);
+}
+
+/*
+ * nfsd4_cb_prepare() tests NFSD4_CLIENT_CB_SHUTDOWN after cl_lock is dropped
+ * here, so a task that nfsd4_end_cb_tasks() does not find on cl_cb_task_list
+ * sees the flag.
+ */
+static void nfsd4_cb_task_track(struct nfsd4_callback *cb,
+				struct rpc_task *task)
+{
+	struct nfs4_client *clp = cb->cb_clp;
+
+	spin_lock(&clp->cl_lock);
+	if (list_empty(&cb->cb_task_link)) {
+		cb->cb_task = task;
+		list_add(&cb->cb_task_link, &clp->cl_cb_task_list);
+	}
+	spin_unlock(&clp->cl_lock);
+}
+
+static void nfsd4_cb_task_untrack(struct nfsd4_callback *cb)
+{
+	struct nfs4_client *clp = cb->cb_clp;
+
+	spin_lock(&clp->cl_lock);
+	list_del_init(&cb->cb_task_link);
+	cb->cb_task = NULL;
+	spin_unlock(&clp->cl_lock);
+}
+
 static void nfsd41_cb_inflight_wait_complete(struct nfs4_client *clp)
 {
 	wait_var_event(&clp->cl_cb_inflight,
@@ -1336,6 +1369,9 @@ static void nfsd4_cb_probe_release(void *calldata)
 {
 	struct nfs4_client *clp = container_of(calldata, struct nfs4_client, cl_cb_null);
 
+	/* nfsd41_cb_inflight_end() can let the nfs4_client be freed */
+	nfsd4_cb_task_end(clp);
+
 	/*
 	 * nfsd4_cb_probe_done() does not run when rpc_call_async()
 	 * fails. Outside the probe's own work item, a later probe can already
@@ -1615,7 +1651,9 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
 	cb->cb_seq_status = 1;
 	cb->cb_status = 0;
 	if (minorversion) {
-		if (!rcu_access_pointer(clp->cl_cb_session)) {
+		nfsd4_cb_task_track(cb, task);
+		if (test_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags) ||
+		    !rcu_access_pointer(clp->cl_cb_session)) {
 			rpc_exit(task, -EIO);
 			return;
 		}
@@ -1740,7 +1778,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 		if (RPC_SIGNALLED(task))
 			nfsd4_requeue_cb(task, cb);
 	} else if (!nfsd4_cb_sequence_done(task, cb)) {
-		return;
+		goto out;
 	}
 
 	if (cb->cb_status) {
@@ -1754,7 +1792,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	case 0:
 		task->tk_status = 0;
 		rpc_restart_call_prepare(task);
-		return;
+		goto out;
 	case 1:
 		switch (task->tk_status) {
 		case -EIO:
@@ -1766,6 +1804,14 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	default:
 		BUG();
 	}
+out:
+	/*
+	 * A task with a NULL tk_action is finished. rpc_release_task() clears
+	 * task->tk_client before nfsd4_cb_release() runs, and rpc_signal_task()
+	 * reads tk_client.
+	 */
+	if (clp->cl_minorversion && !task->tk_action)
+		nfsd4_cb_task_untrack(cb);
 }
 
 static void nfsd4_cb_release(void *calldata)
@@ -1775,6 +1821,8 @@ static void nfsd4_cb_release(void *calldata)
 
 	trace_nfsd_cb_rpc_release(clp);
 
+	nfsd4_cb_task_end(clp);
+
 	if (test_and_clear_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags) &&
 	    !test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags) &&
 	    cb->cb_ops->undelivered && cb->cb_ops->undelivered(cb)) {
@@ -1829,6 +1877,36 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
 	return NULL;
 }
 
+/*
+ * rpc_shutdown_client() gives up after one second on an rpc_task that is not
+ * on cl_tasks. Such a task can still use the svc_xprt, so end every callback
+ * task before the caller releases cb_xprt. cl_callback_wq is ordered, so no
+ * task starts during the loop.
+ *
+ * rpc_killall_tasks() does not reach a task that waits on xprt->backlog for
+ * an rpc_rqst. Every nfs4_client on the connection shares that queue, so
+ * signal each task directly.
+ */
+static void nfsd4_end_cb_tasks(struct nfs4_client *clp)
+{
+	struct nfsd4_callback *cb;
+
+	set_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags);
+	while (atomic_read(&clp->cl_cb_tasks)) {
+		spin_lock(&clp->cl_lock);
+		list_for_each_entry(cb, &clp->cl_cb_task_list, cb_task_link)
+			rpc_signal_task(cb->cb_task);
+		spin_unlock(&clp->cl_lock);
+		/*
+		 * __rpc_restart_call() clears tk_rpc_status, so a task
+		 * restarting in nfsd4_cb_done() can lose the signal.
+		 */
+		wait_var_event_timeout(&clp->cl_cb_tasks,
+				       !atomic_read(&clp->cl_cb_tasks), HZ);
+	}
+	clear_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags);
+}
+
 /*
  * Note there isn't a lot of locking in this code; instead we depend on
  * the fact that it is run from clp->cl_callback_wq, which won't run two
@@ -1860,6 +1938,8 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
 	 */
 	if (clp->cl_cb_client) {
 		trace_nfsd_cb_bc_shutdown(clp, cb);
+		if (clp->cl_cb_conn.cb_xprt)
+			nfsd4_end_cb_tasks(clp);
 		rpc_shutdown_client(clp->cl_cb_client);
 		clp->cl_cb_client = NULL;
 		put_cred(clp->cl_cb_cred);
@@ -1950,6 +2030,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
 	if (cb->cb_ops)
 		set_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags);
+	atomic_inc(&clp->cl_cb_tasks);
 	/* On failure, the release callback has already disposed of cb. */
 	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
 		       cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
@@ -1967,6 +2048,8 @@ void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
 	INIT_WORK(&cb->cb_work, nfsd4_run_cb_work);
 	cb->cb_status = 0;
 	cb->cb_held_slot = -1;
+	cb->cb_task = NULL;
+	INIT_LIST_HEAD(&cb->cb_task_link);
 	cb->cb_nr_referring_call_list = 0;
 	INIT_LIST_HEAD(&cb->cb_referring_call_list);
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index f6eddbc15449..b96c90d7a288 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2780,6 +2780,7 @@ static struct nfs4_client *alloc_client(struct xdr_netobj name,
 	mutex_init(&clp->cl_fence_mutex);
 #endif
 	INIT_LIST_HEAD(&clp->async_copies);
+	INIT_LIST_HEAD(&clp->cl_cb_task_list);
 	spin_lock_init(&clp->async_lock);
 	spin_lock_init(&clp->cl_lock);
 	rpc_init_wait_queue(&clp->cl_cb_waitq, "Backchannel slot table");
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 70216ba7a74b..b322ac919836 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -118,6 +118,10 @@ struct nfsd4_callback {
 
 	int cb_nr_referring_call_list;
 	struct list_head cb_referring_call_list;
+
+	/* cb_clp->cl_lock protects cb_task and cb_task_link */
+	struct rpc_task *cb_task;
+	struct list_head cb_task_link;
 };
 
 struct nfsd4_callback_ops {
@@ -616,6 +620,8 @@ struct nfs4_client {
 					 1 << NFSD4_CLIENT_CB_KILL)
 /* nfsd4_retry_probe() resends a CB_NULL probe that got no rpc_task */
 #define NFSD4_CLIENT_CB_REPROBE		(6)
+/* While set, nfsd4_cb_prepare() ends each callback rpc_task with -EIO */
+#define NFSD4_CLIENT_CB_SHUTDOWN	(7)
 	unsigned long		cl_flags;
 
 	struct workqueue_struct *cl_callback_wq;
@@ -655,6 +661,10 @@ struct nfs4_client {
 	struct list_head	async_copies;	/* list of async copies */
 	spinlock_t		async_lock;	/* lock for async copies */
 	atomic_t		cl_cb_inflight;	/* Outstanding callbacks */
+	/* Callback rpc_tasks not yet released */
+	atomic_t		cl_cb_tasks;
+	/* Callbacks whose rpc_task has run nfsd4_cb_prepare(), under cl_lock */
+	struct list_head	cl_cb_task_list;
 
 	unsigned int		cl_state;
 	atomic_t		cl_delegs_in_recall;
diff --git a/net/sunrpc/sched.c b/net/sunrpc/sched.c
index 016f16ca5779..c4b408413e5e 100644
--- a/net/sunrpc/sched.c
+++ b/net/sunrpc/sched.c
@@ -854,6 +854,13 @@ void rpc_exit_task(struct rpc_task *task)
 	}
 }
 
+/**
+ * rpc_signal_task - end an rpc_task with -ERESTARTSYS
+ * @task: task to end; rpc_release_task() does not start on it during the call
+ *
+ * Wakes @task when it sleeps on an rpc_wait_queue. Has no effect on a task
+ * that is not active or that already carries an RPC status.
+ */
 void rpc_signal_task(struct rpc_task *task)
 {
 	struct rpc_wait_queue *queue;
@@ -868,6 +875,7 @@ void rpc_signal_task(struct rpc_task *task)
 	if (queue)
 		rpc_wake_up_queued_task(queue, task);
 }
+EXPORT_SYMBOL_GPL(rpc_signal_task);
 
 void rpc_task_try_cancel(struct rpc_task *task, int error)
 {

-- 
2.56.1

