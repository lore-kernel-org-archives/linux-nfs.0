Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021614;
	b=5XqlcWg0QVoUzJC2IGfjEGV8ko4GnwafL9mxIBpncNA+j8DvXmNz1gvYAHlkCiTe9Grt
	 T1khmqWwVBdlU70hybkxz77zOMF99nXUq4mM2O9n7/+cJdseldN4E1uEpElvGHEPDgwYe
	 yXzocqUL1n3ScBD2W9zic6ssD1IjlHio16RZi73UL1WhYUJPR4mX1RZ6S0K+y4uwLuaZA
	 WYt+x3OEYapS+9ftRFZBieQnamfml7OfMxFfvQ1atemEG+dZlhoTDlaVCIcpxBPY2wN+K
	 m5tCaQ8D0HHhTOffPTDFCh0KXy5jLNG0eeHjDF0a1c9VHwbMM0aEV7qaVZ4+JjcPZdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021614;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5IKpbLkrfvHRvA/7aykrFXFPM/sqvaneaO0k5hFoPFA=;
	b=qs2pI4yoINWa0PVQWFrV2kqVP36t/D+lFNDD52xZJF9o3Gi+WV0BQoRbH4889g7PLtj8
	 zY+HbTjFJYACt0/qkDNelQbXYcufrHat9auG9WUx5nsHlrdItDlk4A/+AbN90K+9wEsGQ
	 hKClsRRD3gg47Bj0R7jZkDTcWprvUN1B1jBUWF+m6s8mgsp//Jm6Ibm0ipr8CTpWIOXbw
	 CoJgLuZB1V+5krdpoBg76i1VMfE9TzE46s2T3j2pH40HH4PCVzCzwXN14AQeIDvcY/yD1
	 G/jHpgSM0FEwwMqnN2g3GpxObQ8XXzQ5BpYYSOjt8yLDIRm3fpMsK+3NhqUdmeOxUaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QCeN/HrV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4886B606A331;
	Fri, 11 Dec 2026 20:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCeN/HrV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021613;
	b=feg3JZ+YYEbparLfUgnQ7T0BR66xQMmi6x6C3scepR9MleW+lp0kqhhb/1DaQelRjrNn
	 b5gE5CU7osLu8zh3Mz/3MtrKccdu7Q5iR8KBSEMuRD+/ioouhbTTCgfylWPaKqISUqNuz
	 f3DWlk2F4TRw65orbEG15G/feAtzKksLG25lMgX+bqmEcXWHkOc3V5JFE69lhJx0zHwhd
	 iPMYHnBDckdK3tu/dybinLv0exvuxjO2LJJxm5CAv6aVJXx9WI+5SEK2T9QcAU1cH47AB
	 oYzi/+fygg7QfVZpzDkF6Gt3ZAasEHvJ6OW/b52byViCejfDFXWD1pTKZ7FbRDELnkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5IKpbLkrfvHRvA/7aykrFXFPM/sqvaneaO0k5hFoPFA=;
	b=i3HA3yGFRQP87gWFY5uy2WTNgR4qMxnoKjbeochvfXmOs75YBrSFYbkvb8jwnEkDIKNi
	 aju19fBZsZdA8lVf4gumvPLl5WVt9gEYzYgou0ODgjsCwtr/DNHadgamgdUOkdD8laVs5
	 +o21fK4tsfUNytu8D1nDrlqigAjruSA4m0yHYN1Yqfqg3cIf9Ikzh7FOOvKa8RwZhDfg0
	 WrFJ7h03a/17QZfCEOkKgM2nQH/cLCnRqTSSY5AxLVSkTtG3LfWzuDG74IxEDBuno32+Q
	 lja6ETCdIdgyxdBFA4OSqYyESA3P0fTAAwTllburOFARSqFRnne9S9xd8fbnifLf6Hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D44E1F01564;
	Fri, 11 Dec 2026 20:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021613;
	bh=5IKpbLkrfvHRvA/7aykrFXFPM/sqvaneaO0k5hFoPFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QCeN/HrVl4IdxF108UDMDCEfvTTJWYIHuHVCAIjDlGkXPhmu5+QkOb/uMAwiAeH5f
	 zGWXqacz5MWFXgyTzx448a2VWnfX49FgCuqhirhRtXxClaQi06mihyoXci/lAPr/1g
	 4lbfQyHLpeJd8cSDM4oHgfmFCFx5ZjtTYHTBiXwv5Oaq6+ZBvigr6OpXObawbM3hh+
	 9WFW3tlzmZ+jykedn6fOV+M2ftG1T8AvgskOKfN6xdZ/1b3ZrXSYluTGxBFR9olneQ
	 /fLHmunUZKbzGLlWa2ShNoFdqc1P0Y1Xir11p8s8MBVOPvNV9O2fxCEfv19dtg7ayu
	 l3/kxEiMd6eYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C262552A74;
	Fri, 11 Dec 2026 20:40:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 20:35:36 +0000
Subject: [PATCH 6.6.y 2/2] nfs: use nfsi->rwsem to protect traversal of the
 file lock list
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
Message-Id: <20261211-nfs-lock-66-v1-2-2814bee51922@certik.com>
References: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
In-Reply-To: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
To: stable@vger.kernel.org
Cc: Yang Erkun <yangerkun@huawei.com>, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021335; l=6854;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=2aQtzZE0IL1WxjUTjYGLRt1zsI/uemBnBnAWPR0QF8A=;
 b=XuFbYIagsNyHNxgVqj5oMoD+b8GQ96zmdssWjfn7zAfc3gKV6R2zxng5aYLeHVOvm10RRtYUp
 rXzw0b9JA9zB1otuktzY0aQYg2CtlNplzryUEN9pEl9xvQMnY2FZk3j
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Yang Erkun <yangerkun@huawei.com>

commit 4837fb36219e6c08b666bc31a86841bad8526358 upstream.

Lingfeng identified a bug and suggested two solutions, but both appear
to have issues.

Generally, we cannot release flc_lock while iterating over the file lock
list to avoid use-after-free (UAF) problems with file locks. However,
functions like nfs_delegation_claim_locks and nfs4_reclaim_locks cannot
adhere to this rule because recover_lock or nfs4_lock_delegation_recall
may take a long time. To resolve this, NFS switches to using nfsi->rwsem
for the same protection, and nfs_reclaim_locks follows this approach.
Although nfs_delegation_claim_locks uses so_delegreturn_mutex instead,
this is inadequate since a single inode can have multiple nfs4_state
instances. Therefore, the fix is to also use nfsi->rwsem in this case.

Furthermore, after commit c69899a17ca4 ("NFSv4: Update of VFS byte range
lock must be atomic with the stateid update"), the functions
nfs4_locku_done and nfs4_lock_done also break this rule because they
call locks_lock_inode_wait without holding nfsi->rwsem. Simply adding
this protection could cause many deadlocks, so instead, the call to
locks_lock_inode_wait is moved into _nfs4_proc_setlk. Regarding the bug
fixed by commit c69899a17ca4 ("NFSv4: Update of VFS byte range
lock must be atomic with the stateid update"), it has been resolved
after commit 0460253913e5 ("NFSv4: nfs4_do_open() is incorrectly triggering
state recovery") because all slots are drained before calling
nfs4_do_reclaim, which prevents concurrent stateid changes along this path.
Also, nfs_delegation_claim_locks does not cause this concurrency either
since when _nfs4_proc_setlk is called with NFS_DELEGATED_STATE, no RPC is
sent, so nfs4_lock_done is not called. Therefore,
nfs4_lock_delegation_recall from nfs_delegation_claim_locks is the first
time the stateid is set.

Reported-by: Li Lingfeng <lilingfeng3@huawei.com>
Closes: https://lore.kernel.org/all/20250419085709.1452492-1-lilingfeng3@huawei.com/
Closes: https://lore.kernel.org/all/20250715030559.2906634-1-lilingfeng3@huawei.com/
Fixes: c69899a17ca4 ("NFSv4: Update of VFS byte range lock must be atomic with the stateid update")
Signed-off-by: Yang Erkun <yangerkun@huawei.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ adapted to 6.6.y: use fl_flags, 6.6.y has no file_lock_core ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6.y still keeps the lock flags in file_lock::fl_flags; otherwise the
same as upstream. Testing is described in the cover letter.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 fs/nfs/delegation.c     |  9 ++++++++-
 fs/nfs/nfs4proc.c       | 22 +++++++++++-----------
 include/linux/nfs_xdr.h |  1 -
 3 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 137d87808b1a..c112a9340f42 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -145,6 +145,7 @@ int nfs4_check_delegation(struct inode *inode, fmode_t flags)
 static int nfs_delegation_claim_locks(struct nfs4_state *state, const nfs4_stateid *stateid)
 {
 	struct inode *inode = state->inode;
+	struct nfs_inode *nfsi = NFS_I(inode);
 	struct file_lock *fl;
 	struct file_lock_context *flctx = locks_inode_context(inode);
 	struct list_head *list;
@@ -154,6 +155,9 @@ static int nfs_delegation_claim_locks(struct nfs4_state *state, const nfs4_state
 		goto out;
 
 	list = &flctx->flc_posix;
+
+	/* Guard against reclaim and new lock/unlock calls */
+	down_write(&nfsi->rwsem);
 	spin_lock(&flctx->flc_lock);
 restart:
 	for_each_file_lock(fl, list) {
@@ -161,8 +165,10 @@ static int nfs_delegation_claim_locks(struct nfs4_state *state, const nfs4_state
 			continue;
 		spin_unlock(&flctx->flc_lock);
 		status = nfs4_lock_delegation_recall(fl, state, stateid);
-		if (status < 0)
+		if (status < 0) {
+			up_write(&nfsi->rwsem);
 			goto out;
+		}
 		spin_lock(&flctx->flc_lock);
 	}
 	if (list == &flctx->flc_posix) {
@@ -170,6 +176,7 @@ static int nfs_delegation_claim_locks(struct nfs4_state *state, const nfs4_state
 		goto restart;
 	}
 	spin_unlock(&flctx->flc_lock);
+	up_write(&nfsi->rwsem);
 out:
 	return status;
 }
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 325bb88d1ee7..d3b90b225d02 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -6958,7 +6958,6 @@ static void nfs4_locku_done(struct rpc_task *task, void *data)
 	switch (task->tk_status) {
 		case 0:
 			renew_lease(calldata->server, calldata->timestamp);
-			locks_lock_inode_wait(calldata->lsp->ls_state->inode, &calldata->fl);
 			if (nfs4_update_lock_stateid(calldata->lsp,
 					&calldata->res.stateid))
 				break;
@@ -7222,11 +7221,6 @@ static void nfs4_lock_done(struct rpc_task *task, void *calldata)
 	case 0:
 		renew_lease(NFS_SERVER(d_inode(data->ctx->dentry)),
 				data->timestamp);
-		if (data->arg.new_lock && !data->cancelled) {
-			data->fl.fl_flags &= ~(FL_SLEEP | FL_ACCESS);
-			if (locks_lock_inode_wait(lsp->ls_state->inode, &data->fl) < 0)
-				goto out_restart;
-		}
 		if (data->arg.new_lock_owner != 0) {
 			nfs_confirm_seqid(&lsp->ls_seqid, 0);
 			nfs4_stateid_copy(&lsp->ls_stateid, &data->res.stateid);
@@ -7335,11 +7329,10 @@ static int _nfs4_do_setlk(struct nfs4_state *state, int cmd, struct file_lock *f
 	msg.rpc_argp = &data->arg;
 	msg.rpc_resp = &data->res;
 	task_setup_data.callback_data = data;
-	if (recovery_type > NFS_LOCK_NEW) {
-		if (recovery_type == NFS_LOCK_RECLAIM)
-			data->arg.reclaim = NFS_LOCK_RECLAIM;
-	} else
-		data->arg.new_lock = 1;
+
+	if (recovery_type == NFS_LOCK_RECLAIM)
+		data->arg.reclaim = NFS_LOCK_RECLAIM;
+
 	task = rpc_run_task(&task_setup_data);
 	if (IS_ERR(task))
 		return PTR_ERR(task);
@@ -7451,6 +7444,13 @@ static int _nfs4_proc_setlk(struct nfs4_state *state, int cmd, struct file_lock
 	up_read(&nfsi->rwsem);
 	mutex_unlock(&sp->so_delegreturn_mutex);
 	status = _nfs4_do_setlk(state, cmd, request, NFS_LOCK_NEW);
+	if (status)
+		goto out;
+
+	down_read(&nfsi->rwsem);
+	request->fl_flags &= ~(FL_SLEEP | FL_ACCESS);
+	status = locks_lock_inode_wait(state->inode, request);
+	up_read(&nfsi->rwsem);
 out:
 	request->fl_flags = flags;
 	return status;
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index 4259917885c1..5b1acee6f4e4 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -563,7 +563,6 @@ struct nfs_lock_args {
 	struct nfs_lowner	lock_owner;
 	unsigned char		block : 1;
 	unsigned char		reclaim : 1;
-	unsigned char		new_lock : 1;
 	unsigned char		new_lock_owner : 1;
 };
 

-- 
2.43.0


