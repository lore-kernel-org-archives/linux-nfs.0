Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660528;
	b=ckrpVupHww5FDE4NgRyeOYU4Job81pbI5FjWgxyYBv4L1Hk5wAKnE7hqtOI+P6nTYRen
	 HhfviS8uGih1Ix8JjfUXqxKz1DQ8Pk9JI1ZQD/bmcFBiYQCSedmcBuqGFgIfmZ4jdPyu0
	 Q7IrZkad8nGYpFB47bWMvOgjYyO43HXJayHAKGUfd1AAbM/g4ydhxmvNHKJdtlvR6LPyF
	 5Uc0/a4Ra870r4OeSPyZa2qLrv2V5DQ4an7ykEnBq/d+iCwvxYpvGqXGEMybh6cDz2Anh
	 Q6HF9XNB3Q7EQgE3o4ijRH8tVj5AtLxwIBDGt204F2M6YTgHFpW5ngJ0zfhtHnnn3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660528;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iBieqqkxfT8O/a6qYSz0jbRFpEiyqB+qmdqsuTEbLWk=;
	b=wN1dk8KKRbKgvgdAFtB4GBp/++EQsY3F1otPSsL548wItksg6HU2QBSXn56Q7DhByjza
	 PmgXpOCTp90wwO9Apgi4f+K6Qn53V8CWunaVGfEs32OfJ/Z92k0dWpewv7vqlkwrudCTp
	 9VqJmr45X5gTbDcmpKfP2/tHmIPZPBxwliWmVfOXvo2cDxXyNaST+f+PRdH1jNU3V9gz0
	 nk2axsqsSuUZUPlHCxt6wcVrJkDi5TuJxLFd2mlaZLNJiHPn2V6p9Z6b0vkfujTcqNvd1
	 1wR+64tbd/TUftN7XukTCVcc6hh+C+YYPC5Qhfq9S3MWbSqJfKj/Rwf73IZemm/UdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YK4fQX6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4F9606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK4fQX6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F7D1F000DE;
	Wed, 30 Dec 2026 19:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660528;
	bh=iBieqqkxfT8O/a6qYSz0jbRFpEiyqB+qmdqsuTEbLWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YK4fQX6/e8zGu/nKLqSp0exn9/ouduvQMQ0pL8xDzixtObUvescN3Nn/MVaUOKx8j
	 xMw+T03XVA8rbcD1ZJfFHY6jHS27KVZ38JNe5R4QlDWOCsET4uQ0gMv9WTvtT+jZHG
	 dmQTOxqNXW7zsIZUu2lao/3My42pnS4z7x5PLfNl6438/ToqkPOuKqODCwxmAGiWMf
	 KfbypzJBKEhKm0fCDUz+Ui9sRBfC+MIYNuJBqVqXclIvyegImB2ExTA8Ivc6Zg5aWY
	 m77fLKrVYSDceopl3Ac/EbWltIchhuT7ZLwWyHkVwntOY9uVumN9J0aUAoyyGlVZAX
	 dduXct9K7vwlA==
From: Chuck Lever <cel@kernel.org>
Date: Wed, 30 Dec 2026 14:55:17 -0500
Subject: [PATCH v3 3/5] NFSD: Wait for callback RPCs before releasing the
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
Message-Id: <20261230-nfsd-bc-fixes-v3-3-2260221d95e2@kernel.org>
References: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
In-Reply-To: <20261230-nfsd-bc-fixes-v3-0-2260221d95e2@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=9950; i=cel@kernel.org;
 h=from:subject:message-id; bh=JF2tDAGn51KppSGyxgdClUrPntn5AmvYbq2vRYODLB0=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrNWGreZ9VwDFrhqI7/4B3ljsOKftZMW6Uo2bup
 ZwyOp34aOmJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazVhqwAKCRAzarMzb2Z/
 l9bKD/0XeA3eIZ+1NoCnrYbPCdhOQD4xoYOI+nXUchfbgLGNi/68+KXsMJbBSbjauXToDUTOIil
 8UHrktaNbsvkV1VUEt+1s+ySPYa1LXMyfndlsVB3ETistFE4Fbj1DMgJHEFqW/nEIqPtWgjm9wi
 YkDYd7RDdKJf2S5o3b3Aeg7ashnAQhRu76YvZwnYm/vzKLeYtJ0+4ACKzn8ZAagyjRkmNGAuxJ+
 kiDDCxBIZWLcx+8dCBrHxP43dnLHi+eRupiJJd1kFLy0uSxqCxczSJ/I4THXRbTVk5Aqx2c4m0i
 za6tpjEB5VxcY+MHmRA7Zo8PalgrpawpF9gP9E4tUHaWE2OZ2QR2IhnUllJURcGNGgkUvTl8gWJ
 A5mJTHvR5ovTNT0CDIg9JW3gxa6ekN6s+aBkfmkshWkh3algD4Oe/FnxX7y23/XUmMYPSu61vYt
 HmyiSwmo8NWDQKZaDGMDybMDU1qVLDNH41GcMVAbXxmr55sTo3TEiKCA23iPK3/kaot1EhT6Lk0
 3UZUDidgkNmIpeei7t5zC96khEkoC7SoozldFI4QzwACI758EG59IRYkcFE+7eWqv7au6v1qiLv
 pTk/DqNhFjr0Kg/a6ikHfn7+bciGnm5WEBfC0xWtYsQjVDpPa3nXDxWQ6UABy9EEuRADD9uGA37
 MMSjlYG98rFERGA==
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
the svc_xprt has already been freed. The window was found by code
inspection and has not been reproduced.

rpc_killall_tasks() does not reach such an rpc_task either. The
rpc_task can wait on xprt->backlog until the callbacks of other
nfs4_clients with sessions on the connection time out. An nfsd thread
processing CREATE_SESSION, BIND_CONN_TO_SESSION, or DESTROY_SESSION
flushes cl_callback_wq, so the nfsd thread would wait as long.

Count each nfs4_client's callback rpc_tasks, and wait without a time
limit for the count to reach zero before calling
rpc_shutdown_client(). Export rpc_signal_task() so that NFSD can end
an rpc_task on any queue. After the change, NFSD requeues a callback
ended by the shutdown, unless the nfs4_client is being destroyed.

Fixes: e0537c9f828d ("SUNRPC: only put task on cl_tasks list after the RPC call slot is reserved.")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfs4callback.c | 79 ++++++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfsd/nfs4state.c    |  1 +
 fs/nfsd/state.h        | 10 +++++++
 net/sunrpc/sched.c     | 13 +++++++++
 4 files changed, 100 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 7e677fb08e4b..5c268184b88f 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1201,6 +1201,38 @@ static void nfsd41_cb_inflight_end(struct nfs4_client *clp)
 	atomic_dec_and_wake_up(&clp->cl_cb_inflight);
 }
 
+static void nfsd4_cb_task_end(struct nfs4_client *clp)
+{
+	atomic_dec_and_wake_up(&clp->cl_cb_tasks);
+}
+
+/*
+ * nfsd4_cb_prepare() tests NFSD4_CLIENT_CB_SHUTDOWN after cl_lock is dropped,
+ * so a task that nfsd4_end_cb_tasks() misses sees the flag.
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
@@ -1335,6 +1367,8 @@ static void nfsd4_cb_probe_release(void *calldata)
 {
 	struct nfs4_client *clp = container_of(calldata, struct nfs4_client, cl_cb_null);
 
+	/* clp can be freed once nfsd41_cb_inflight_end() runs */
+	nfsd4_cb_task_end(clp);
 	nfsd41_cb_inflight_end(clp);
 
 }
@@ -1605,7 +1639,9 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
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
@@ -1730,7 +1766,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 		if (RPC_SIGNALLED(task))
 			nfsd4_requeue_cb(task, cb);
 	} else if (!nfsd4_cb_sequence_done(task, cb)) {
-		return;
+		goto out;
 	}
 
 	if (cb->cb_status) {
@@ -1744,7 +1780,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	case 0:
 		task->tk_status = 0;
 		rpc_restart_call_prepare(task);
-		return;
+		goto out;
 	case 1:
 		switch (task->tk_status) {
 		case -EIO:
@@ -1756,6 +1792,13 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	default:
 		BUG();
 	}
+out:
+	/*
+	 * Untrack a finished task before rpc_release_task() clears tk_client,
+	 * which rpc_signal_task() reads.
+	 */
+	if (clp->cl_minorversion && !task->tk_action)
+		nfsd4_cb_task_untrack(cb);
 }
 
 static void nfsd4_cb_release(void *calldata)
@@ -1765,6 +1808,8 @@ static void nfsd4_cb_release(void *calldata)
 
 	trace_nfsd_cb_rpc_release(clp);
 
+	nfsd4_cb_task_end(clp);
+
 	if (test_and_clear_bit(NFSD4_CALLBACK_UNSENT, &cb->cb_flags) &&
 	    !test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags) &&
 	    cb->cb_ops->undelivered && cb->cb_ops->undelivered(cb)) {
@@ -1819,6 +1864,29 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
 	return NULL;
 }
 
+/*
+ * rpc_shutdown_client() gives up after one second on a task that is not on
+ * cl_tasks, and such a task can still use the svc_xprt. rpc_killall_tasks()
+ * does not reach a task that has not yet reserved an rpc_rqst, so signal each
+ * task directly. cl_callback_wq is ordered, so the loop sees no new tasks.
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
+		/* A restart in nfsd4_cb_done() can discard the signal. */
+		wait_var_event_timeout(&clp->cl_cb_tasks,
+				       !atomic_read(&clp->cl_cb_tasks), HZ);
+	}
+	clear_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags);
+}
+
 /*
  * Note there isn't a lot of locking in this code; instead we depend on
  * the fact that it is run from clp->cl_callback_wq, which won't run two
@@ -1853,6 +1921,8 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
 	 */
 	if (clp->cl_cb_client) {
 		trace_nfsd_cb_bc_shutdown(clp, cb);
+		if (clp->cl_cb_conn.cb_xprt)
+			nfsd4_end_cb_tasks(clp);
 		rpc_shutdown_client(clp->cl_cb_client);
 		clp->cl_cb_client = NULL;
 		put_cred(clp->cl_cb_cred);
@@ -1941,6 +2011,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
+	atomic_inc(&clp->cl_cb_tasks);
 	if (!cb->cb_ops) {
 		/* nfsd4_cb_probe_release() drops the count that pins clp. */
 		nfsd41_cb_inflight_begin(clp);
@@ -1976,6 +2047,8 @@ void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
 	INIT_WORK(&cb->cb_work, nfsd4_run_cb_work);
 	cb->cb_status = 0;
 	cb->cb_held_slot = -1;
+	cb->cb_task = NULL;
+	INIT_LIST_HEAD(&cb->cb_task_link);
 	cb->cb_nr_referring_call_list = 0;
 	INIT_LIST_HEAD(&cb->cb_referring_call_list);
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index dcbc27c2648b..e88bf6301e8e 100644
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
index fca404d1ecf1..baa92aad7e4f 100644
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
+	/* Callbacks with an unfinished rpc_task to signal; cl_lock protects */
+	struct list_head	cl_cb_task_list;
 
 	unsigned int		cl_state;
 	atomic_t		cl_delegs_in_recall;
diff --git a/net/sunrpc/sched.c b/net/sunrpc/sched.c
index 016f16ca5779..227c7e75c1a4 100644
--- a/net/sunrpc/sched.c
+++ b/net/sunrpc/sched.c
@@ -854,6 +854,18 @@ void rpc_exit_task(struct rpc_task *task)
 	}
 }
 
+/**
+ * rpc_signal_task - signal an rpc_task to exit with -ERESTARTSYS
+ * @task: task to signal; the caller keeps it allocated and its tk_client
+ *	  valid during the call
+ *
+ * Wakes @task when it sleeps on an rpc_wait_queue. Does not wait for @task to
+ * exit. Has no effect on a task that is not active or that already carries an
+ * RPC status. Restarting the RPC discards the signal.
+ *
+ * Context: does not sleep. Takes and releases the lock of the rpc_wait_queue
+ *	    that @task sleeps on.
+ */
 void rpc_signal_task(struct rpc_task *task)
 {
 	struct rpc_wait_queue *queue;
@@ -868,6 +880,7 @@ void rpc_signal_task(struct rpc_task *task)
 	if (queue)
 		rpc_wake_up_queued_task(queue, task);
 }
+EXPORT_SYMBOL_GPL(rpc_signal_task);
 
 void rpc_task_try_cancel(struct rpc_task *task, int error)
 {

-- 
2.56.1

