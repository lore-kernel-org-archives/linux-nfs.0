Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055087;
	b=zJVZDIhjWPKzv0WHy9h0sUo/+O3sPQvT7TMzI4Y7T4A6kXL6WjU/T2ndFNxZvc0xPpAH
	 qrlJrjABAmcZVoewpJ7cK5MvEnpoLxejnMEwOv9dpAqS0Y+x95j5X0yFoXAfe+UAyy65l
	 Rczr3pnHrpGi9rJ8c1bOX7OTpLrlR5p3kenZKJ7Ml763Z4xCVKvIqLk9AlLrbSNtI8z77
	 /MWuieyXkKRydzrf6LSl5LQDO0DFd0fSh9omKUG/Q19q45XrnqVvRYQUKoUkEpA617vLE
	 +EVJMJy4nqEmt9fJesKCCdTkRxfOQqChZfC20u2rAOXJb7DJiO6qz/7vClMGtOrwwhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
	b=OoZDmYrPFH9ZKxOPLj1RmkTCTnTjP4bQGf2aVAAehqZWBnzeRAlnY1QUbAH9rLlNfB4f
	 FoFP5eU4zK4jedwPLVyq5S7VF58leZpT8HJOGPYQgtMLF2gxtpFgt8GFB+KaMjzY5/dFd
	 +I58AkRkppDs12tUw4O1/xnh+1d23fHu8W3m3s84B4TmnKFRjrvhE4Um9XlTNrjHNuoeE
	 +TpqARSjkBM30fXgFj7qLIDnsGc+NXK6jS5caw04Cv+Qh/19IeKZyWJanU0WSD37vA7LQ
	 2wOomUyjFphZM6XyWyaLnk1g0ibfzE+LIHscblGjR7XUGln9eCuEtVi8TIWTYQvfE4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=fsNtlqxf;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB025606A339
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB025606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=fsNtlqxf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1764084566b.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055085; x=1796659885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=fsNtlqxfoKjIvvotzPLGBoyhi8bDVeW1Rm7YzjASKmjB2o6zVtlJOhDGqvdFCyIq5y
         V7rDh7/HPbPOvnemxSohW+RdEAM7cvMiGHZZSQ6STtbq71yeT2CnSh/99Ge8nTYqyNTe
         28xvxLtHTpZWpS3wDQeBcF69de39NGdgBo0r1/qyrQPyr4831QjEspJDRlBPrlvbOMuz
         gHqV9wfieiQwE4Ys6UDnNWDWNztGpIvET+O7IzG4vqRvfKO42y6LyZM+ZJFQkoItm/3F
         ihS+Zj06najNT8NJFbGKQ2+56Y7QkDG9EMtOVVKU25awEyYwWLOniHDhkDgOtJEo0zr5
         LxyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055085; x=1796659885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=2Ct3xFyoJ74JXwXTfWzZC1MXwT5kIKJwNdyz/t9JB1I8RLDlqkDj+fnhzA8qiMBB/r
         0SS36XUEdrmgP7nSRawLsJ5XY4A37Qr8wIWyXlB9jbeDdZPgRPZ6b1Hli01Sf01BViJ9
         e7R4kRh0TFewZr45MsKBzfxbQ6cOPNNpbbrF6DuwerT5nwdMHrmV1v3ufgC5LHXDKUjC
         pGPEJFze6uXks7vG6xAO6wQuGheF66CxsWLwZpMTwAgX352F9IGHyZzvRsqBZVrOmWcS
         wPhRFc4KscUcmRVglioAF9rbVdpHMoamaYhO8Y5Lj2n5MKe/vqsSMCgnIQ9JwKg5PK5N
         qVMA==
X-Gm-Message-State: APuU4Z8V5a03a8FDTi1W+j5bFxHx3sR8mtX4YddZbYvG2MTlPysQeTQC
	3lszvNk2kp5PrCPQ5u6yLSH9Z7FXiVWGPR+TS8IVGr0ocCIMkbiLhJ0KmPNrzvD2+V3fSZ5y9YA
	VhMkp
X-Gm-Gg: AZFdTZcDWkMIbeJ79w9+vuOdyDiTLwWG+tHaUn51D5fgJoxhxfvvNIASkWf8Y1h1dZt
	+8dF73wY+2QWSGpotJohmBKfGDtZzFTdwToeLojr4L/ibXIqulZx2V+A+jVetTa8il26bwVmiYw
	E08XY73W+m5CQgAzM+TavDqLxYYPIj100WIoGfsNYNOCAbV934CMDNYthCdyDSwj69aCbk8HGaY
	jLNob7cnX27+VOxnC/L15oNDQbk7GcFCUB8/v7fd9of+MgVMI0oK3I44qHAoGbCx06ggFGEeBPC
	zgyI+Wva3ljnwAqdVllJMPXGThxOCMnAGcigunKuO2eetZh4jrNDIuLue0vUmUGSqan1endv6XK
	wrvrJoikbCVjDK51TPKjHgA4/2OMqlKZkm/XAWTuchlFcDNylY5Dk26nvQIczyOsUsY6IlYKdbv
	enu+j8kl1oGWXFrStWORyu4xHr+f0vuKov42KWNl/kgLR3kVqEAwK5Zz7vCD53FrIfFtej62156
	YUAJrVqNUEhJIt/SrY6fZBHzabr2BwCJoFb2PPuRLWWiQNI5phqF12AGD26P9A6XCpOkOA2l2mk
	iqdQgLv5Osvb3eSZ+65IrwPhLddv87qmWr3VO+FPmzQq91DISlbFLAelALsdKZemtkNy8EqllZ4
	bWQU=
X-Received: by 2002:a17:907:9408:b0:c49:8f1e:af0a with SMTP id a640c23a62f3a-c513a52bef3mr2803280566b.7.1796055084973;
        Mon, 30 Nov 2026 08:11:24 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:24 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 1/5] nfs: complete direct writes inline when nothing is left to do
Date: Mon, 30 Nov 2026 18:09:42 +0200
Message-ID: <20261130161103.1972677-2-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161103.1972677-1-avi@lists.scylladb.com>
References: <20261130161103.1972677-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

nfs_direct_write_complete() unconditionally hands the tail of every
direct write to nfsiod, costing a workqueue wakeup per request.  The
detour is only needed when there is real work left: a COMMIT to send or
writes to resend.  Both of those need a sleepable context, but the
terminal case does not - it only zaps the mapping and runs the
completion, neither of which can block.

Split the tail out of the workqueue callback as nfs_direct_write_finish()
and take the short cut when dreq->flags is zero and the commit lists are
empty.  Since the RPC completion already runs in process context this
finishes the request on the spot.  The commit list check keeps us honest:
dreq->flags can be left at zero on an error path that still marked
requests for commit, and skipping nfs_direct_write_clear_reqs() there
would leak them.

For aio this removes workqueue involvement from direct writes entirely,
as aio_complete_rw() is happy to post the event from any context.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c | 47 +++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/pnfs.h   | 14 ++++++++++++++
 2 files changed, 59 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index a3c6e8f4ea06a..9531bb1a00b8b 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -735,13 +735,17 @@ static void nfs_direct_write_clear_reqs(struct nfs_direct_req *dreq)
 		nfs_release_request(req);
 		nfs_unlock_and_release_request(req);
 	}
 }
 
-static void nfs_direct_write_schedule_work(struct work_struct *work)
+/*
+ * Tail of a direct write.  Must run in a context that may sleep, since it can
+ * take the commit mutex and issue further RPC calls.  It does not wait for
+ * those calls to complete.
+ */
+static void nfs_direct_write_finish(struct nfs_direct_req *dreq)
 {
-	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
 	switch (flags) {
 		case NFS_ODIRECT_DO_COMMIT:
@@ -755,13 +759,52 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 			nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
 			nfs_direct_complete(dreq);
 	}
 }
 
+static void nfs_direct_write_schedule_work(struct work_struct *work)
+{
+	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
+
+	nfs_direct_write_finish(dreq);
+}
+
+/*
+ * Is anything still sitting on this request's commit lists?  Only called once
+ * the final reference has been dropped, so the counters cannot change under us
+ * and no locking is needed.
+ */
+static bool nfs_direct_has_commit_reqs(struct nfs_direct_req *dreq)
+{
+	struct nfs_commit_info cinfo;
+
+	if (atomic_long_read(&dreq->mds_cinfo.ncommit) != 0)
+		return true;
+	nfs_init_cinfo_from_dreq(&cinfo, dreq);
+	return pnfs_ds_has_commit_reqs(&cinfo);
+}
+
 static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 {
 	trace_nfs_direct_write_complete(dreq);
+
+	/*
+	 * dreq->flags is stable here: this is the final reference, so no other
+	 * I/O against this request is outstanding.
+	 *
+	 * A zero value means there is no COMMIT to send and no write to
+	 * resend.  If the commit lists are empty as well then nothing is left
+	 * that can block, so finish in the RPC completion context rather than
+	 * paying for a round trip through nfsiod.  This is the common case for
+	 * a direct write.
+	 */
+	if (dreq->flags == 0 && !nfs_direct_has_commit_reqs(dreq)) {
+		nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
+		nfs_direct_complete(dreq);
+		return;
+	}
+
 	queue_work(nfsiod_workqueue, &dreq->work); /* Calls nfs_direct_write_schedule_work */
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 {
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index 2774d4adf4c31..ce98fe5264acd 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -653,10 +653,18 @@ pnfs_recover_commit_reqs(struct list_head *head, struct nfs_commit_info *cinfo)
 
 	if (fl_cinfo && fl_cinfo->nwritten != 0)
 		fl_cinfo->ops->recover_commit_reqs(head, cinfo);
 }
 
+static inline bool
+pnfs_ds_has_commit_reqs(struct nfs_commit_info *cinfo)
+{
+	struct pnfs_ds_commit_info *fl_cinfo = cinfo->ds;
+
+	return fl_cinfo && fl_cinfo->nwritten != 0;
+}
+
 /* Should the pNFS client commit and return the layout upon a setattr */
 static inline bool
 pnfs_ld_layoutret_on_setattr(struct inode *inode)
 {
 	if (!pnfs_enabled_sb(NFS_SERVER(inode)))
@@ -953,10 +961,16 @@ pnfs_scan_commit_lists(struct inode *inode, struct nfs_commit_info *cinfo,
 static inline void
 pnfs_recover_commit_reqs(struct list_head *head, struct nfs_commit_info *cinfo)
 {
 }
 
+static inline bool
+pnfs_ds_has_commit_reqs(struct nfs_commit_info *cinfo)
+{
+	return false;
+}
+
 static inline int pnfs_layoutcommit_inode(struct inode *inode, bool sync)
 {
 	return 0;
 }
 
-- 
2.56.1

