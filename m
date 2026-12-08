Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734710;
	b=yg0sgjaClI8dCauqQnX2GYJ1qOkYry3ImzLAfcUkKcBdXxDhDNHQP8BcwxbpWAczLhAF
	 XDbSEdGMK9xyJLJ1Gzb/pnVPaLgBVR97V+qp4FFEHQO7iAtQsVPNShlQK8Tal/+vsGRkw
	 53I8LNQsCaJFZB71cTVxI8g6SiridvDNkSwGeVVBALexBwYAmgp712XIuBv0QTFktAMGM
	 JJncEkdpaD6jnRd10eG2O7tg0XYAO7oQX6PqkqXwZuRN4OpF7GX/Bp8Vql86Xlz2+QsHm
	 BtoxpBAW5EwyKccmfbygAq8Llu1JZUXjcihgUCXkKDRih+GpzPSm1OQ61pxuXhOuOIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eayF5oLllFuski8cstP4ShdnpkUFEKWqsSHJAofKfO8=;
	b=pyhiLsA+vrpSJP8IBxCdC9bQqWBeCyncyYCT7+gM0ZYnptSjx1pp72D4ARWNI6fWanti
	 EG3i0JqbFKghAkcpTMKxtw4ufocmbS1DOOYogQtHoEYRXHAfWs6riuxMC+xSmzs/dZ/xt
	 +64CAZA+BRHpG3IdOObNXe61FXHQdATdkj8u1n2g7ZsO3qruohkXQh91BczOoU9zFY+JD
	 j8OyJK5nA0UskMIoi/CSFtdGevLCGd080T8W9p8P7xVL4Mt0YtOUeseYMdAvcJJQP3xw2
	 sxkAadP7LqD/QEJkZG6AmRDGjgybHil2L27dDTjELIsJJa2eDGa3iWUO9EwvmQOevXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="X/EAFeFL";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D78606A330
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D78606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=X/EAFeFL
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8470d7d430fso2212409a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734709; x=1797339509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eayF5oLllFuski8cstP4ShdnpkUFEKWqsSHJAofKfO8=;
        b=X/EAFeFLA8lbgcINRod7IXHHzCjQ11QhNN/4w/v1IV/RDvuPWFLW+XTdGqR+4vrm+I
         iFg+RdGucQ5pkOmLuv91REqdT+XbE7AOdkdiTAiey39WqAJiquQ6qnOGWxuxkE6qnEep
         9N8CMG6Fdk7fwy+hV2Kfj61bkNeVnKWtH2piqNSJseIN5Tzs8O8L2V2ORLKzjAv0IYkk
         UzwZ8H944nV8tyl0fO8ZKEG54jYuvtQfBRHW6waJrHtLU6btudwIhVvYREL0v8aE+uk4
         FHgMFEiSPbljbJO066GbzKmv6UYMno+Qifi5rDlrUHQXq0mOoDlM0wPzjvhWFYXM1hYI
         FR3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734709; x=1797339509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eayF5oLllFuski8cstP4ShdnpkUFEKWqsSHJAofKfO8=;
        b=Ax9daa8XZI48XHpGeENymxVhTpO+ZgshsUlc1vE2O+TA7JvhssJF+sMDQWN+rWJZbs
         xoKCwXWl6T5dtvyIy0FVtn6kZsIEfpTxbjASowJ9PCCSor5kEap3d7uj1Lyy3jNTY+wO
         5uWSuWxG1VOeslO+Uj0hYt10ttigq5xQZ4EVx0xOVPSGugxXOJ0mXUht4sWhdk6VBPF8
         6Cxsbc9Fq1eovGhK6zG+vPEYNpq+LnMz8DrXVS2w1En9BdNToF8OJI6np1DYj3C4HERR
         iXCyTnKtX63dU31C8Sdp+ZiH8CA8MmyQXQkx5EEEeA+TurYqkTMK3X3wcAKfFH277poq
         4dfw==
X-Forwarded-Encrypted: i=1; AL+hErERftBB/BCyiG1HEO7dNLjQfCDSkHkg26RYRwaWSqDHFt+q3DLwxk/9OpHKfmDIsxM/+e1Hig1N8mM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Evvr7Pgf8ygl1uWNQNbPFjc2HRxQ6q2U48mpiu2HwsJvmWd2q
	ZWTWBX2KCPQgxhSgoPRYgL7ROk1OeK6ZxhgNBO23GjckCmZQOiaSO5z63K5eIG+S+CicYsvKxwP
	mo3n6
X-Gm-Gg: AZFdTZcrUS52zJln2FAQ5ids862Zv8JJ3PMNuGiEArqIPfwmnZFox/yM9MDxdwY2wXa
	+QVg19SpaQAejefSERZR2N0odOfzyCYv63cJpS3jrnprOgrlNlItOO4+aHLMnFuUPuH43Bf0B9Z
	9vB4U0eSUCaeR0q06wk+z2J60ndNYJuEv64GjpX8h43Kg0ayFGPBjWSv02P8CNvsW9W9Qr4A5Tu
	+OvQbIp4sbTlSo7Gbqb4QkClHaQbR98oqhPi8H63MLP6Lsfc1+8K/yR6h1Eom2w2OM5SenNrzOy
	CshBR7U1F4p4+RDhutiDSMEPYWp9h1u0t8bULU3QD8K78NZXk+1b4hKeJM8wUTrLlSTSD1z5PSC
	07Ma9msnBVrsT3fl5yBU21jHF8OYfH6Qb+IeMw+FMf6gjOUf/oWtsCRfQKlvoLfIf+D8farl+2y
	4G40SWKxyc4uQHyx7m7y9DIyRtysslItD9iEHUBtTjL96l6xwTvQ+/ZuwPwmjfgrhZ9CTAZPLha
	/5mLP0fDgLGIiPt3xkCMNqbhL68x0wOXb0gsqyOjNUxm9PHy9tyye651s+05nMvsmHGeQC2oh+9
	AKoNOFq/CyEzRAO/vKFeETXZT17jOlZjairyGaJeh2AyBBqrjOZcLTuWoUZIYCkjElvnp50MDg=
	=
X-Received: by 2002:a05:6820:560b:b0:71a:f382:62fe with SMTP id 006d021491bc7-71bf204cdf9mr6831833eaf.37.1796734708518;
        Tue, 08 Dec 2026 04:58:28 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:28 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 03/14] NFS: resend O_DIRECT write requests that error cleanup gets with -EAGAIN
Date: Tue,  8 Dec 2026 07:58:11 -0500
Message-ID: <4923c0b05bbe8053f8ebd6c5d8e4c58305539fbf.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

A layout driver's pg_init can fail a descriptor with -EAGAIN while it
still holds queued requests; flexfiles does this when the mirror count
changes.  nfs_pageio_error_cleanup() hands those requests to
error_cleanup, and for O_DIRECT writes nfs_write_sync_pgio_error() just
unlocks and releases them.  nfs_direct_write_schedule_iovec() treats
-EAGAIN as soft and defers only the request it was adding, so the queued
requests, already counted in requested_bytes, are never written and no
error is reported.

Pass the descriptor's nfs_direct_req to error_cleanup.  On -EAGAIN, put
the O_DIRECT write requests on the commit list and set
NFS_ODIRECT_RESCHED_WRITES so the write completion resends them.  Move
that code out of nfs_direct_write_reschedule_io() into
nfs_direct_write_requeue() and use it in both places.

This also changes the other -EAGAIN cleanups of O_DIRECT write requests:
the requests queued in nfs_direct_write_reschedule()'s descriptor, a
mirror copy cleaned up by nfs_pageio_cleanup_request(), and the pages
left over when nfs_pageio_resend() fails with -EAGAIN are all requeued
rather than released.

Fixes: 954998b60caa ("NFS: Fix error handling for O_DIRECT write scheduling")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c         | 48 +++++++++++++++++++++++++----------------
 fs/nfs/pagelist.c       |  7 +++---
 fs/nfs/read.c           |  3 ++-
 fs/nfs/write.c          |  5 +++--
 include/linux/nfs_xdr.h |  3 ++-
 5 files changed, 41 insertions(+), 25 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index a3c6e8f4ea06..c771bb1b0730 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -330,7 +330,8 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 	hdr->release(hdr);
 }
 
-static void nfs_read_sync_pgio_error(struct list_head *head, int error)
+static void nfs_read_sync_pgio_error(struct list_head *head, int error,
+				     struct nfs_direct_req *dreq)
 {
 	nfs_release_request_list(head);
 }
@@ -818,39 +819,50 @@ static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 	hdr->release(hdr);
 }
 
-static void nfs_write_sync_pgio_error(struct list_head *head, int error)
+static void nfs_direct_write_requeue(struct nfs_direct_req *dreq,
+				     struct list_head *head)
 {
+	struct nfs_commit_info cinfo;
 	struct nfs_page *req;
 
+	nfs_init_cinfo_from_dreq(&cinfo, dreq);
+	spin_lock(&dreq->lock);
+	if (dreq->error == 0)
+		dreq->flags = NFS_ODIRECT_RESCHED_WRITES;
+	spin_unlock(&dreq->lock);
 	while (!list_empty(head)) {
 		req = nfs_list_entry(head->next);
 		nfs_list_remove_request(req);
-		nfs_unlock_and_release_request(req);
+		nfs_unlock_request(req);
+		nfs_mark_request_commit(req, NULL, &cinfo, 0);
 	}
 }
 
-static void nfs_direct_write_reschedule_io(struct nfs_pgio_header *hdr)
+static void nfs_write_sync_pgio_error(struct list_head *head, int error,
+				      struct nfs_direct_req *dreq)
 {
-	struct nfs_direct_req *dreq = hdr->dreq;
 	struct nfs_page *req;
-	struct nfs_commit_info cinfo;
-
-	trace_nfs_direct_write_reschedule_io(dreq);
 
-	nfs_init_cinfo_from_dreq(&cinfo, dreq);
-	spin_lock(&dreq->lock);
-	if (dreq->error == 0)
-		dreq->flags = NFS_ODIRECT_RESCHED_WRITES;
-	set_bit(NFS_IOHDR_REDO, &hdr->flags);
-	spin_unlock(&dreq->lock);
-	while (!list_empty(&hdr->pages)) {
-		req = nfs_list_entry(hdr->pages.next);
+	/* -EAGAIN: requests already counted by the caller must be resent */
+	if (error == -EAGAIN) {
+		nfs_direct_write_requeue(dreq, head);
+		return;
+	}
+	while (!list_empty(head)) {
+		req = nfs_list_entry(head->next);
 		nfs_list_remove_request(req);
-		nfs_unlock_request(req);
-		nfs_mark_request_commit(req, NULL, &cinfo, 0);
+		nfs_unlock_and_release_request(req);
 	}
 }
 
+static void nfs_direct_write_reschedule_io(struct nfs_pgio_header *hdr)
+{
+	trace_nfs_direct_write_reschedule_io(hdr->dreq);
+
+	set_bit(NFS_IOHDR_REDO, &hdr->flags);
+	nfs_direct_write_requeue(hdr->dreq, &hdr->pages);
+}
+
 static const struct nfs_pgio_completion_ops nfs_direct_write_completion_ops = {
 	.error_cleanup = nfs_write_sync_pgio_error,
 	.init_hdr = nfs_direct_pgio_init,
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index c76c32a33be5..0bb18acaf872 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -1209,7 +1209,8 @@ nfs_pageio_cleanup_request(struct nfs_pageio_descriptor *desc,
 	LIST_HEAD(head);
 
 	nfs_list_move_request(req, &head);
-	desc->pg_completion_ops->error_cleanup(&head, desc->pg_error);
+	desc->pg_completion_ops->error_cleanup(&head, desc->pg_error,
+					       desc->pg_dreq);
 }
 
 /**
@@ -1340,7 +1341,7 @@ static void nfs_pageio_error_cleanup(struct nfs_pageio_descriptor *desc)
 	for (midx = 0; midx < desc->pg_mirror_count; midx++) {
 		mirror = nfs_pgio_get_mirror(desc, midx);
 		desc->pg_completion_ops->error_cleanup(&mirror->pg_list,
-				desc->pg_error);
+				desc->pg_error, desc->pg_dreq);
 	}
 }
 
@@ -1443,7 +1444,7 @@ int nfs_pageio_resend(struct nfs_pageio_descriptor *desc,
 	nfs_pageio_complete(desc);
 	if (!list_empty(&pages)) {
 		int err = desc->pg_error < 0 ? desc->pg_error : -EIO;
-		hdr->completion_ops->error_cleanup(&pages, err);
+		hdr->completion_ops->error_cleanup(&pages, err, hdr->dreq);
 		nfs_set_pgio_error(hdr, err, hdr->io_start);
 		return err;
 	}
diff --git a/fs/nfs/read.c b/fs/nfs/read.c
index 1fdca07761f6..ad9e948f4cb1 100644
--- a/fs/nfs/read.c
+++ b/fs/nfs/read.c
@@ -220,7 +220,8 @@ static void nfs_initiate_read(struct nfs_pgio_header *hdr,
 }
 
 static void
-nfs_async_read_error(struct list_head *head, int error)
+nfs_async_read_error(struct list_head *head, int error,
+		     struct nfs_direct_req *dreq)
 {
 	struct nfs_page	*req;
 
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 75b9d6f9e172..31223d9e947b 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1382,7 +1382,8 @@ static void nfs_redirty_request(struct nfs_page *req)
 	put_nfs_open_context_async(ctx);
 }
 
-static void nfs_async_write_error(struct list_head *head, int error)
+static void nfs_async_write_error(struct list_head *head, int error,
+				  struct nfs_direct_req *dreq)
 {
 	struct nfs_page	*req;
 
@@ -1398,7 +1399,7 @@ static void nfs_async_write_error(struct list_head *head, int error)
 
 static void nfs_async_write_reschedule_io(struct nfs_pgio_header *hdr)
 {
-	nfs_async_write_error(&hdr->pages, 0);
+	nfs_async_write_error(&hdr->pages, 0, NULL);
 }
 
 static const struct nfs_pgio_completion_ops nfs_async_write_completion_ops = {
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa62..fce0e773bd7b 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1742,7 +1742,8 @@ struct nfs_commit_data {
 };
 
 struct nfs_pgio_completion_ops {
-	void	(*error_cleanup)(struct list_head *head, int);
+	void	(*error_cleanup)(struct list_head *head, int error,
+				 struct nfs_direct_req *dreq);
 	void	(*init_hdr)(struct nfs_pgio_header *hdr);
 	void	(*completion)(struct nfs_pgio_header *hdr);
 	void	(*reschedule_io)(struct nfs_pgio_header *hdr);
-- 
2.53.0

