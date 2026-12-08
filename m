Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761898;
	b=YxEljWw1qJue2yDYtmTintQbtVXuw3OqKpjiW820+zFkz3+SYAP2qBllC3mq9DJE1/c7
	 qMcGxVspR9CytaIr30RVAEaxfPRE2mtCePnDvlosMMvpdMFZ8ZMyXeTR8j9AhQlp5oNBK
	 k9RKmZ7LvY9KJEuqGbF3kryoDjOpIKrXWt4l0w77IIJH85IaM/F4ISAIMwCfrnSJb7aB0
	 titSFCnOQtw41FC7EFZqoFOYAxOIcy/UuI6WLJHo8tIisIN2aZ3q6jGAzXYWLf2QmacXl
	 sdUn/qGetL6e8SiA89lvaoMwTPwI5BFaQFiaDptolOKCnW35+paxvziETnrUYatkD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761898;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KLsBgcbYMi3DrR2Zfes/x+6wCV3zh7FQNCrriDfpv8s=;
	b=CDb8NtUjbV77qmlm+QRxX3nAqici7ZMp5lG8rclJtJo0c+KVr2MUlBOj/0WmuXwBMkzT
	 nLSpFhNXLSByLKeBU3VnVGHvS/Zuq/H0kFv4tbWFEsqXXosElyHI/zRDkp9772MkJwNNW
	 s/y5Hgh8UNvSBVLlE1L0Dj7hkWhPHQvHVUGWUxxNEYcbm2K6o7lMcUgcI7O/tVm2P5VEy
	 VyN4phd8kwy2QBdpNwceO7zUG2GQcUEp62bOlWN6Hu0nVxVL4jPaZHt9d/yKnX4jcPHgQ
	 QtKr6XKsPLgxtIIwTc6XiycM+3sUrPSO41n1DWrknYnGNFwqWPOTdKhTWT6BApev9Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6Q+Q5FX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BBA606A336
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 20:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6Q+Q5FX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A711F00A04;
	Tue,  8 Dec 2026 20:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761898;
	bh=KLsBgcbYMi3DrR2Zfes/x+6wCV3zh7FQNCrriDfpv8s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E6Q+Q5FX6mB8i7abpVVQBrARORNav+op8+WtxTQMdPOvWO/Sf5m8xh+l56r2kszWG
	 KhF9w0NuWiOM3/gtEsTSQ55D6btsxTDbHoMC8WS91+2q1Xr1zzvhA79gnsaft2XKRg
	 /nlOmNY6danm38bXy+uSb3ELVpMlY8auP4iAzX42aMBMHln3BeUdx2Tz3B3mSRb6YK
	 uU9U4G6CNbU5YIkFblRlB35iyGoCCv2L9fYJhxl/TMOpmtL3Lkd7lQFVCaCIeUQbv5
	 tF5k+XBN0A9vZ2APNXnCmNF31Qz62VLWHjjRUoKB1iooMW/Th3ceQfl/uPQOV3ry+0
	 c78aJNAJvA4Og==
From: Chuck Lever <cel@kernel.org>
Date: Tue, 08 Dec 2026 15:31:27 -0500
Subject: [PATCH RFC 2/2] SUNRPC: Keep GSS requests inside the sequence
 window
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
Message-Id: <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
In-Reply-To: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=18023; i=cel@kernel.org;
 h=from:subject:message-id; bh=QMDmjVkEUE3IYUAN11aGdcOLmm3exaz0RMV4LpRui30=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGGko3vZer0k/Qv/TIzun0+S92KjIUJofG051Y
 RaQYQrACH6JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxhpKAAKCRAzarMzb2Z/
 lx5/D/4xnUo7FKicAKrZdsDpASZ5LGIqOT0ECHDxwZif3cXSrhUErSmoc3wRAX+JMsCRGzUprGY
 SgT/W0Le6dCAcMjofc+SL0DbGxsDPRlkGuEWyvgkoJ8ufgJLt+6KuiLXhoxQgZUlFxHTGVrToJi
 AmlY2i3yF5WOWJIUt7gRjE9BDIwNVY0w3W6j+btBd0i7lsvtL6F2uWEIT2JEc9rssIRVzC8C/ku
 Rm/0mIISRzsAd+3fvt2Ed6cf1dBVC6mPzobjleFVOy+qVNpR1dte2mNAq8UY31zSrtwfnNi+Gln
 hmTRIFmfrx72CcCpiwVPbz9P+8NcR2KfxneVql1JAdT3lJsvSL5hNwRceF7NOJ2MstkQ/zTSY+G
 q5MyI4hrO01tymEyrZukQs9G+X+oCmCpm8vDlvTlvRNZDU9G/clx0qXV8DCg+k9RmjsrxgqMUDK
 peaNjz7S5hcq3FB+387sIQ6Y2Z5aU6hl4TIhBDbqDv3h3727YsV6127OuN4AbK/VVft4b2PnyAv
 TE/uQa9QNCQfTtueiVx4/W7X5Pj2FScZGHVqQEavejH1Tqc3MUIaI/vCf/tqlDColbPedXm4cMO
 32Op7VhgSgjePX/Al1iuwc03ZjMbZL/IJK2YiQKSWYajy5MuXsLfuG9f60KtGE43Jyq5LZXlPVb
 6OQY3pnLDGmjgwQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

An RPCSEC_GSS server discards a request whose sequence number has
fallen below its sequence window (RFC 2203 Section 5.3.3.1), and
NFSD then closes the connection. The RPC client assigns the number
before it wraps and queues the Call, so later Calls can overtake an
earlier one. gss_xmit_need_reencode() lets a request go out when it is
just inside the advertised window, leaving no margin for reordering.
In a 60 second krb5p test with nconnect=4, NFSD discarded 853 requests
and closed the connection 738 times.

A request that falls below the window is never sent.
gss_xmit_need_reencode() returns it to call_encode() for a new
number, and the request requeues just as far behind. Over 240
seconds of the same test with a window of 128, 434 requests were
re-encoded about 1,400 times each and waited until the 180 second
major timeout replaced the GSS context.

Make call_encode() wait to assign a sequence number until that number
is less than seq_window above the oldest number on the GSS context
still awaiting a reply. In the 240 second test, none of 4.2 million
window checks asked for a re-encode, and no request timed out.

A request that never gets a reply, or that cannot connect, can hold
the oldest number indefinitely, and every new Call on the context
then waits, soft ones included. Bound the wait by the retransmit
timeout (rq_timeout) of the request holding the oldest number,
counted from when that number was assigned. Past that deadline, stop
tracking the oldest number and assign the next one. An evicted
request that has not been sent gets a new number when it transmits.
One already sent is discarded if it reaches NFSD after the window
has moved past its number. NFSD then closes the connection, and the
retransmission gets a new number. A superseded or abandoned copy in
flight can still arrive below the window.

Fixes: 3a03818fbee0 ("SUNRPC: Avoid holding locks across the XDR encoding of the RPC message")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/auth.h     |   6 ++
 include/linux/sunrpc/auth_gss.h |   3 +
 include/linux/sunrpc/xprt.h     |   4 ++
 include/trace/events/rpcgss.h   |  12 +++-
 net/sunrpc/auth.c               |  59 ++++++++++++++++++
 net/sunrpc/auth_gss/auth_gss.c  | 135 ++++++++++++++++++++++++++++++++++++++--
 net/sunrpc/clnt.c               |   7 +++
 net/sunrpc/xprt.c               |  29 +++++++++
 8 files changed, 249 insertions(+), 6 deletions(-)

diff --git a/include/linux/sunrpc/auth.h b/include/linux/sunrpc/auth.h
index 61e58327b1aa..cb9a98db2bd2 100644
--- a/include/linux/sunrpc/auth.h
+++ b/include/linux/sunrpc/auth.h
@@ -141,6 +141,9 @@ struct rpc_credops {
 	int			(*crkey_timeout)(struct rpc_cred *);
 	char *			(*crstringify_acceptor)(struct rpc_cred *);
 	bool			(*crneed_reencode)(struct rpc_task *);
+	bool			(*crreserve_seqno)(struct rpc_task *task);
+	void			(*crrestore_seqno)(struct rpc_task *task);
+	void			(*crrelease_seqno)(struct rpc_task *task);
 };
 
 extern const struct rpc_authops	authunix_ops;
@@ -178,6 +181,9 @@ int			rpcauth_unwrap_resp_decode(struct rpc_task *task,
 int			rpcauth_unwrap_resp(struct rpc_task *task,
 					    struct xdr_stream *xdr);
 bool			rpcauth_xmit_need_reencode(struct rpc_task *task);
+bool			rpcauth_reserve_seqno(struct rpc_task *task);
+void			rpcauth_restore_seqno(struct rpc_task *task);
+void			rpcauth_release_seqno(struct rpc_task *task);
 int			rpcauth_refreshcred(struct rpc_task *);
 void			rpcauth_invalcred(struct rpc_task *);
 int			rpcauth_uptodatecred(struct rpc_task *);
diff --git a/include/linux/sunrpc/auth_gss.h b/include/linux/sunrpc/auth_gss.h
index 842e5a62545c..094ade423101 100644
--- a/include/linux/sunrpc/auth_gss.h
+++ b/include/linux/sunrpc/auth_gss.h
@@ -71,6 +71,9 @@ struct gss_cl_ctx {
 	u32			gc_seq;
 	u32			gc_seq_xmit;
 	spinlock_t		gc_seq_lock;
+	/* Unreplied requests, oldest seqno first. Under gc_seq_lock. */
+	struct list_head	gc_seq_unreplied;
+	struct rpc_wait_queue	gc_seq_waitq;
 	struct gss_ctx		*gc_gss_ctx;
 	struct xdr_netobj	gc_wire_ctx;
 	struct xdr_netobj	gc_acceptor;
diff --git a/include/linux/sunrpc/xprt.h b/include/linux/sunrpc/xprt.h
index 780eaa157a9f..81a876a89ac9 100644
--- a/include/linux/sunrpc/xprt.h
+++ b/include/linux/sunrpc/xprt.h
@@ -70,6 +70,9 @@ struct rpc_rqst {
 	int			rq_cong;	/* has incremented xprt->cong */
 	u32			rq_seqnos[RPC_GSS_SEQNO_ARRAY_SIZE];	/* past gss req seq nos. */
 	unsigned int		rq_seqno_count;	/* number of entries in rq_seqnos */
+	struct gss_cl_ctx	*rq_seq_ctx;	/* ctx holding rq_seq_entry */
+	struct list_head	rq_seq_entry;	/* on gc_seq_unreplied */
+	unsigned long		rq_seq_expires;	/* rq_seq_entry evictable */
 	int			rq_enc_pages_num;
 	struct page		**rq_enc_pages;	/* scratch pages for use by
 						   gss privacy code */
@@ -445,6 +448,7 @@ void			xprt_complete_rqst(struct rpc_task *task, int copied);
 void			xprt_pin_rqst(struct rpc_rqst *req);
 void			xprt_unpin_rqst(struct rpc_rqst *req);
 void			xprt_release_rqst_cong(struct rpc_task *task);
+void			xprt_release_cong_while_waiting(struct rpc_task *task);
 bool			xprt_request_get_cong(struct rpc_xprt *xprt, struct rpc_rqst *req);
 void			xprt_disconnect_done(struct rpc_xprt *xprt);
 void			xprt_force_disconnect(struct rpc_xprt *xprt);
diff --git a/include/trace/events/rpcgss.h b/include/trace/events/rpcgss.h
index 8aeae06cf434..fcf522fffb5a 100644
--- a/include/trace/events/rpcgss.h
+++ b/include/trace/events/rpcgss.h
@@ -389,7 +389,7 @@ TRACE_EVENT(rpcgss_bad_seqno,
 		__entry->expected, __entry->received)
 );
 
-TRACE_EVENT(rpcgss_seqno,
+DECLARE_EVENT_CLASS(rpcgss_seqno_class,
 	TP_PROTO(
 		const struct rpc_task *task
 	),
@@ -417,6 +417,16 @@ TRACE_EVENT(rpcgss_seqno,
 		__entry->xid, __entry->seqno)
 );
 
+#define DEFINE_RPCGSS_SEQNO_EVENT(name)					\
+	DEFINE_EVENT(rpcgss_seqno_class, rpcgss_##name,			\
+			TP_PROTO(						\
+				const struct rpc_task *task			\
+			),							\
+			TP_ARGS(task))
+
+DEFINE_RPCGSS_SEQNO_EVENT(seqno);
+DEFINE_RPCGSS_SEQNO_EVENT(seqno_evict);
+
 TRACE_EVENT(rpcgss_need_reencode,
 	TP_PROTO(
 		const struct rpc_task *task,
diff --git a/net/sunrpc/auth.c b/net/sunrpc/auth.c
index 68c0595ea2fd..339d9288950c 100644
--- a/net/sunrpc/auth.c
+++ b/net/sunrpc/auth.c
@@ -824,6 +824,65 @@ rpcauth_xmit_need_reencode(struct rpc_task *task)
 	return cred->cr_ops->crneed_reencode(task);
 }
 
+/**
+ * rpcauth_reserve_seqno - Reserve a sequence number before encoding a Call
+ * @task: controlling RPC task
+ *
+ * Gives up any sequence number @task's request already holds.
+ *
+ * Context: Process context. Does not block.
+ *
+ * Return: true if @task can encode its Call. false if @task has been put
+ * to sleep and has to try again when it wakes.
+ */
+bool
+rpcauth_reserve_seqno(struct rpc_task *task)
+{
+	struct rpc_cred *cred = task->tk_rqstp->rq_cred;
+
+	if (!cred->cr_ops->crreserve_seqno)
+		return true;
+	return cred->cr_ops->crreserve_seqno(task);
+}
+
+/**
+ * rpcauth_release_seqno - Stop waiting for a reply to a sequence number
+ * @task: controlling RPC task
+ *
+ * Does nothing if @task's request holds no sequence number.
+ *
+ * Context: Process context. Does not block. The caller can hold the
+ * transport's queue_lock.
+ */
+void
+rpcauth_release_seqno(struct rpc_task *task)
+{
+	struct rpc_cred *cred = task->tk_rqstp->rq_cred;
+
+	if (cred && cred->cr_ops->crrelease_seqno)
+		cred->cr_ops->crrelease_seqno(task);
+}
+
+/**
+ * rpcauth_restore_seqno - Resume waiting for a reply to a sequence number
+ * @task: controlling RPC task
+ *
+ * For a request whose reply belonged to an earlier copy, waits again for
+ * a reply to the sequence number of the copy most recently sent. Does
+ * nothing if that number is already outside the sequence window. Call
+ * before putting the request back on the receive queue.
+ *
+ * Context: Process context. Does not block.
+ */
+void
+rpcauth_restore_seqno(struct rpc_task *task)
+{
+	struct rpc_cred *cred = task->tk_rqstp->rq_cred;
+
+	if (cred->cr_ops->crrestore_seqno)
+		cred->cr_ops->crrestore_seqno(task);
+}
+
 int
 rpcauth_refreshcred(struct rpc_task *task)
 {
diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 77b9058effc3..298abe9eaf6f 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -169,6 +169,8 @@ gss_alloc_context(void)
 		ctx->gc_proc = RPC_GSS_PROC_DATA;
 		ctx->gc_seq = 1;	/* NetApp 6.4R1 doesn't accept seq. no. 0 */
 		spin_lock_init(&ctx->gc_seq_lock);
+		INIT_LIST_HEAD(&ctx->gc_seq_unreplied);
+		rpc_init_wait_queue(&ctx->gc_seq_waitq, "gss_seqwin");
 		refcount_set(&ctx->count,1);
 	}
 	return ctx;
@@ -1302,6 +1304,7 @@ gss_send_destroy_context(struct rpc_cred *cred)
 static void
 gss_do_free_ctx(struct gss_cl_ctx *ctx)
 {
+	rpc_destroy_wait_queue(&ctx->gc_seq_waitq);
 	gss_delete_sec_context(&ctx->gc_gss_ctx);
 	kfree(ctx->gc_wire_ctx.data);
 	kfree(ctx->gc_acceptor.data);
@@ -1523,6 +1526,126 @@ gss_match(struct auth_cred *acred, struct rpc_cred *rc, int flags)
 	return ret;
 }
 
+static void gss_release_seqno(struct rpc_task *task)
+{
+	struct rpc_rqst *req = task->tk_rqstp;
+	struct gss_cl_ctx *ctx;
+	bool oldest;
+
+	/*
+	 * Pairs with test_and_clear_bit(RPC_TASK_NEED_RECV) in
+	 * xprt_request_dequeue_receive_locked(). A task that dequeued without
+	 * queue_lock then sees the NULL that xprt_complete_rqst() stored.
+	 */
+	smp_rmb();
+	ctx = req->rq_seq_ctx;
+	if (!ctx)
+		return;
+
+	spin_lock(&ctx->gc_seq_lock);
+	/* An evicted entry is already off the list */
+	if (!list_empty(&req->rq_seq_entry)) {
+		oldest = list_is_first(&req->rq_seq_entry,
+				       &ctx->gc_seq_unreplied);
+		list_del_init(&req->rq_seq_entry);
+		/* Only the oldest entry limits the next sequence number */
+		if (oldest)
+			rpc_wake_up(&ctx->gc_seq_waitq);
+	}
+	spin_unlock(&ctx->gc_seq_lock);
+
+	req->rq_seq_ctx = NULL;
+	gss_put_ctx(ctx);
+}
+
+/*
+ * A server discards a request numbered gc_win or more below the highest
+ * number received (RFC 2203 Section 5.3.3.1). Returns the request
+ * holding the oldest unreplied number if the window is full.
+ */
+static struct rpc_rqst *gss_seq_window_full(struct gss_cl_ctx *ctx)
+{
+	struct rpc_rqst *oldest;
+
+	lockdep_assert_held(&ctx->gc_seq_lock);
+
+	oldest = list_first_entry_or_null(&ctx->gc_seq_unreplied,
+					  struct rpc_rqst, rq_seq_entry);
+	if (oldest && ctx->gc_seq - oldest->rq_seqnos[0] >= ctx->gc_win)
+		return oldest;
+	return NULL;
+}
+
+/*
+ * Stop tracking @oldest so new Calls can proceed. If the server has not
+ * yet received @oldest, it can now drop it, and the request is
+ * re-encoded when it is retransmitted. @oldest keeps rq_seq_ctx until
+ * its owner releases it.
+ */
+static void gss_evict_seqno(struct gss_cl_ctx *ctx, struct rpc_rqst *oldest)
+{
+	lockdep_assert_held(&ctx->gc_seq_lock);
+
+	trace_rpcgss_seqno_evict(oldest->rq_task);
+	list_del_init(&oldest->rq_seq_entry);
+	rpc_wake_up(&ctx->gc_seq_waitq);
+}
+
+static bool gss_reserve_seqno(struct rpc_task *task)
+{
+	struct rpc_rqst *req = task->tk_rqstp;
+	struct gss_cl_ctx *ctx = gss_cred_get_ctx(req->rq_cred);
+	struct rpc_rqst *oldest;
+	bool ret = false;
+	u32 seqno;
+
+	/* Release first, or @task could sleep on its own old number */
+	gss_release_seqno(task);
+
+	spin_lock(&ctx->gc_seq_lock);
+	while (ctx->gc_seq < MAXSEQ && (oldest = gss_seq_window_full(ctx))) {
+		if (time_before(jiffies, oldest->rq_seq_expires)) {
+			rpc_sleep_on_timeout(&ctx->gc_seq_waitq, task, NULL,
+					     oldest->rq_seq_expires);
+			goto out_unlock;
+		}
+		gss_evict_seqno(ctx, oldest);
+	}
+	seqno = (ctx->gc_seq < MAXSEQ) ? ctx->gc_seq++ : MAXSEQ;
+	xprt_rqst_add_seqno(req, seqno);
+	if (seqno < MAXSEQ) {
+		req->rq_seq_ctx = gss_get_ctx(ctx);
+		req->rq_seq_expires = jiffies + req->rq_timeout;
+		list_add_tail(&req->rq_seq_entry, &ctx->gc_seq_unreplied);
+	}
+	ret = true;
+out_unlock:
+	spin_unlock(&ctx->gc_seq_lock);
+	gss_put_ctx(ctx);
+	return ret;
+}
+
+static void gss_restore_seqno(struct rpc_task *task)
+{
+	struct rpc_rqst *req = task->tk_rqstp;
+	struct gss_cl_ctx *ctx = gss_cred_get_ctx(req->rq_cred);
+	u32 seqno = req->rq_seqnos[0];
+	struct rpc_rqst *pos;
+
+	spin_lock(&ctx->gc_seq_lock);
+	/* A number the server already drops would hold up new Calls */
+	if (ctx->gc_seq - seqno > ctx->gc_win)
+		goto out_unlock;
+	list_for_each_entry(pos, &ctx->gc_seq_unreplied, rq_seq_entry)
+		if (pos->rq_seqnos[0] > seqno)
+			break;
+	list_add_tail(&req->rq_seq_entry, &pos->rq_seq_entry);
+	req->rq_seq_ctx = gss_get_ctx(ctx);
+out_unlock:
+	spin_unlock(&ctx->gc_seq_lock);
+	gss_put_ctx(ctx);
+}
+
 /*
  * Marshal credentials.
  *
@@ -1543,7 +1666,6 @@ static int gss_marshal(struct rpc_task *task, struct xdr_stream *xdr)
 	struct kvec	iov;
 	struct xdr_buf	verf_buf;
 	int status;
-	u32 seqno;
 
 	/* Credential */
 
@@ -1554,10 +1676,7 @@ static int gss_marshal(struct rpc_task *task, struct xdr_stream *xdr)
 	*p++ = rpc_auth_gss;
 	cred_len = p++;
 
-	spin_lock(&ctx->gc_seq_lock);
-	seqno = (ctx->gc_seq < MAXSEQ) ? ctx->gc_seq++ : MAXSEQ;
-	xprt_rqst_add_seqno(req, seqno);
-	spin_unlock(&ctx->gc_seq_lock);
+	/* gss_reserve_seqno() chooses the sequence number */
 	if (*req->rq_seqnos == MAXSEQ)
 		goto expired;
 	trace_rpcgss_seqno(task);
@@ -2215,6 +2334,9 @@ static const struct rpc_credops gss_credops = {
 	.crkey_timeout		= gss_key_timeout,
 	.crstringify_acceptor	= gss_stringify_acceptor,
 	.crneed_reencode	= gss_xmit_need_reencode,
+	.crreserve_seqno	= gss_reserve_seqno,
+	.crrestore_seqno	= gss_restore_seqno,
+	.crrelease_seqno	= gss_release_seqno,
 };
 
 static const struct rpc_credops gss_nullops = {
@@ -2227,6 +2349,9 @@ static const struct rpc_credops gss_nullops = {
 	.crwrap_req		= gss_wrap_req,
 	.crunwrap_resp		= gss_unwrap_resp,
 	.crstringify_acceptor	= gss_stringify_acceptor,
+	.crreserve_seqno	= gss_reserve_seqno,
+	.crrestore_seqno	= gss_restore_seqno,
+	.crrelease_seqno	= gss_release_seqno,
 };
 
 static const struct rpc_pipe_ops gss_upcall_ops_v0 = {
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bfd54..8b2b14448f12 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2057,6 +2057,11 @@ call_encode(struct rpc_task *task)
 
 	/* Dequeue task from the receive queue while we're encoding */
 	xprt_request_dequeue_xprt(task);
+	if (!rpcauth_reserve_seqno(task)) {
+		/* The oldest request may need this congestion credit */
+		xprt_release_cong_while_waiting(task);
+		return;
+	}
 	/* Encode here so that rpcsec_gss can use correct sequence number. */
 	rpc_xdr_encode(task);
 	/* Add task to reply queue before transmission to avoid races */
@@ -2064,6 +2069,7 @@ call_encode(struct rpc_task *task)
 		task->tk_status = xprt_request_enqueue_receive(task);
 	/* Did the encode result in an error condition? */
 	if (task->tk_status != 0) {
+		rpcauth_release_seqno(task);
 		/* Was the error nonfatal? */
 		switch (task->tk_status) {
 		case -EAGAIN:
@@ -2860,6 +2866,7 @@ rpc_decode_header(struct rpc_task *task, struct xdr_stream *xdr)
 		 * reset recv state and keep waiting, don't retransmit
 		 */
 		task->tk_rqstp->rq_reply_bytes_recvd = 0;
+		rpcauth_restore_seqno(task);
 		task->tk_status = xprt_request_enqueue_receive(task);
 		task->tk_action = call_transmit_status;
 		return -EBADMSG;
diff --git a/net/sunrpc/xprt.c b/net/sunrpc/xprt.c
index c110806989c5..bb13d6038879 100644
--- a/net/sunrpc/xprt.c
+++ b/net/sunrpc/xprt.c
@@ -523,6 +523,25 @@ void xprt_release_rqst_cong(struct rpc_task *task)
 }
 EXPORT_SYMBOL_GPL(xprt_release_rqst_cong);
 
+/**
+ * xprt_release_cong_while_waiting - Return a congestion credit before a wait
+ * @task: RPC task about to sleep before encoding its Call
+ *
+ * Lets other requests transmit while @task waits on something other than
+ * the transport. @task acquires a new credit when it next transmits.
+ *
+ * Context: Process context. Takes and releases the transport_lock.
+ */
+void xprt_release_cong_while_waiting(struct rpc_task *task)
+{
+	struct rpc_rqst *req = task->tk_rqstp;
+	struct rpc_xprt *xprt = req->rq_xprt;
+
+	spin_lock(&xprt->transport_lock);
+	__xprt_put_cong(xprt, req);
+	spin_unlock(&xprt->transport_lock);
+}
+
 static void xprt_clear_congestion_window_wait_locked(struct rpc_xprt *xprt)
 {
 	if (test_and_clear_bit(XPRT_CWND_WAIT, &xprt->state))
@@ -1230,6 +1249,14 @@ void xprt_complete_rqst(struct rpc_task *task, int copied)
 	xdr_free_bvec(&req->rq_rcv_buf);
 	req->rq_private_buf.bvec = NULL;
 	req->rq_private_buf.len = copied;
+	/*
+	 * Release at reply receipt, not after decoding. Decoding can
+	 * allocate memory, and reclaim can need another Call. Release before
+	 * the smp_wmb() below. A task woken by its timer can decode the
+	 * reply before xprt_complete_rqst() returns, and the smp_rmb() in
+	 * call_decode() then makes the release visible.
+	 */
+	rpcauth_release_seqno(task);
 	/* Ensure all writes are done before we update */
 	/* req->rq_reply_bytes_recvd */
 	smp_wmb();
@@ -1994,6 +2021,7 @@ xprt_request_init(struct rpc_task *task)
 	req->rq_rcv_buf.bvec = NULL;
 	req->rq_release_snd_buf = NULL;
 	req->rq_seqno_count = 0;
+	req->rq_seq_ctx = NULL;
 	req->rq_disconnect_on_release = false;
 	xprt_init_majortimeo(task, req, task->tk_client->cl_timeout);
 
@@ -2070,6 +2098,7 @@ void xprt_release(struct rpc_task *task)
 
 	xprt = req->rq_xprt;
 	xprt_request_dequeue_xprt(task);
+	rpcauth_release_seqno(task);
 	spin_lock(&xprt->transport_lock);
 	if (unlikely(req->rq_disconnect_on_release)) {
 		req->rq_disconnect_on_release = false;

-- 
2.56.0

