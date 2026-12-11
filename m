Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021614;
	b=0HVs2u9/b+M6/scsjltdUCRHGa8iz2CThcB/qPJiCT0wr1ktsV9kU+aCSBFLcK+mz+32
	 KSGCjAseOrzEAbn5RGLue3yZ/ESRiQOKOxMHL17ctRQNzE5AgS7XxErGraHm0HTjJNZli
	 +wVG5tGPsPESuS78CrMAeZ/gxFnsbeOdKwwoNznpiIDUtBLJCaJH9bo9f4NdYAnU1Mpj8
	 fRpqjLslPkrJqyJMi/jyL0UzClx3C6B31P5YIAMxnAVS09umVP7yr0hdFOMGxQ8Imgh+z
	 m8o1GyEQIVQui9L0qrRFcaP11mFmB58bQEn/7pjx2qdIKplWrtkJg5ybz/kxjPt1o9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021614;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Jc2yQpDXVglm+n3HZ5OYbo8WAvn4aQY+r5UcKaE4AC4=;
	b=ZXqwYhNONZede/UfqNo38ZtXpcArXjFhGbHw2Y0Nx3cGResiNB5l11N+6pOdhBJO9COb
	 aS+V2kJ4x7bnGCQKeU/LZLPBsrUk7WKLWfw33DPExZYxnRYZDPjFJFsdonC4pE1XmciSW
	 ZDssjN4Nq95VGT9WfEypVeNptZ1RvlMXYd6STU5yhIa3ankXZUUN/6R48DvfJ8afrpqgo
	 JAXpk5DkCMYjXNwyjU2ZN88U51XleSu58UaqXzasPL8tEum+1hdd6PNHQpTQJ7xsNN+uF
	 kDNwtQQciBjMD6OiV/12RxedcrpWO45jcdKm3sUHVBgLCGt1zz8t4xNXfkDP4BXID8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgpz+5vY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEA5606A32F;
	Fri, 11 Dec 2026 20:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgpz+5vY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021613;
	b=3ZFWeg4NEI7PwdXgIs2HWa3uIO2UyH1sG+1nklzK1a6ulH5fBKEEt12gxXNen0GbxGVl
	 QGOPe+T7Pk740q5eShi92E82Wci5/OQE26VbLdKXGPwX2mw3pw8SMA0zGfzq0Wv2S55bd
	 MzcUReBXUmW8dDAOcLilpj5seYhJLLrwQKsAhzSF+ggeA3sLgNXmEa8iXP0eY3hX7dvOC
	 D8ly980rfBbvoIRbMm68Z/QVT9mH19z1TNYVN1IdxZdH3yP5SVaJ5K+H1JUfKbAcgibt+
	 le/8+vb32cW++8MqxRfYazDpq0FqJHtdGETToo4ydg3KK3u5amZqcpg2v2R8cub005w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Jc2yQpDXVglm+n3HZ5OYbo8WAvn4aQY+r5UcKaE4AC4=;
	b=iBVA/8E24JMEfVfufbsOFIUF6Ob2QU4FaGEudARTqiFqftGQvCREy1GASi6moQ3udk13
	 PAYxC0P2F3fNA0zWb6i1c+3w90x7zCBKrWZVVJ9h39Dymz68Rdoe+cTw75wUZ2Z5qurEN
	 TvMlnerFYltVj134s8Hpzgha3LHPmMletI1D/8QQeIpTtVfDMCWlw85k7oe7jj5B4BaHu
	 jz78wbR07UFxiK8UE5DW1K44fsy4HrcmnXnGWbroqHHuaiAFmN98rXmPMOXlErCmQnvKl
	 SzZljlPn9BPhZFRddqCo5nxyYp6GaEd4ZbNIBIF/duxV5mr7O0tZZjZnV4a9oXScP8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0262E1F01563;
	Fri, 11 Dec 2026 20:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021613;
	bh=Jc2yQpDXVglm+n3HZ5OYbo8WAvn4aQY+r5UcKaE4AC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fgpz+5vYcaGzEm+k4DXfa296/s5XeIXBe0OGe1pOJq6HGJ42zVDa3HM/C9Dxs6RGB
	 9mh4zR8sf0XjIVBXMcJdw2njZtwPbQcCCmK25+0gl/A464/HzFbJc2xMlFmKClpE5x
	 wF0mSgBiH6JrVUlCEReWwUM14b/lzgkKJphiVLhRfxHfzNBVtK/xlsy3KEttRyb2hG
	 2Y1EDdHJK7EP+kyz3T7PMUgw2lOE/+ocZmWOJCUdJBwOGno3iuziTXUM5C676F1sxD
	 2RFJpAPalwmxhEMIVzHrktZbgqPwuVz1Dw1zgmwYYjhk3Bv06MvZOY26Rarq8ODY3l
	 Qvb+2xIEGzJyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87BA752A72;
	Fri, 11 Dec 2026 20:40:12 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 20:35:35 +0000
Subject: [PATCH 6.6.y 1/2] NFSv4: nfs4_do_open() is incorrectly triggering
 state recovery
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
Message-Id: <20261211-nfs-lock-66-v1-1-2814bee51922@certik.com>
References: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
In-Reply-To: <20261211-nfs-lock-66-v1-0-2814bee51922@certik.com>
To: stable@vger.kernel.org
Cc: Yang Erkun <yangerkun@huawei.com>, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Anna Schumaker <anna@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021334; l=5764;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=eYVf9u9tZbgRaMQ0LvJ3FLaiB0npyXlZGyIHuHWidHg=;
 b=PO/waCQMPnB7FBi8tKsYF4baiUH2dfJl48FURw//2UAY+JI30AFci5lSOcfgCs9Gy9mkAwcu1
 7BymxpJ9zq5AwwXwh5Vp9dR6QL+4jcBPxQKuQh9b6u2GndaXUD9f9VQ
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Trond Myklebust <trond.myklebust@hammerspace.com>

commit 0460253913e50a2aec911fe83090d60397f17664 upstream.

We're seeing spurious calls to nfs4_schedule_stateid_recovery() from
nfs4_do_open() in situations where there is no trigger coming from the
server.
In theory the code path being triggered is supposed to notice that state
recovery happened while we were processing the open call result from the
server, before the open stateid is published. However in the years since
that code was added, we've also added the 'session draining' mechanism,
which ensures that the state recovery will wait until all the session
slots have been returned. In nfs4_do_open() the session slot is only
returned on exit of the function, so we don't need the legacy mechanism.

Signed-off-by: Trond Myklebust <trond.myklebust@hammerspace.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry pick. Prerequisite for the next patch: it adds the session
drain before lock reclaim that the fix depends on.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 fs/nfs/delegation.c |  4 ----
 fs/nfs/nfs4_fs.h    |  1 -
 fs/nfs/nfs4proc.c   |  7 +------
 fs/nfs/nfs4state.c  | 12 +++++++-----
 4 files changed, 8 insertions(+), 16 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 55b345a4b9e4..137d87808b1a 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -181,7 +181,6 @@ static int nfs_delegation_claim_opens(struct inode *inode,
 	struct nfs_open_context *ctx;
 	struct nfs4_state_owner *sp;
 	struct nfs4_state *state;
-	unsigned int seq;
 	int err;
 
 again:
@@ -202,12 +201,9 @@ static int nfs_delegation_claim_opens(struct inode *inode,
 		sp = state->owner;
 		/* Block nfs4_proc_unlck */
 		mutex_lock(&sp->so_delegreturn_mutex);
-		seq = raw_seqcount_begin(&sp->so_reclaim_seqcount);
 		err = nfs4_open_delegation_recall(ctx, state, stateid);
 		if (!err)
 			err = nfs_delegation_claim_locks(state, stateid);
-		if (!err && read_seqcount_retry(&sp->so_reclaim_seqcount, seq))
-			err = -EAGAIN;
 		mutex_unlock(&sp->so_delegreturn_mutex);
 		put_nfs_open_context(ctx);
 		if (err != 0)
diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 7efe74933a10..1f115acdfa34 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -120,7 +120,6 @@ struct nfs4_state_owner {
 	unsigned long	     so_flags;
 	struct list_head     so_states;
 	struct nfs_seqid_counter so_seqid;
-	seqcount_spinlock_t  so_reclaim_seqcount;
 	struct mutex	     so_delegreturn_mutex;
 };
 
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 021adf03580d..325bb88d1ee7 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3065,10 +3065,8 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	fmode_t acc_mode = _nfs4_ctx_to_accessmode(ctx);
 	struct inode *dir = d_inode(opendata->dir);
 	unsigned long dir_verifier;
-	unsigned int seq;
 	int ret;
 
-	seq = raw_seqcount_begin(&sp->so_reclaim_seqcount);
 	dir_verifier = nfs_save_change_attribute(dir);
 
 	ret = _nfs4_proc_open(opendata, ctx);
@@ -3121,11 +3119,8 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	if (ret != 0)
 		goto out;
 
-	if (d_inode(dentry) == state->inode) {
+	if (d_inode(dentry) == state->inode)
 		nfs_inode_attach_open_context(ctx);
-		if (read_seqcount_retry(&sp->so_reclaim_seqcount, seq))
-			nfs4_schedule_stateid_recovery(server, state);
-	}
 
 out:
 	if (!opendata->cancelled) {
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index ca99e662d774..3982301d9870 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -513,7 +513,6 @@ nfs4_alloc_state_owner(struct nfs_server *server,
 	nfs4_init_seqid_counter(&sp->so_seqid);
 	atomic_set(&sp->so_count, 1);
 	INIT_LIST_HEAD(&sp->so_lru);
-	seqcount_spinlock_init(&sp->so_reclaim_seqcount, &sp->so_lock);
 	mutex_init(&sp->so_delegreturn_mutex);
 	return sp;
 }
@@ -1697,7 +1696,6 @@ static int nfs4_reclaim_open_state(struct nfs4_state_owner *sp,
 	 * server that doesn't support a grace period.
 	 */
 	spin_lock(&sp->so_lock);
-	raw_write_seqcount_begin(&sp->so_reclaim_seqcount);
 restart:
 	list_for_each_entry(state, &sp->so_states, open_states) {
 		if (!test_and_clear_bit(ops->state_flag_bit, &state->flags))
@@ -1765,7 +1763,6 @@ static int nfs4_reclaim_open_state(struct nfs4_state_owner *sp,
 		spin_lock(&sp->so_lock);
 		goto restart;
 	}
-	raw_write_seqcount_end(&sp->so_reclaim_seqcount);
 	spin_unlock(&sp->so_lock);
 #ifdef CONFIG_NFS_V4_2
 	if (found_ssc_copy_state)
@@ -1775,7 +1772,6 @@ static int nfs4_reclaim_open_state(struct nfs4_state_owner *sp,
 out_err:
 	nfs4_put_open_state(state);
 	spin_lock(&sp->so_lock);
-	raw_write_seqcount_end(&sp->so_reclaim_seqcount);
 	spin_unlock(&sp->so_lock);
 	return status;
 }
@@ -1958,9 +1954,12 @@ static int nfs4_do_reclaim(struct nfs_client *clp, const struct nfs4_state_recov
 	struct nfs_server *server;
 	struct rb_node *pos;
 	LIST_HEAD(freeme);
-	int status = 0;
 	int lost_locks = 0;
+	int status;
 
+	status = nfs4_begin_drain_session(clp);
+	if (status < 0)
+		return status;
 restart:
 	rcu_read_lock();
 	list_for_each_entry_rcu(server, &clp->cl_superblocks, client_link) {
@@ -2723,6 +2722,9 @@ static void nfs4_state_manager(struct nfs_client *clp)
 		/* Detect expired delegations... */
 		if (test_and_clear_bit(NFS4CLNT_DELEGATION_EXPIRED, &clp->cl_state)) {
 			section = "detect expired delegations";
+			status = nfs4_begin_drain_session(clp);
+			if (status < 0)
+				goto out_error;
 			nfs_reap_expired_delegations(clp);
 			continue;
 		}

-- 
2.43.0


