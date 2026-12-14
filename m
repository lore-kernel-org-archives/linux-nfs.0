Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289273;
	b=4hYTzpHcxyEEx7E2G6ABU4FkCRafIE8F9ILxesi+s6gohtQ3ZULQzYcOVE0wnDNY8ADV
	 QT28ivApLx8ovnN0D4utm9ku0+Jx4HITvnInKnicNOTGrDhAjHDLZ804N0IuEZa8CeFd0
	 0kW3oLio5BjFERcX7f5SYVxYd7NCZ9yegIbn5Zdb7CDpvmMGFjQZAwCxZhAc66OF8r4vN
	 N5Briwe3dyk3sgLfJacHB3Acd7CYx2ISIjlxpa39G8WFNLBaKaAvdEgdjjWS53UXuzVcl
	 ge2t7lNu2/24M5nPtqNKpuTrhctClhrwWlLiwmnAKHcoZoUeSQiwr0iik20yCrJnM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPUuRS3SEfHnNzQMR/ezY5/egU4ZzWnIKkRLyscBrD4=;
	b=ewWs4v7VwYdHpqMa1KEpfnl3Kot4A9L2SIoLcEoWG96B2Qk4KuhI+IlZirYO91nlyr8u
	 D5jfb/f5tF7yl0rMW2rPso1rP/lDqRDbEc6MZk8c6uABsbQMUdg6wtPWxZvA9y/WYy4P8
	 N+s/pxuxy+OEBU5mJ1nn0hSCC9D+rJ9C/qgik5uRADp9PcrJwa6JK2XXgDTzpxY3kD4P1
	 CfoRuLur3HOt4cNEXPOsZMEIgqdAjFNuiZljp8ho2cU7nZ3TjrrvcR9eAY783m7RTMUNt
	 5VfXhUtE5isT2DGx3o0bhWuNvxZtgiWW/ohtucjVyZOufve13yPa1WWQ0HIN2W/FUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUFIwdCB;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E81C606A338
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 23:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E81C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUFIwdCB
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99f22e15866so4466241.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 15:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289269; x=1797894069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPUuRS3SEfHnNzQMR/ezY5/egU4ZzWnIKkRLyscBrD4=;
        b=HUFIwdCBlIgYnHIpjd9sJ3zN0cjJFp68A/pvfd5vxzeFNB2lvShJ/6Nz2Z6NcJYPym
         djBUyVPMpAmf5r5KgQlduw02r17kfBKV/aZ7U/NxDh1aOhTWiF/kEcRTvJeDecHehmBd
         LbeUKp0NuIiSKplrNPDKoamwdOsQsQ4+/GCNcObKcNEjGoGSIsOTSv0T1PpCPLrzLcwH
         pmpA/zXxqGGZERBoKG03o9tZDB4RMSR+8YQJd5okMUlWy8MpaaPswb1mYiTcpinMnN/w
         Nou4gByRDEfcwD4iLRmzBLChGEpn2gG6m1e8JX2NPJDDZpA+hB5bL5Ww0+AU5sDerzoV
         LkYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289269; x=1797894069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iPUuRS3SEfHnNzQMR/ezY5/egU4ZzWnIKkRLyscBrD4=;
        b=j7+pyJBVFeuSsZQk3cm7zlW8BVaBxw/fYRFksP4iFEIuUo/tai+jD2/Z+bFPyHyjeT
         4sun8u9nDQVg95FSrBZHl/KDCKAws1L7b6o8ATVSKCvBiw821XRqUzlqygduC775pwfr
         mQHMa4ZGQS+CbMOAOX9IZt3/LB9rOXR6RpqJLkbKN4W2mWOwlm0xV5TZnGJBLdS2M1Xl
         iEEyVDAHi2/5C/ZOCDE6f/9n5GN0Iv3lvciYfXNAecR6VEoEKN3tdttBC9A/C1cul6Lp
         C4niTSPpWOAm0mXyvGARwtoZyPdDr69SwuONnHOOR+skW9VcfJ7Rq1+m4xTFexCpziTB
         rB0g==
X-Forwarded-Encrypted: i=1; AL+hErFee6+jryus4LogKWnNeY2/y7lJl7lmqHniOBOB9+BqKtEx48oTnFS/Cm8jTlkTj0ZsQjSqgKxOUVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzDYflVmif331r2N8k1xEolM2BIyfjJzwP4EoTQchO7g5ZEYgf
	YEGvO+n3tlORXoCVdhfajpgl/AHxPhtJ4634gR3YY2jPrWJiX2G43a1z6ZwYeySZe8Y=
X-Gm-Gg: AZFdTZecQknqEBZgV3BRv8HUlmAucIxgdJhAQBoZiSRbe6uzZeHZHsUjB7cuXicXjZT
	0fCaNAi4WcbIJ62hwcD4Xi2LefoH9rr3TuRZC96AxcU3tWCdMrO0+BhrEgc6/aquWZxYL1bs7Ws
	+uvFNcm5VJBgfV5gBeNTRxmz+z25qYiYqqNyOlWRyfaA7Mqqy5TSVHse+NTUYES9RiNBf3rInws
	xGsfUCOPetm3LFnpGHnA0SGDa/SeRPR3Opejedw0mWlZ1o5qeqOBoyMd6le38LhDqcy0+dMJDWo
	6dZlwojQ5VcddPK+QKRbWwGRJoybT8fJV+1GABUjO0Iby3hpM2m97p7bxxMnUhCg5GdOZMqRq29
	K7XqFqwvXykB9WPw0n5XNqnGVN2t29S9QrIsplxVzq2TQtm0iwDg9n2rrjgKMic/7qsNu+cn2BH
	um739eyWQE+KIlGu6Pfn+eMqwuGzZJC6Klpr+oP1dtBAOyXbQjfvL89IUJZ6YN7XU7+IAqED9ca
	eQHhIMbD3KNmoYf2mLxKenENwPC7onfT0KZlqGX8jv+ar4wrLNMtMxPb8XrI+j84TvNzTQSO+9i
	xu/D57ygDn6reteciwrlhk9kbQfWpJEH+anQ96MFzGROb1wd5P79j0GBOj1wqrYn7nAa5W/+50v
	qn7chg3IWITdS6CQqqjLuHZ/xMym7Ub7AE8yA
X-Received: by 2002:a05:6102:e0d:b0:7cc:94e0:ad23 with SMTP id ada2fe7eead31-7dbbf3ace6bmr80295137.31.1797289269110;
        Mon, 14 Dec 2026 15:01:09 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d0f4dsm2884266d6.8.2026.12.14.15.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:01:08 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 2/2] NFSv4.1: Serialize CLOSE and OPEN_DOWNGRADE per nfs4_state
Date: Mon, 14 Dec 2026 18:00:29 -0500
Message-ID: <20261214230029.17198-3-achillesgaikwad@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230029.17198-1-achillesgaikwad@gmail.com>
References: <20261214230029.17198-1-achillesgaikwad@gmail.com>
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

Since commit 63f5f796af61 ("NFSv4.1: Allow parallel
OPEN/OPEN_DOWNGRADE/CLOSE"), NFSv4.1+ CLOSE and OPEN_DOWNGRADE tasks no
longer serialize on the open owner's so_seqid (calldata->arg.seqid is
NULL). Because the NFS_O_*_STATE flags remain set in nfs4_state->flags
until the RPC completes, two concurrent tasks can put CLOSE or
OPEN_DOWNGRADE for the same nfs4_state on the wire at once: e.g. a
writer closing (OPEN_DOWNGRADE) while the last reader closes (CLOSE)
before it completes, or a CLOSE that hits NFS4ERR_OLD_STATEID from a
racing OPEN and restarts while another CLOSE for the new open also runs.

The server closes the open state on the first CLOSE and replies
NFS4ERR_BAD_STATEID to the other call. A refused CLOSE wastes a round
trip; a refused OPEN_DOWNGRADE goes through nfs4_close_done() into
nfs4_async_handle_exception(), marking the stateid invalid and
scheduling state recovery.

Add NFS_STATE_CLOSE_CLAIMED to nfs4_state->flags, a shared waitqueue
so_close_wq to struct nfs4_state_owner, and a state_claimed boolean to
struct nfs4_closedata. In nfs4_close_prepare(), under sp->so_lock,
NFSv4.1+ tasks that need to send CLOSE or OPEN_DOWNGRADE atomically
claim NFS_STATE_CLOSE_CLAIMED or sleep on sp->so_close_wq until the
active task finishes. Release the claim and wake sp->so_close_wq under
sp->so_lock on every sleep and exit path (out_release, out_no_action,
nfs4_wait_on_layoutreturn(), failed nfs4_setup_sequence(), and
nfs4_free_closedata()). Holding sp->so_lock across both
test_and_set_bit() plus rpc_sleep_on() and clear_bit() plus
rpc_wake_up() avoids lost wakeups.

Session-level retries (!nfs4_sequence_done()) keep state_claimed so no
second CLOSE or OPEN_DOWNGRADE races with a retransmitted call on the
same slot. If the slot is freed and nfs4_setup_sequence() must wait for
a new slot, nfs4_close_prepare() releases the claim before sleeping.
Op-level restarts via out_restart release the claim so the next claimant
recomputes call_close from current state. NFSv4.0 tasks have a non-NULL
arg.seqid and bypass this path, keeping existing so_seqid serialization
unchanged.

Tested with two-client multi-threaded open/close stress (8x16 threads
per client across 32 files, plus 16x16 OPEN_DOWNGRADE+CLOSE stress)
against knfsd on XFS under KASAN and lockdep: NFSv4.1 BAD_STATEID
dropped from 32,259 to 0 over 60s (+19.4% throughput); dedicated
OPEN_DOWNGRADE+CLOSE stress hit 0 BAD_STATEID and 0 error-driven state
recovery across both NFSv4.1 and NFSv4.2; NFSv4.2 two-client close
stress dropped from 34,915 to 3 residual BAD_STATEID from an unrelated
knfsd WANT_OPEN_XOR_DELEGATION race (+26.3% throughput). Verified with
20-cycle SIGKILL + umount -f stress (0 stuck waiters), xfstests -g quick
(zero regressions against baseline), nfstest (1,387/1,387), and pNFS
LAYOUT_SCSI with zero dmesg splats.

Fixes: 63f5f796af61 ("NFSv4.1: Allow parallel OPEN/OPEN_DOWNGRADE/CLOSE")
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
 fs/nfs/nfs4_fs.h   |  2 ++
 fs/nfs/nfs4proc.c  | 45 ++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfs/nfs4state.c |  2 ++
 fs/nfs/nfs4trace.h |  4 +++-
 4 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 2ad2efc43bb9..08475fe3b694 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -126,6 +126,7 @@ struct nfs4_state_owner {
 	unsigned long	     so_flags;
 	struct list_head     so_states;
 	struct nfs_seqid_counter so_seqid;
+	struct rpc_wait_queue so_close_wq;
 	struct mutex	     so_delegreturn_mutex;
 };
 
@@ -180,6 +181,7 @@ enum {
 	NFS_CLNT_DST_SSC_COPY_STATE,    /* dst server open state on client*/
 	NFS_CLNT_SRC_SSC_COPY_STATE,    /* src server open state on client*/
 	NFS_SRV_SSC_COPY_STATE,		/* ssc state on the dst server */
+	NFS_STATE_CLOSE_CLAIMED,	/* CLOSE/OPEN_DOWNGRADE in flight */
 };
 
 struct nfs4_state {
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 13f4e2570b73..e0b1aedb53c3 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3566,14 +3566,47 @@ struct nfs4_closedata {
 	struct nfs_fattr fattr;
 	unsigned long timestamp;
 	unsigned short retrans;
+	bool state_claimed;
 };
 
+static bool nfs4_close_claim_state_locked(struct rpc_task *task,
+					  struct nfs4_closedata *calldata)
+{
+	struct nfs4_state *state = calldata->state;
+	struct nfs4_state_owner *sp = state->owner;
+
+	lockdep_assert_held(&sp->so_lock);
+	if (calldata->arg.seqid || calldata->state_claimed)
+		return true;
+	if (test_and_set_bit(NFS_STATE_CLOSE_CLAIMED, &state->flags)) {
+		rpc_sleep_on(&sp->so_close_wq, task, NULL);
+		return false;
+	}
+	calldata->state_claimed = true;
+	return true;
+}
+
+static void nfs4_close_release_state(struct nfs4_closedata *calldata)
+{
+	struct nfs4_state *state = calldata->state;
+	struct nfs4_state_owner *sp = state->owner;
+
+	if (!calldata->state_claimed)
+		return;
+	calldata->state_claimed = false;
+	spin_lock(&sp->so_lock);
+	clear_bit(NFS_STATE_CLOSE_CLAIMED, &state->flags);
+	rpc_wake_up(&sp->so_close_wq);
+	spin_unlock(&sp->so_lock);
+}
+
 static void nfs4_free_closedata(void *data)
 {
 	struct nfs4_closedata *calldata = data;
 	struct nfs4_state_owner *sp = calldata->state->owner;
 	struct super_block *sb = calldata->state->inode->i_sb;
 
+	nfs4_close_release_state(calldata);
 	if (calldata->lr.roc)
 		pnfs_roc_release(&calldata->lr.arg, &calldata->lr.res,
 				calldata->res.lr_ret);
@@ -3650,6 +3683,7 @@ static void nfs4_close_done(struct rpc_task *task, void *data)
 			res_stateid, calldata->arg.fmode);
 out_release:
 	task->tk_status = 0;
+	nfs4_close_release_state(calldata);
 	nfs_release_seqid(calldata->arg.seqid);
 	nfs_refresh_inode(calldata->inode, &calldata->fattr);
 	dprintk("%s: ret = %d\n", __func__, task->tk_status);
@@ -3668,6 +3702,7 @@ static void nfs4_close_prepare(struct rpc_task *task, void *data)
 	struct nfs_server *server = NFS_SERVER(inode);
 	struct pnfs_layout_hdr *lo;
 	bool is_rdonly, is_wronly, is_rdwr;
+	bool state_busy;
 	int call_close = 0;
 
 	if (nfs_wait_on_sequence(calldata->arg.seqid, task) != 0)
@@ -3697,14 +3732,19 @@ static void nfs4_close_prepare(struct rpc_task *task, void *data)
 	nfs4_sync_open_stateid(&calldata->arg.stateid, state);
 	if (!nfs4_valid_open_stateid(state))
 		call_close = 0;
+	state_busy = call_close && !nfs4_close_claim_state_locked(task, calldata);
 	spin_unlock(&state->owner->so_lock);
 
+	if (state_busy)
+		goto out_wait;
+
 	if (!call_close) {
 		/* Note: exit _without_ calling nfs4_close_done */
 		goto out_no_action;
 	}
 
 	if (!calldata->lr.roc && nfs4_wait_on_layoutreturn(inode, task)) {
+		nfs4_close_release_state(calldata);
 		nfs_release_seqid(calldata->arg.seqid);
 		goto out_wait;
 	}
@@ -3740,10 +3780,13 @@ static void nfs4_close_prepare(struct rpc_task *task, void *data)
 	if (nfs4_setup_sequence(NFS_SERVER(inode)->nfs_client,
 				&calldata->arg.seq_args,
 				&calldata->res.seq_res,
-				task) != 0)
+				task) != 0) {
+		nfs4_close_release_state(calldata);
 		nfs_release_seqid(calldata->arg.seqid);
+	}
 	return;
 out_no_action:
+	nfs4_close_release_state(calldata);
 	task->tk_action = NULL;
 out_wait:
 	nfs4_sequence_done(task, &calldata->res.seq_res);
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..d736d255b105 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -477,6 +477,7 @@ nfs4_alloc_state_owner(struct nfs_server *server,
 	spin_lock_init(&sp->so_lock);
 	INIT_LIST_HEAD(&sp->so_states);
 	nfs4_init_seqid_counter(&sp->so_seqid);
+	rpc_init_wait_queue(&sp->so_close_wq, "Close waitqueue");
 	atomic_set(&sp->so_count, 1);
 	INIT_LIST_HEAD(&sp->so_lru);
 	mutex_init(&sp->so_delegreturn_mutex);
@@ -500,6 +501,7 @@ nfs4_reset_state_owner(struct nfs4_state_owner *sp)
 
 static void nfs4_free_state_owner(struct nfs4_state_owner *sp)
 {
+	rpc_destroy_wait_queue(&sp->so_close_wq);
 	nfs4_destroy_seqid_counter(&sp->so_seqid);
 	put_cred(sp->so_cred);
 	kfree(sp);
diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index d9f5e2dff9fe..17d3a08b4750 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -876,6 +876,7 @@ TRACE_DEFINE_ENUM(NFS_STATE_CHANGE_WAIT);
 TRACE_DEFINE_ENUM(NFS_CLNT_DST_SSC_COPY_STATE);
 TRACE_DEFINE_ENUM(NFS_CLNT_SRC_SSC_COPY_STATE);
 TRACE_DEFINE_ENUM(NFS_SRV_SSC_COPY_STATE);
+TRACE_DEFINE_ENUM(NFS_STATE_CLOSE_CLAIMED);
 
 #define show_nfs4_state_flags(flags) \
 	__print_flags(flags, "|", \
@@ -893,7 +894,8 @@ TRACE_DEFINE_ENUM(NFS_SRV_SSC_COPY_STATE);
 		{ BIT(NFS_STATE_CHANGE_WAIT),		"CHANGE_WAIT" }, \
 		{ BIT(NFS_CLNT_DST_SSC_COPY_STATE),	"CLNT_DST_SSC_COPY" }, \
 		{ BIT(NFS_CLNT_SRC_SSC_COPY_STATE),	"CLNT_SRC_SSC_COPY" }, \
-		{ BIT(NFS_SRV_SSC_COPY_STATE),		"SRV_SSC_COPY" })
+		{ BIT(NFS_SRV_SSC_COPY_STATE),		"SRV_SSC_COPY" }, \
+		{ BIT(NFS_STATE_CLOSE_CLAIMED),		"CLOSE_CLAIMED" })
 
 #define show_nfs4_lock_flags(flags) \
 	__print_flags(flags, "|", \
-- 
2.56.1

