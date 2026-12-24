Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080876;
	b=q+FPPT0bkPF1LpwQX6t60vcIgWPnwwZgxWPjJkomKGwQO4CcaDqi28/FgdDa828V3YxM
	 jpEqMJqGQAzpnPaKS/MLr7N0PNLwrQSn0CryEKPN10DGBcKQv5z/ygespL/n8eUIOKnS0
	 +bMmhXE/jM+dIj5s46RyPca4E880Iu7z6JOGJ5YkkwaKJ0EY533ToE1zWx62gLsUdQdVe
	 K4c1jRIYmth+Dh9DRaTPof7tZX5deuMNqRZXjI0Yz0+X4DtX7rvQrQ+FCYb0eEGLCe4mI
	 MVe9oOHlPLIu7Gbyx+z9YpgBhOcMvR9LDxEByruOWKuLR3iLpn7pWOLLb6e1vdiuULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=si7teJf3/tQgZlzm8Wd/AeRTUTMO5CVfJXvDGDKAA1o=;
	b=z+pymj0dTiT2yhB/9pnnOerape12Wd1uJQcXVZ0J1K4hY1h9GCwFQC1Fm+wn1o+zwKR5
	 qbk03kyoQMM6Xsbr1KjwUgbMNOI/das0/QQJ6UOrp/wVvozEJxQRTu93W8d09C/hg7Lgp
	 24MMtVX6+f5rrINB72+9Y/pOArE56BYgX7HHhr8q7wVjdRlyNuEC4YIs1hwz8g04h+3Se
	 7N9GBwYsFdeUfyq6AgiknOzLEv+Tx//xntGjhCmQLBc5VSJaZFw8ymy4RyK3arYnyYtnd
	 h91EK5QlNB+6HaPCSnxRki7B2QRU8Ebdc/RZOa3YRDUpbM1Xjm6xyQo7JBC6DU99VBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIETZ70S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073D6606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 02:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIETZ70S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623621F000DD;
	Thu, 24 Dec 2026 02:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080875;
	bh=si7teJf3/tQgZlzm8Wd/AeRTUTMO5CVfJXvDGDKAA1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XIETZ70Sbokztj5duACtepkCYfEgB7z0XV051pE658ToAX9XuVDCNnb5faErbYoU2
	 TgNNGjk1PFaDr69jTBiT+WDnHw1AoXoJuAACG9cLTlR+a4uitb5AlvUgGHZSiP+Are
	 DK3gqjruI07JWLNeo+jYXpIsjGHNi3nqRiVrV/dC/dHpt66pahINuIWNdIAPDSulQ5
	 G6Hjk1yDoeMzZp2IEXi1UwlpFPTILT3ULQv2g0aPLQ3Ty2BSjhtD/Fhhk7uAdXEqAq
	 6dbIo/vOhKTrY1EX5W4WgXPMldLh6EchEpTkKwNbAjZ7AsP2sza9dOcoAjTJbUfJQ1
	 GPJ29MYEG9Ovg==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 3/3] NFS: Report O_DIRECT requests that a pageio descriptor drops
Date: Wed, 23 Dec 2026 21:54:29 -0500
Message-ID: <e1597b8e96561dd54c06b6ae4abfeeb1f1f3db4e.1798080623.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1798080623.git.snitzer@kernel.org>
References: <cover.1796732784.git.bcodding@hammerspace.com> <cover.1798080623.git.snitzer@kernel.org>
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

nfs_direct_read_schedule_iovec() and nfs_direct_write_schedule_iovec()
count a request as started once nfs_pageio_add_request() accepts it.
If the descriptor later fails before that request is sent, the request
is passed to the error_cleanup op, which for O_DIRECT only releases it.
The error is not recorded in the nfs_direct_req, and nothing stops
dreq->count at the dropped request.

This happens with flexfiles when the DS cannot be reached.
ff_layout_read_pagelist() returns PNFS_TRY_AGAIN, and pnfs_do_read()
puts the requests back on the descriptor to be sent again.  The
LAYOUTGET needed to send them fails with NFS4ERR_IO.
nfs_pageio_complete() hands the requests to error_cleanup, no READ is
sent, and the O_DIRECT read returns 0, which the application takes as
EOF.  If later requests did complete, the read instead returns its full
length with part of the user buffer never filled.  Other descriptor
errors that leave queued requests behind end the same way: header or
page array allocation failure, too many retransmissions, and a failed
nfs_pageio_resend().  For writes, they report data as written that was
never sent.

Pass the descriptor to error_cleanup, so the O_DIRECT ops can reach
the nfs_direct_req through desc->pg_dreq.  For the requests they drop,
end the dreq at the lowest offset among them, as
nfs_direct_write_reschedule() and nfs_direct_commit_complete() already
do, and record the error.

A write descriptor can also fail with -EAGAIN while requests are queued
on it.  For example, flexfiles returns -EAGAIN when it cannot choose a
mirror count without a layout.  nfs_direct_write_schedule_iovec() treats
-EAGAIN as a request to send again later, but the requests already
queued were released and never written.  Reschedule them with
nfs_direct_write_reschedule_reqs() instead.

Those requests were never sent, so the resend is their first WRITE.
nfs_direct_write_reschedule_reqs() also sets NFS_ODIRECT_RESCHED_WRITES
on the dreq.  After that, a WRITE of the same dreq that completes
UNSTABLE is not committed.  Its requests are sent again as FILE_SYNC.
This is safe because WRITE is idempotent.  The resend carries the same
bytes to the same offset, from O_DIRECT user pages that cannot change
before the write returns.  nfs_direct_write_schedule_iovec() and
nfs_direct_write_reschedule_io() already resend WRITEs this way.

Fixes: c18b96a1b862 ("nfs: clean up rest of reqs when failing to add one")
Fixes: 954998b60caa ("NFS: Fix error handling for O_DIRECT write scheduling")
Cc: stable@vger.kernel.org
Co-developed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/direct.c         | 41 +++++++++++++++++++++++++++++++++++++++--
 fs/nfs/pagelist.c       |  6 +++---
 fs/nfs/read.c           |  3 ++-
 fs/nfs/write.c          |  5 +++--
 include/linux/nfs_xdr.h |  5 +++--
 5 files changed, 50 insertions(+), 10 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index c94cd02379db6..835e4e7125b9d 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -71,6 +71,8 @@ static const struct nfs_pgio_completion_ops nfs_direct_write_completion_ops;
 static const struct nfs_commit_completion_ops nfs_direct_commit_completion_ops;
 static void nfs_direct_write_complete(struct nfs_direct_req *dreq);
 static void nfs_direct_write_schedule_work(struct work_struct *work);
+static void nfs_direct_write_reschedule_reqs(struct nfs_direct_req *dreq,
+					     struct list_head *head);
 
 static inline void get_dreq(struct nfs_direct_req *dreq)
 {
@@ -332,8 +334,31 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 	hdr->release(hdr);
 }
 
-static void nfs_read_sync_pgio_error(struct list_head *head, int error)
+/*
+ * The requests on @head were counted as started when they were added to
+ * the descriptor, but will now never be sent.  End the dreq at the
+ * lowest offset among them and report @error.
+ */
+static void nfs_direct_pgio_error(struct nfs_direct_req *dreq,
+				  struct list_head *head, int error)
 {
+	struct nfs_page *req;
+
+	if (list_empty(head))
+		return;
+
+	spin_lock(&dreq->lock);
+	list_for_each_entry(req, head, wb_list)
+		nfs_direct_truncate_request(dreq, req);
+	if (!dreq->error)
+		dreq->error = error;
+	spin_unlock(&dreq->lock);
+}
+
+static void nfs_read_sync_pgio_error(struct nfs_pageio_descriptor *desc,
+				     struct list_head *head, int error)
+{
+	nfs_direct_pgio_error(desc->pg_dreq, head, error);
 	nfs_release_request_list(head);
 }
 
@@ -822,10 +847,22 @@ static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 	hdr->release(hdr);
 }
 
-static void nfs_write_sync_pgio_error(struct list_head *head, int error)
+static void nfs_write_sync_pgio_error(struct nfs_pageio_descriptor *desc,
+				      struct list_head *head, int error)
 {
+	struct nfs_direct_req *dreq = desc->pg_dreq;
 	struct nfs_page *req;
 
+	/*
+	 * -EAGAIN asks for the requests to be sent again.  Reschedule them
+	 * instead of dropping WRITEs that were already counted as started.
+	 */
+	if (error == -EAGAIN) {
+		nfs_direct_write_reschedule_reqs(dreq, head);
+		return;
+	}
+
+	nfs_direct_pgio_error(dreq, head, error);
 	while (!list_empty(head)) {
 		req = nfs_list_entry(head->next);
 		nfs_list_remove_request(req);
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index c76c32a33be5e..980cb77a85ac7 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1209,7 +1209,7 @@ nfs_pageio_cleanup_request(struct nfs_pageio_descriptor *desc,
 	LIST_HEAD(head);
 
 	nfs_list_move_request(req, &head);
-	desc->pg_completion_ops->error_cleanup(&head, desc->pg_error);
+	desc->pg_completion_ops->error_cleanup(desc, &head, desc->pg_error);
 }
 
 /**
@@ -1339,7 +1339,7 @@ static void nfs_pageio_error_cleanup(struct nfs_pageio_descriptor *desc)
 
 	for (midx = 0; midx < desc->pg_mirror_count; midx++) {
 		mirror = nfs_pgio_get_mirror(desc, midx);
-		desc->pg_completion_ops->error_cleanup(&mirror->pg_list,
+		desc->pg_completion_ops->error_cleanup(desc, &mirror->pg_list,
 				desc->pg_error);
 	}
 }
@@ -1443,7 +1443,7 @@ int nfs_pageio_resend(struct nfs_pageio_descriptor *desc,
 	nfs_pageio_complete(desc);
 	if (!list_empty(&pages)) {
 		int err = desc->pg_error < 0 ? desc->pg_error : -EIO;
-		hdr->completion_ops->error_cleanup(&pages, err);
+		hdr->completion_ops->error_cleanup(desc, &pages, err);
 		nfs_set_pgio_error(hdr, err, hdr->io_start);
 		return err;
 	}
diff --git a/fs/nfs/read.c b/fs/nfs/read.c
index 1fdca07761f62..8de5486f42016 100644
--- a/fs/nfs/read.c
+++ b/fs/nfs/read.c
@@ -220,7 +220,8 @@ static void nfs_initiate_read(struct nfs_pgio_header *hdr,
 }
 
 static void
-nfs_async_read_error(struct list_head *head, int error)
+nfs_async_read_error(struct nfs_pageio_descriptor *desc,
+		     struct list_head *head, int error)
 {
 	struct nfs_page	*req;
 
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 75b9d6f9e1720..8c7ef66d8db35 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1382,7 +1382,8 @@ static void nfs_redirty_request(struct nfs_page *req)
 	put_nfs_open_context_async(ctx);
 }
 
-static void nfs_async_write_error(struct list_head *head, int error)
+static void nfs_async_write_error(struct nfs_pageio_descriptor *desc,
+				  struct list_head *head, int error)
 {
 	struct nfs_page	*req;
 
@@ -1398,7 +1399,7 @@ static void nfs_async_write_error(struct list_head *head, int error)
 
 static void nfs_async_write_reschedule_io(struct nfs_pgio_header *hdr)
 {
-	nfs_async_write_error(&hdr->pages, 0);
+	nfs_async_write_error(NULL, &hdr->pages, 0);
 }
 
 static const struct nfs_pgio_completion_ops nfs_async_write_completion_ops = {
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa626..56d4ea5ece408 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1741,8 +1741,10 @@ struct nfs_commit_data {
 	unsigned long		flags;
 };
 
+struct nfs_pageio_descriptor;
 struct nfs_pgio_completion_ops {
-	void	(*error_cleanup)(struct list_head *head, int);
+	void	(*error_cleanup)(struct nfs_pageio_descriptor *desc,
+				 struct list_head *head, int error);
 	void	(*init_hdr)(struct nfs_pgio_header *hdr);
 	void	(*completion)(struct nfs_pgio_header *hdr);
 	void	(*reschedule_io)(struct nfs_pgio_header *hdr);
@@ -1779,7 +1781,6 @@ struct rpc_timeout;
 struct nfs_subversion;
 struct nfs_mount_info;
 struct nfs_client_initdata;
-struct nfs_pageio_descriptor;
 struct fs_context;
 
 /*
-- 
2.52.0

