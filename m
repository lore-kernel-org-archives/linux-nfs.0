Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299602;
	b=bCsVvw2y16d6cvpAoPUcUGgnlG3sWIuQ8mmASEjEfitaL7vmUhdGIw4kQrzmVPsRtSjf
	 FWue38vkKzULXPQx+qOrt7SZHFs583M5mfioDsG/AjIA2AYHhM21xU0Dnd6TcCTxNA2Cr
	 HFNsHAK+u+KCUtvkr0JMGiioCgeOMtGKSqR1nofSmxHJIwfhNZVu4jbDv5suUjOSvekQd
	 invZbJ1WP0pDHudctzdUbSoIzaBDhHuWnKhZ35Jz++8bGrVJC2M//vrAUphnPB4TZRIRr
	 NAam2mnudbOW4+gIhjN/QvypTLjuk0l+d/uLsf925VnN9a1v7HsZVjc5lZxThNnDI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c5XaNUX9VTA4/nmnLKaYpff5M3SascUIt/QUBwvEOco=;
	b=q6E1MV6K7t8FyXK2NQLt0EdHA+nSsX3iTTmrPiZNaYW0QnaxZBzBQuvIWH6gfWxIT4C5
	 4NHW3ml1Vm8BILXjJfY2ATxevZyZs00G17FoIliTvXmYi5we9lM7DW4DkNrKOmSBMzZyS
	 DOrrefbJsKpiTThAjyh5IelKHS1zce+L7pudtmzJ8L2iX0bQzyElIO2q5JyHFAb9h7dkO
	 iRf12QHvKMQQIeDaZkvlzmtcv6rvdmsORyFDoqq2Pu0qt8N8+XrxqyZJfizSacZJ23kts
	 DVsObZ9U+Zy/1dsxz/ouf54lxRj4+MnQ8K4CjNVeJvfbGQPi19OWsaUHBXjqZ8zOBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mlaf6t6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B091B606A322
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 15:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mlaf6t6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98B51F000D9;
	Sat, 26 Dec 2026 15:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299602;
	bh=c5XaNUX9VTA4/nmnLKaYpff5M3SascUIt/QUBwvEOco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mlaf6t6r9+zZAMynCzIUQquuBilc8tOfwu/EsxELXIpHgsIAzJvfu70WhFnISuGdi
	 y9w/p3bJ3gh0NF+bJYc+FoRtWjkJlL3Y8bfPpl4C7spzGHAS162axxWzZWtxUJ8Wpz
	 DFHfA0sFY5o9norz+gsO1Lii7oiVmV7zp4tUTZoroXNImVzVU2elrij2utHQ0TQ81l
	 gAh6qcRsZ1XQsFB9VS0SXHkBXDKY8pIgm8DH5nx6n1IGErBqH/yJBmf92ZkvAMzJHX
	 ZlCNB+qnu1smYTcosEse9uKdWS1SY0fLl67iY1nW3Sx+53+zMzwxC9Fvgn9edo8TqN
	 w7gCvlsicJpIQ==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	dwdnlzj@gmail.com
Subject: [PATCH 3/3] NFSD: Wait for callback RPCs before releasing the backchannel svc_xprt
Date: Sat, 26 Dec 2026 10:39:59 -0500
Message-ID: <20261226153959.1898064-3-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226153959.1898064-1-cel@kernel.org>
References: <20261226153959.1898064-1-cel@kernel.org>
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
 fs/nfsd/nfs4callback.c | 83 +++++++++++++++++++++++++++++++++++++++++-
 fs/nfsd/nfs4state.c    |  1 +
 fs/nfsd/state.h        | 10 +++++
 net/sunrpc/sched.c     |  8 ++++
 4 files changed, 100 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 0e8fc8b41679..01af99ff7bff 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1201,6 +1201,42 @@ static void nfsd41_cb_inflight_end(struct nfs4_client *clp)
 	atomic_dec_and_wake_up(&clp->cl_cb_inflight);
 }
 
+static void nfsd4_cb_task_end(struct nfs4_client *clp)
+{
+	atomic_dec(&clp->cl_cb_tasks);
+	/* Order the decrement ahead of wake_up_var()'s test for a waiter */
+	smp_mb__after_atomic();
+	wake_up_var(&clp->cl_cb_tasks);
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
@@ -1336,6 +1372,9 @@ static void nfsd4_cb_probe_release(void *calldata)
 {
 	struct nfs4_client *clp = container_of(calldata, struct nfs4_client, cl_cb_null);
 
+	/* nfsd41_cb_inflight_end() can let the nfs4_client be freed */
+	nfsd4_cb_task_end(clp);
+
 	/*
 	 * nfsd4_cb_probe_done() does not run when rpc_call_async()
 	 * fails. Outside the probe's own work item, a later probe can already
@@ -1613,7 +1652,9 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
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
@@ -1768,8 +1809,12 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 static void nfsd4_cb_release(void *calldata)
 {
 	struct nfsd4_callback *cb = calldata;
+	struct nfs4_client *clp = cb->cb_clp;
 
-	trace_nfsd_cb_rpc_release(cb->cb_clp);
+	trace_nfsd_cb_rpc_release(clp);
+
+	nfsd4_cb_task_untrack(cb);
+	nfsd4_cb_task_end(clp);
 
 	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
@@ -1817,6 +1862,35 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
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
+	int tasks;
+
+	set_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags);
+	while ((tasks = atomic_read(&clp->cl_cb_tasks))) {
+		spin_lock(&clp->cl_lock);
+		list_for_each_entry(cb, &clp->cl_cb_task_list, cb_task_link)
+			rpc_signal_task(cb->cb_task);
+		spin_unlock(&clp->cl_lock);
+		/* Not expected to time out: see nfsd4_cb_task_track() */
+		wait_var_event_timeout(&clp->cl_cb_tasks,
+				       atomic_read(&clp->cl_cb_tasks) != tasks,
+				       HZ);
+	}
+	clear_bit(NFSD4_CLIENT_CB_SHUTDOWN, &clp->cl_flags);
+}
+
 /*
  * Note there isn't a lot of locking in this code; instead we depend on
  * the fact that it is run from clp->cl_callback_wq, which won't run two
@@ -1848,6 +1922,8 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
 	 */
 	if (clp->cl_cb_client) {
 		trace_nfsd_cb_bc_shutdown(clp, cb);
+		if (clp->cl_cb_conn.cb_xprt)
+			nfsd4_end_cb_tasks(clp);
 		rpc_shutdown_client(clp->cl_cb_client);
 		clp->cl_cb_client = NULL;
 		put_cred(clp->cl_cb_cred);
@@ -1936,6 +2012,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
+	atomic_inc(&clp->cl_cb_tasks);
 	/* On failure, the release callback has already disposed of cb. */
 	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
 		       cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
@@ -1953,6 +2030,8 @@ void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
 	INIT_WORK(&cb->cb_work, nfsd4_run_cb_work);
 	cb->cb_status = 0;
 	cb->cb_held_slot = -1;
+	cb->cb_task = NULL;
+	INIT_LIST_HEAD(&cb->cb_task_link);
 	cb->cb_nr_referring_call_list = 0;
 	INIT_LIST_HEAD(&cb->cb_referring_call_list);
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index b036765b448c..7fa45ef8656f 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2771,6 +2771,7 @@ static struct nfs4_client *alloc_client(struct xdr_netobj name,
 	mutex_init(&clp->cl_fence_mutex);
 #endif
 	INIT_LIST_HEAD(&clp->async_copies);
+	INIT_LIST_HEAD(&clp->cl_cb_task_list);
 	spin_lock_init(&clp->async_lock);
 	spin_lock_init(&clp->cl_lock);
 	rpc_init_wait_queue(&clp->cl_cb_waitq, "Backchannel slot table");
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 87898ab13c9a..65f20293dc8c 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -116,6 +116,10 @@ struct nfsd4_callback {
 
 	int cb_nr_referring_call_list;
 	struct list_head cb_referring_call_list;
+
+	/* cb_clp->cl_lock protects cb_task and cb_task_link */
+	struct rpc_task *cb_task;
+	struct list_head cb_task_link;
 };
 
 struct nfsd4_callback_ops {
@@ -609,6 +613,8 @@ struct nfs4_client {
 					 1 << NFSD4_CLIENT_CB_KILL)
 /* nfsd4_retry_probe() resends a CB_NULL probe that got no rpc_task */
 #define NFSD4_CLIENT_CB_REPROBE		(6)
+/* While set, nfsd4_cb_prepare() ends each callback rpc_task with -EIO */
+#define NFSD4_CLIENT_CB_SHUTDOWN	(7)
 	unsigned long		cl_flags;
 
 	struct workqueue_struct *cl_callback_wq;
@@ -648,6 +654,10 @@ struct nfs4_client {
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
index 016f16ca5779..f96f53962362 100644
--- a/net/sunrpc/sched.c
+++ b/net/sunrpc/sched.c
@@ -854,6 +854,13 @@ void rpc_exit_task(struct rpc_task *task)
 	}
 }
 
+/**
+ * rpc_signal_task - end an rpc_task with -ERESTARTSYS
+ * @task: task to end; the caller prevents its release during the call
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

