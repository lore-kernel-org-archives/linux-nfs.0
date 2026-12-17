Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533316;
	b=Lde2stqguP6DkpMvpJYOACg4Z0x355yhpcyLv9F9oV0Zv5sZsmM/NflM6GKz/44pwaSe
	 Q37VWAtYZ57bux9cuOznB9EdTPLDjqo9AmzkWLITD5VgulyY7fweXoPjZV+cpzXMNYe2S
	 E6PmoTEqhvJHq5rruWBLeE9w06OYkdQOBCfx/bL/tL5QCXJhWsX6K4z5gmVxAN+gwpt/O
	 jiy940keadTpSKhR5qhttbLRH5pzPG5g7nLwTcwkNI5I5DdWPRqWwXMbWczDBlVgBQion
	 y77FKGtOywaqrVSZ9VMTdaQV9AO7yblUUcYjGaUib0Deq39AYdMSAABzwuPX805lymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533316;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VKLwNFAHZGzC+kWu9KFdLuJmD3usKc9dqctzKVmKjgY=;
	b=T94F4uvQ6/rj3fxTiouCI6m9yy+HS3Yn6hwuta6z7Phhyyq3IPhep3leygoBQa7RcjF0
	 MAlrbNVq8HHikWj5HpDsPXohnjlnF476jIpaM8ReyhLfAQu76zSN8Sz8R+8kCSVNqWiyX
	 z4G8+n69HJnMgqySx9Pvrzi/PE9KiDBZRLG3mZK/cL88sZcNIiIcFG7s+05I5eAnFOo4C
	 wpOesT2gDIfh+RBA9KD272OOgP1BWDFQb08fsnn3fpHBzqFc3BPN4kUYMVerwMuCGWAwB
	 LZt8Fh9lRuDwtr8o2gOnlDqrDv6jHn/g194a+rk0OJf3Afa5bA3qGdW7JTczisUf42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3oGgqIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E87606A6B9;
	Thu, 17 Dec 2026 18:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3oGgqIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A14B1F00AC4;
	Thu, 17 Dec 2026 18:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533315;
	bh=VKLwNFAHZGzC+kWu9KFdLuJmD3usKc9dqctzKVmKjgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A3oGgqIKTr6c8rWedpZZbwzClgYKwDFFTnvGmY1cBIh02WcshW4zbg3M1Tyml8Me0
	 +tp2IiEDqFOvY0iXoFgembF0kkyAh1H1wCTfLUCzcHbdrcjuSmlp1cmjcv0IwcB4zz
	 doCKc2djybVUN6AghaAnNbqjtv6IxcF2rGWSLq/fCb2MkrnHODQxIDkiJIAfZNK02h
	 tNZ2WK2Rz55u0xABMHKJmBePc1U3VheznZP3um1rgljMR2CMUVocdZwvaLJXyrgVLs
	 oUy4loHuD/Lm1QbdO8OvSYaVQkBL3Kq0E7gmTm7joWxT2m8jjzvcnBLOP58BYKFMoi
	 tc8EinT3/wsRw==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:48:18 -0500
Subject: [PATCH v3 2/8] nfsd: don't requeue a callback that
 rpc_call_async() has released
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
Message-Id: <20261217-delegts-wt-v3-2-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
In-Reply-To: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5570; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=Tr1H5Ri69BpG9FQo1AzwHmfm2Sf1Jbz2hpXaCKo+JSM=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC5+EdbmCpfPGw62/xWaAucJw2BR+ui1Z0Vw+
 /fd4qN33FGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufgAKCRAADmhBGVaC
 FTkEEAC+s2P5FlKF60yvjWSVHCOuW8uVn+KPi7r+qxXmPWRnHklnmM3fBy+BszESIkmSj3NBIBM
 4IOsMUS3KdDbLsknT0u7OOMPQFZpwf+GzFBVMlfS1RWYQ6wY3OxchzqB3+BSFY3flS2dTFWoS2a
 ZtPeDFcS4g3VUHKTZ+GHG3VLNJ1g7xmcjyuwq6cMUXE2fq1RQcwp/YKhcmLhfDimAKheN+3CMNy
 be5i3eLW0yb5JUQZEwN1wiTAalg9el5MbF05UyPqaY2EVm/l+1EC0Ah/czUfYEi7Tv9nPOw2xq0
 9d+ioaLSq4YWkQC7GG9o7IYefPNsgXMWNmUbSeJ4fL6CUwNdlq+2VyvQ37kZh0FjB7s+imN9FWs
 i0Xp3XaaKgjlRnYSmSaIaz5xqXqc5hV71jL0NGpQKSgtlWsIXvlJj4lQlT+BFcOrzXF/A2jcXcm
 Prb5Uk6gfdMggk+GspwU/nF2qZa6jpUJPWfvlKdIv58kcBT1QibNDp1M/9jDNmKb0680RQIIenj
 yqO5FQisXLJtBOpECveG+qOdZmu3kkogpIDwjBy9ogMFyqtGhB1Ia570r4dKKsymxNi5hW+4pxB
 j6Z+gt82eMctlAiRSQTK2xp0DK3GXdfoxf4aT1EXlVFQPy1Zi6UE+jHM8MTu99So61GstcRmi3Y
 8N9078vw1ymAFzw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When rpc_call_async() fails, nfsd4_run_cb_work() sets
NFSD4_CALLBACK_REQUEUE and queues the callback to run again. The only
way rpc_call_async() can fail, though, is when rpc_new_task() can't
allocate an rpc_task, and rpc_new_task() calls the ->rpc_release op
before it returns. That allocation can really fail: in a workqueue
worker it is made with __GFP_NORETRY, and the mempool fallback uses
GFP_NOWAIT.

For a normal callback, ->rpc_release is nfsd4_cb_release(). It finds
REQUEUE clear, so it destroys the callback: it releases the slot,
clears NFSD4_CALLBACK_RUNNING and calls cb_ops->release(), which for
most callbacks puts the reference that kept the owning object (such as
the delegation) alive. nfsd4_run_cb_work() then queues the callback
again anyway. It runs again without RUNNING and without that
reference, which can be a use-after-free and a second ->release(), and
because RUNNING is clear, a new callback of the same kind can start
while the old one still runs. For the CB_NULL probe,
nfsd4_cb_probe_release() puts the cl_cb_inflight count, and the
requeued probe puts it again when it completes. The count is then off
by one, so nfsd4_shutdown_callback() can stop waiting too early or
wait forever.

Add an NFSD4_CALLBACK_NO_TASK flag. nfsd4_run_cb_work() sets it before
it calls rpc_call_async(), and the ->rpc_call_done ops clear it. A task
that rpc_call_async() creates always runs ->rpc_call_done before
->rpc_release, so NO_TASK is still set at release time only if no task
was created. In that case nfsd4_cb_release() sets REQUEUE and queues
the callback, which keeps RUNNING and the reference and skips
->prepare on the next run, as the requeue was meant to do. Other
completion and restart paths do not change, because ->rpc_call_done
clears NO_TASK before it does anything else.

The probe can't use the flag: RUNNING keeps every other callback to one
instance at a time, but more than one probe can be in flight on
cl_cb_null, and an older probe's release could take a newer one's flag.
The probe's release does nothing but put the inflight count, though, so
when rpc_call_async() fails for a probe, nfsd4_run_cb_work() sends it
again with nfsd4_run_cb(), under a new count.

Fixes: ff383e8f94402 ("nfsd: handle errors from rpc_call_async()")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4callback.c | 35 +++++++++++++++++++++++++++++------
 fs/nfsd/state.h        |  1 +
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index ac65ba4c4b7d..24e89c3c2c6a 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1687,6 +1687,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 	struct nfs4_client *clp = cb->cb_clp;
 
 	trace_nfsd_cb_rpc_done(clp);
+	clear_bit(NFSD4_CALLBACK_NO_TASK, &cb->cb_flags);
 
 	if (!clp->cl_minorversion) {
 		/*
@@ -1735,6 +1736,9 @@ static void nfsd4_cb_release(void *calldata)
 
 	trace_nfsd_cb_rpc_release(cb->cb_clp);
 
+	/* No task was created, so ->prepare has run but nothing was sent */
+	if (test_and_clear_bit(NFSD4_CALLBACK_NO_TASK, &cb->cb_flags))
+		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
 	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
 	else
@@ -1859,7 +1863,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 		container_of(work, struct nfsd4_callback, cb_work);
 	struct nfs4_client *clp = cb->cb_clp;
 	struct rpc_clnt *clnt;
-	int flags, ret;
+	int flags;
 
 	trace_nfsd_cb_start(clp);
 
@@ -1895,12 +1899,31 @@ nfsd4_run_cb_work(struct work_struct *work)
 
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
-	ret = rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
-			     cb->cb_ops ? &nfsd4_cb_ops : &nfsd4_cb_probe_ops, cb);
-	if (ret != 0) {
-		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
-		nfsd4_queue_cb(cb);
+	/*
+	 * rpc_call_async() fails only when it can't allocate an rpc_task,
+	 * and it calls ->rpc_release before it returns.
+	 *
+	 * The probe's ->rpc_release only ends its inflight count, so send
+	 * the probe again under a new one. More than one probe can be in
+	 * flight on cl_cb_null, so it can't use NO_TASK: an older probe's
+	 * release could take a newer probe's flag.
+	 */
+	if (!cb->cb_ops) {
+		if (rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
+				   &nfsd4_cb_probe_ops, cb))
+			nfsd4_run_cb(cb);
+		return;
 	}
+	/*
+	 * Every task that is created runs ->rpc_call_done before
+	 * ->rpc_release, and that clears NO_TASK. A release that still
+	 * sees NO_TASK requeues the callback, so there's nothing left to
+	 * do here when the call fails. RUNNING keeps a callback with ops
+	 * to one instance at a time, so its flag is its own.
+	 */
+	set_bit(NFSD4_CALLBACK_NO_TASK, &cb->cb_flags);
+	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
+		       &nfsd4_cb_ops, cb);
 }
 
 void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 0b291826e225..26502c0920af 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -107,6 +107,7 @@ struct nfsd4_callback {
 #define NFSD4_CALLBACK_RUNNING		(0)
 #define NFSD4_CALLBACK_WAKE		(1)
 #define NFSD4_CALLBACK_REQUEUE		(2)
+#define NFSD4_CALLBACK_NO_TASK		(3)
 	unsigned long cb_flags;
 	const struct nfsd4_callback_ops *cb_ops;
 	struct work_struct cb_work;

-- 
2.56.1

