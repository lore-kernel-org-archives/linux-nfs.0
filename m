Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798017846;
	b=Dtq5yDOAgGdQ7L8u68aElDhH0WhY57eocTmNDmTOMKruFyPdqovvfKwpP7vtdBF8HOqp
	 QVIRH/+jmSCPo5ygctBwcsBszFd7VVCowE7+/KeKI/41+ymL3AIZt6wkbJ9NmpT4EMoSF
	 UEUPfc9PbD1P6KHorUA2ngtFWOFt3EkXEFBba6n9FP71Co81paNz1TSI8/jXD/fo1JYet
	 K9iBNtNXWM6ju5Tq96XU9BWG0NwnKA5Tx2Knew87bLVHYU/6Z0unTz2tDUjFryrHDjRCS
	 XkPsPYUtXI876oDFseASwkq5Djqgogw23A0SVfhlBeworCARTozvfLpxt6KR59e/8xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N/v9iy4BdNM6n0KpEXQyrQZEKn+/xrt0B/HSkw6dCIU=;
	b=Dp5FEQLs9mUXc/94/NXIkoKspp3suiUKfBrRKPMHjcsK+pQxGhq5L2Eo/znDoZ6r1gPI
	 voR3kXh+Dxol1oBjIkWWcYFFFCtdjpUjkGKImQl2lVEDkw8KNpuME+3H5qgqljibXFD9W
	 khGK505tKrSnnHrtk3f9B0/kUm9PLqIThNJYWN4rOCSYsz1f8PIgNodcwm1gqBylMLZAx
	 +TnQbeLoebCnrJMUeLMnEeo9s+ygk4A1QOi/ltyh7f1T8w9HWzM+7l92ct1DtpInWPKJl
	 2wuflE32nSO3z9LGPrdkExtbpG0vNg1HRyeTLhF0OD8/IxZIFT8vfbZUhEzL2KLId8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/9DQCtk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB39606A333;
	Wed, 23 Dec 2026 09:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/9DQCtk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798017846;
	b=rwOq9vCiluHC9Dozj1yNVq02TKFB9fYFS9cNusKinzmUXxLgkIZ/MJKRfG/SHo8YwX9z
	 QBqqDkU6ubnST2HGxKG/VbwgBGPMH+3MVjo00+E03sGXK/UXIJjHTVb2hEfk8ct/oHZac
	 V1Kczf8kEV3T+SvuSGBJwuNpTA5i/K2IxG2T8E1SymeQAKad8sDRm2f/SzQjpqI3E6EW/
	 l8/ZNMI5nzIxdp5Z4H70jmkXnAOgaKnoNfqkWkrJPbNGxuI4XWyDnmsPZPDWTXEqB6fdJ
	 KkJfOcfcKqVTnHiBYq7YGjBROTNvOYIgtdnEbgDsq520mkMFCisnPd5BnU6LuBItGnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798017846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N/v9iy4BdNM6n0KpEXQyrQZEKn+/xrt0B/HSkw6dCIU=;
	b=jdPctyRR0uf+szg5TY9GgPqZncNz43zdTRXsittVaw+25RRztQ7atyBehYAf73pEKQWU
	 GSQ9pQXfiPIPXTUhl3Zy7GvPy6OHubOiKCOuFmydkUt3rPw7eSgKZXSzsh2szBMWlvQ93
	 OAT3eun2MDAOD77ILhbY9gTfzWsS+9dBfzDEulSez6mzW9jpNYMq1y4ATBxqzpTITVFgB
	 PvjTdVaHCyc7TJFRfy6+nQ4jJdmTbYNhxZMSL34rbhPkXpG29mpAEp3qcIEj3PuILUypd
	 9hlonBRwf2reTTcgQT1S6VFtYBJQvfWC6enrycztf0B/Tc6jJG7+zsPGprlYR27fVhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA7AF1F000DA;
	Wed, 23 Dec 2026 09:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017846;
	bh=N/v9iy4BdNM6n0KpEXQyrQZEKn+/xrt0B/HSkw6dCIU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P/9DQCtkq603gPKaPler9z3jWETPdlojW+CFquvG84r6Db27zZDJ3gpUeYR/g9psV
	 9kSXGLAGdnl0hWHSksqWNQMN7cyHglVagmI7Mvlrjmx21IyCb4UBCnEapqeD31+loV
	 WDt4ROxDJpQRBIK9FWApJhzM7CeGF0kHEEtMXduEjVCelUQp2pT+1/6Pczsfvj9Xzu
	 3Ys7fBrOKPa6liv47YxFakNLda0lhOHKszFUXtftDEa5ivLiV7xRDIPoz7SgqV8ee6
	 Jc0rDVNimTXuzq3D0/g5mjGDFsvYL+S975cSue9eG5Fja3vHHP2RD24qi4TMriJa+b
	 1FV+ueHtR4JMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6325756EF5;
	Wed, 23 Dec 2026 09:24:05 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 18:24:05 +0900
Subject: [PATCH 1/3] nfsd: split two helpers out of the layout recall code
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
Message-Id: <20261223-nfsd-layout-recall-lost-v1-1-8ba00d1a531e@samsung.com>
References: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
In-Reply-To: <20261223-nfsd-layout-recall-lost-v1-0-8ba00d1a531e@samsung.com>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798017844; l=5600;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=lIF5T7fgz4uXAPGkqZ8jlvHMsjLAdREgDtMBTW75QtI=;
 b=eSkShmZNKLnVsm410+6xuUfEH7yf0R9ObMUaEycv6A0bJfIb+Bi4BQEUHObWbN4/Fq/dWCOMA
 EAyUf2aw610DTt96BHLbJwxZyYTSP7c86vtaPaBFJCQDYI1Z75v/LD0
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

nfsd4_cb_layout_done() limits the time a client has to return a recalled
layout. nfsd4_layout_lm_breaker_timedout() hands a layout to the fence
worker. A recall that cannot be sent needs both, but it has no RPC
completion and may have no lease break.

Move the two parts into nfsd4_layout_recall_expired() and
nfsd4_layout_start_fence(). No functional change.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/nfsd/nfs4layouts.c | 94 ++++++++++++++++++++++++++++-----------------------
 1 file changed, 52 insertions(+), 42 deletions(-)

diff --git a/fs/nfsd/nfs4layouts.c b/fs/nfsd/nfs4layouts.c
index d6d437f08bd..b9f9d20c021 100644
--- a/fs/nfsd/nfs4layouts.c
+++ b/fs/nfsd/nfs4layouts.c
@@ -960,13 +960,28 @@ static bool nfsd4_layout_fenced(struct nfs4_layout_stateid *ls)
 	return fenced;
 }
 
+/*
+ * Client gets 2 lease periods to return the layout, counted from its first
+ * answer. task->tk_start is reset each time the RPC task is restarted, so it
+ * cannot anchor the limit.
+ */
+static bool nfsd4_layout_recall_expired(struct nfs4_layout_stateid *ls)
+{
+	struct nfsd_net *nn = net_generic(ls->ls_stid.sc_client->net,
+					  nfsd_net_id);
+	ktime_t now = ktime_get_boottime();
+
+	if (!ls->ls_recall_start)
+		ls->ls_recall_start = now;
+	return !ktime_before(now, ktime_add_ns(ls->ls_recall_start,
+				(u64)nn->nfsd4_lease * NSEC_PER_SEC * 2));
+}
+
 static int
 nfsd4_cb_layout_done(struct nfsd4_callback *cb, struct rpc_task *task)
 {
 	struct nfs4_layout_stateid *ls =
 		container_of(cb, struct nfs4_layout_stateid, ls_recall);
-	struct nfsd_net *nn;
-	ktime_t now, cutoff;
 	const struct nfsd4_layout_ops *ops;
 	struct nfsd_file *fl;
 
@@ -1009,20 +1024,7 @@ nfsd4_cb_layout_done(struct nfsd4_callback *cb, struct rpc_task *task)
 		}
 
 		/* Poll the client until it's done with the layout */
-		now = ktime_get_boottime();
-		nn = net_generic(ls->ls_stid.sc_client->net, nfsd_net_id);
-
-		/*
-		 * Client gets 2 lease periods to return it, counted from its
-		 * first answer. task->tk_start is reset each time the RPC task
-		 * is restarted, so it cannot anchor the limit.
-		 */
-		if (!ls->ls_recall_start)
-			ls->ls_recall_start = now;
-		cutoff = ktime_add_ns(ls->ls_recall_start,
-				      (u64)nn->nfsd4_lease * NSEC_PER_SEC * 2);
-
-		if (ktime_before(now, cutoff)) {
+		if (!nfsd4_layout_recall_expired(ls)) {
 			rpc_delay(task, HZ/100); /* 10 mili-seconds */
 			return 0;
 		}
@@ -1273,34 +1275,13 @@ static void nfsd4_layout_fence_worker(struct work_struct *work)
 	spin_unlock(&ls->ls_lock);
 }
 
-/**
- * nfsd4_layout_lm_breaker_timedout - The layout recall has timed out.
- * @fl: file to check
- *
- * Schedule a worker to fence the client from accessing the block device.
- * If the layout type has no fence operation, the worker runs the fence
- * script instead.
- *
- * This function runs under the protection of the spin_lock flc_lock.
- * At this time, the file_lease associated with the layout stateid is
- * on the flc_list. A reference count is incremented on the layout
- * stateid to prevent it from being freed while the fence worker is
- * executing. Once the fence worker finishes its operation, it releases
- * this reference.
- *
- * The fence worker continues to run until either the client has been
- * fenced or the layout becomes invalid. The layout can become invalid
- * as a result of a LAYOUTRETURN or when the CB_LAYOUT recall callback
- * has completed.
- *
- * Return true if the file_lease should be disposed of by the caller;
- * otherwise, return false.
+/*
+ * Have the fence worker cut the client off. Returns true if there is nothing
+ * to fence, the fence is done, or the fence worker was stopped because the
+ * layout is being revoked or torn down.
  */
-static bool
-nfsd4_layout_lm_breaker_timedout(struct file_lease *fl)
+static bool nfsd4_layout_start_fence(struct nfs4_layout_stateid *ls)
 {
-	struct nfs4_layout_stateid *ls = fl->c.flc_owner;
-
 	/*
 	 * Make sure layout has not been returned yet before
 	 * taking a reference count on the layout stateid. The
@@ -1330,6 +1311,35 @@ nfsd4_layout_lm_breaker_timedout(struct file_lease *fl)
 	return false;
 }
 
+/**
+ * nfsd4_layout_lm_breaker_timedout - The layout recall has timed out.
+ * @fl: file to check
+ *
+ * Schedule a worker to fence the client from accessing the block device.
+ * If the layout type has no fence operation, the worker runs the fence
+ * script instead.
+ *
+ * This function runs under the protection of the spin_lock flc_lock.
+ * At this time, the file_lease associated with the layout stateid is
+ * on the flc_list. A reference count is incremented on the layout
+ * stateid to prevent it from being freed while the fence worker is
+ * executing. Once the fence worker finishes its operation, it releases
+ * this reference.
+ *
+ * The fence worker continues to run until either the client has been
+ * fenced or the layout becomes invalid. The layout can become invalid
+ * as a result of a LAYOUTRETURN or when the CB_LAYOUT recall callback
+ * has completed.
+ *
+ * Return true if the file_lease should be disposed of by the caller;
+ * otherwise, return false.
+ */
+static bool
+nfsd4_layout_lm_breaker_timedout(struct file_lease *fl)
+{
+	return nfsd4_layout_start_fence(fl->c.flc_owner);
+}
+
 static const struct lease_manager_operations nfsd4_layouts_lm_ops = {
 	.lm_break		= nfsd4_layout_lm_break,
 	.lm_change		= nfsd4_layout_lm_change,

-- 
2.43.0


