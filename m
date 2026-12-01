Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124120;
	b=jB3r/NyRp9fS/bQLVa2FzxEEDCFQapKH2KB2I+HDRRDoc4zhdOuX8b/z4g/IEVCoHnAX
	 9HZCz2VFldzU/Cd+v1yVgW5muKl/vi6qML6iBFd3iPGGw5YWm5f6A6Lab/EKdINP5bElB
	 GoPo1rNvslOVK8ymK5R9dIrEvHxMC1g83xloEBpMp2GcyC+FEEXbJoGOVOpZhKh7VKio6
	 oYPVhXIHmP6yoxzCC6lkKFTDpyUBNXLGYHNbjGs0xxpKbwuDeFCwL36aL6hL7spPLviUT
	 KW1AnKKKOspojqFElyp1vlQZ6YazRu1yydHh2B8KHP61D0ODahrMCAc748GK8u07JSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
	b=46gOEhVBoBovSjxm7JLs0ybGX3RbOknZixw+aAhOG7LsJ3DzUMxw0WhBgZ6X4vFO2L4g
	 0FQbZldqAXKh9yUH8KUSJlUsFUxUVtv5otiwro+W09LXAQIId+ttHAmUuxdLQOtkn9S5L
	 pRP5CaR8HXtf9bJO4T19fJ5rxTqTQOKZcaqXs7VjG3LQbwkIVpx1WsDMQyauyvxIF3a6q
	 pY9SrAcfVv0/AM9Vl/604KMpNJn63n7MMU9w+DXWrgtgJQQ3obk2ZsBD/67o7JiHFHZ4m
	 ukWQ/8Gzy6yTaA51iM6RNKBHjImv7oy3wE9agTTCNWjWQPPDT/nzxKD+fbLLVg6jiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=dwDo4CvW;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527A4606A325
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 11:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=dwDo4CvW
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so10112690f8f.2
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 03:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124118; x=1796728918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=dwDo4CvWBOTlQTqhpT8+9HfVm65mKm8hNfxTXHe+zVVJHfQFXTlGzMkQ4d7ACTNVy9
         WNaIGw7ZcGLAcsN5x8obF1sOu41kbhKm2q1iAZ6iO1vE7D+RObq2kTnR8wm61IkTeRLX
         w1ftASDN86j6+2vq4hyVIYgWJCgDDPb6C2oSGVTbkC2dfyY1UpMe3o/CvGusOH+fINHo
         LKFx5geSC8sSZYIe4VDAX06uCnBTEAFa1NHJGY3+QwtT1jxYHa7a35zefBInNwCo1KrX
         O9jz7tLh29c00kVxuE/veJ2cSAFZ6WRMLmwObJL6QvrQx3yjjTKnosNFtprc6GazKwQb
         ojGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124118; x=1796728918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IFRECzHJF+BwRQm07NM7ACWjldrDB2SLFc/TfgFP4eM=;
        b=BSVP1hP4Fk9GxwFvlzCUfuh93nF1wAK19gZa12PEC7BV15QEnsvt/0+UsqPqYOC4os
         poQsWmeSEX1cYc87yUBK3TMVIlSSzc8iq0qVAT3zYNlfejxx2BJvkog89f2f3aFFzS2P
         hkZ85HDElDzeY5APHDjzrI3TJHVpZWA1lAnU9TwRHtNbQqB8KjzGJGucrbREqxrST36D
         Ybt73IQO+lZFnegaHxRfccWakQSM2YMFV2wWUq0EplOKf+pBbxeyWlKGkBFhaHpTgRil
         xGQ/wHhpOUIPQCA9R8591Abv2Bx7/iB+VKm8oC8nqb4NeS6Bi/zsZGjuBo8lw+j8SpKh
         nTlA==
X-Gm-Message-State: APuU4Z+ahcKJ44gr6Z8/zUR/sd2fdVZ73G3K20N+PLjEt94DTguYBpPt
	DtmWNIuyhCa+Nx/px9zJj2DDBckWnfjqFGQnZvEEiCs4117yB1JKvkyRf03ArdIrNeT/rMMQskS
	V9Qeu
X-Gm-Gg: AZFdTZdMJaQ2+duX85LhlJYLUO+kRRBJ8B4uPT8HBd1Gyi2D8S9RGwvE3e8kzAbgAuN
	cAtD9vEALz5db1NYx9CFqAzlE0CX+nU3A8bNjkJhcZfxJEHgtFC6QHifo0aHGiGppQbDaxH8+A7
	EPHOVg3Wn95DgR+bv1tpDpdnBx0hcGMhIPcGkMODPPgn/+K5i/M0yUtY/Da+RcilzUHALHW31Uq
	+KqoJVAcmNKWCf1icuwzTg7UMq/InkCRHajR/o0Ee40YjYl7YL4bhp5Ce8R1GtdBu06ikltTcCa
	fAe+32mB6WieYVi8cIErXqcKK8wNL727DaFjovJvnLiAwpDVk5z+qmUWGkJnIgjF3j9TtAIP98l
	Ie/zdDxc+K635F7Qf1iTeN/pe9hdY/tC990xcPjl0qcKPB4jfeJPaWOcbF1DoeZ3afcNIQQM2oU
	IcKHEV91gGiRwOSUg1JX9FilM+u+cCUwn6UW8nylwWV0fPeHWmx6SAFCvERsSA3S3w8vUjTm4Kh
	q15UgWmfl3Q67lvy7M/UYIK5VhV5MUwVyFwF/Qb8ijjnTPjvCH3/AkpDogYC8f9gE5KAlT2/A8G
	Qq5/k1EUxBrQiz+8/TAkabYURjiRgM4PEA8XmfZzmMpeO43Cgg+BaOWLjA==
X-Received: by 2002:a05:6000:4809:b0:4c6:5d10:b9fd with SMTP id ffacd0b85a97d-4c65d10c9e2mr11201612f8f.30.1796124117694;
        Tue, 01 Dec 2026 03:21:57 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:57 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 1/6] nfs: complete direct writes inline when nothing is left to do
Date: Tue,  1 Dec 2026 12:37:14 +0200
Message-ID: <20261201103843.2855815-2-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

