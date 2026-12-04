Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406138;
	b=aVmenMZ8t5tghM0pznBb3VNZNd3pG6Bw0q8y3BzEmiBx0Drxned3b3wWXwWLXzYOUG+m
	 DrsC9NDcFsXckyPQr23CsLMwS99wlleqa/wLMoZ0dn68t/XlBXQCKP5hJTBk0HgbIZ6S/
	 GYaykyuBU6vD0jYCI7rNMrMv+29E3n9Q+RhGaIDBwhOs7s7Wq6cGR/oZBBbxsE5hcZohE
	 lvTLKpOPxLzGsIorC0YkgHXnC/Mx+FD1Md4X9EEXJT3wNQSnXAR9fENyHUQ1ea1tWa2hK
	 pXAG1AYb5bvsIcrHzRmCowputonzOzxidHunHrUA80imB60f6YSvKA+KKzCLwBhxApw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n6IS2WHuJiteZFGkWZ4xxhR8tp0FHFj3CjqPVHtIf4I=;
	b=RthLnw6wJhZSVDH6DC8PmcsqZnpPHIOtXiucJVgEjMcBXLhl+kuymboPGvbcMmegAv/C
	 Fq2Re9mekKk1dBbdt6O5nW8xT9ItNgvQUsE5yK9Lk0osVCRp0hhIRc+vMJdl/+LIHlbe3
	 UDaJjGybNwqk+IkgSP3/zz+GV4+FPQQ8sI6kEoevpCPtlLDlr9vNpFfLVqx21aZGTSiod
	 sfSD0J6k9jKSz/CVG7dXXlY8Jc5CCx7mz7Dsxp/z53CrfnuXL4k+ePkQfmAG2NY8L61oI
	 whl48XmdjNLVkVvF5m7AXtg8u9yfa8lmYK54J34GKsmk0SbOIhOpG4XFuEpG9Cjzfjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="gLaSc/aK";
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ABC606A33F
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72ABC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=gLaSc/aK
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad1db7e31so1391855eaf.1
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406137; x=1797010937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6IS2WHuJiteZFGkWZ4xxhR8tp0FHFj3CjqPVHtIf4I=;
        b=gLaSc/aKPvBvzM6mUpY8o1qsS7JNfqShgNBGTp8IhDvN66xHl+foVrXx0NYcIUMTx1
         9FElTu8GUAzYOg7/uajjRrohB/ZU+z2ceUBxYBxgDvo6hpz5xS47aUbtOakdVL8LKGKl
         cY5bh6WoMKa/zKzYudPKgb53y1vslKe5bYsE7sTX8k8stp7zVF4axR5PMeo3SdcPhHXn
         vjm1MIX4mTbkVkm5KokbOMrONL9eOS2Jua1tmML3jbpaGP9TCgtJCZLO9lKaEYB6ssvJ
         oct9xZzJPQ0Zv8C0LGqSoJyplHhDXZyAc1k1YK999yzDbZ7ula+A/1IdwguemPU6+Sqx
         ui4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406137; x=1797010937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6IS2WHuJiteZFGkWZ4xxhR8tp0FHFj3CjqPVHtIf4I=;
        b=EK6ToBWKGjiosh+GH/CsGqDNvSBhCa37L9Vt17fuDJn2nZYduv2STts5do90JhweBd
         dna5wRyTPksdZe+SuDVs9xlGTBiETkgEzLIg4g/W30syOW4boD/i+Ac1iRLZsdS++Zin
         ouQTXMyTqQT7agGKEhaOSa1S3YcmCwDqqVl2uWLOISiw17baXbbc8YerH9yH7EY5xTta
         4GD8Pa0bAhb8rx2LSSv7cMTI9pHqj2IkF18UeX2iULNzEQKshlC6klTBNfS5FkNJlxfZ
         bMQLn2L2XdkveqGxzRWdF9uyFI3ZZyJAM0MJnwWX+sfQAYTo0x5VbEsnNqG3nBALy7bI
         WYqA==
X-Forwarded-Encrypted: i=1; AL+hErGT9W3a1cy9E46igM5MJSS/iBkSrcABW26sGA8qcpMys/sscGBgbRHYH7/r6fT2RAWKM1qxmaJv/T8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FP4K1imZi3Go0wqlA2j2spVhhBpHzlgrvAbtPDk9EyKz75gy2
	zUAfF0OZbaBDAAqeBsxLMe95NXxdZGKuPptGT6DNCXrnqlLnmyIaPs+z2tuzk4a0VLQ=
X-Gm-Gg: AZFdTZd48fUW8I7wuVRZt+ZrWs+lnpMFBQFjU6b+pXt7PxmrRdfWj2wHVKzjuCYTBuC
	69Bc6Am1XAjz1LefqdRaYBDiuZ2zRrIin03hwq7Bw+Jye/+53XkQ9Ewvh52vfJ22BBScHkDAbM9
	daaGIEh0F7e4J2Bwz+Ki7wgGPyxJfxtRePKvIi/Ux0WChaDpO/YaqPC6RjZbVCEDk7HClbyeNKp
	N4QCqNBFbi3JaKAXKfS4n8FOwFuj+ANH0Q8EfzSwvGbVzXOhTEflIxfdDWYDtxRtMKNgK1SWDyx
	gEaqx0aGMWtwjYQiRDeR/yPm8D5Kfgj77kNhHmCub3OgrUpKoQcowAi9b5OYObVxW7sn44qcwu9
	ifsQLGJ1IO6X1YmSbG43rdjKPQdyq1yRzx6sume5dyEt/RG7TpWzcTKwEN4Qms++kb8g06mtZyj
	jopx1JhK4pmafvDweEvWTE8J6dogVmvkFizyxXilZcU+b3/FQWqpL0oaharJDsk5DH4GFWpc6iI
	/ENd3ySEwIRld3osD92fRD05dVYvtd+PSN9YfqPiGAntgZq+QwXRPAOwwHg51UCM/weXf4ixpKM
	ZS0b5aoLmgyWoG8NBrHO4ymlxNsiF25Opitt3jHf+rrkjEIdRTjwjCBsO0IeMOP5C04zLnlE
X-Received: by 2002:a05:6820:f003:b0:71a:ea6a:4f51 with SMTP id 006d021491bc7-71bf20259c6mr1753507eaf.14.1796406137217;
        Fri, 04 Dec 2026 09:42:17 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:16 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 10/12] pNFS: don't keep a layout in use from a commit bucket
Date: Fri,  4 Dec 2026 12:42:01 -0500
Message-ID: <c4168e463e46e3aecd5414d0321c72a16aef3143.1796405840.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796405840.git.bcodding@hammerspace.com>
References: <cover.1796405840.git.bcodding@hammerspace.com>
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

A commit bucket keeps a reference on its layout segment from the first
unstable write until a COMMIT is sent.  For an O_DIRECT write that is
after every chunk has been scheduled, so a writer blocked in a page fault
on its buffer keeps a recalled layout in use, and the fault may be waiting
for a new layout.

Make the bucket hold the segment instead, and take the reference for the
COMMIT when the COMMIT is built.  If the segment has been invalidated by
then, the requests are written again: a COMMIT can't be sent to the data
server once the layout is returned.

The flexfiles driver never puts a COMMIT on the wire for an invalid
segment.  ff_layout_initiate_commit() builds one for a segment that is
marked for return, but ff_layout_commit_prepare_common() ends the task
and the data is written again.  It is now written again without the
COMMIT being built.  A LOCALIO commit doesn't go through rpc_call_prepare
and used to be done; it writes again now, and so does the files layout
driver, which used to send the COMMIT.

The bucket's hold can be the last reference on the layout header, and the
commit lists of a buffered write are part of the header.
pnfs_generic_commit_pagelist() keeps the header while it goes through
them.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/pnfs.c     |  2 +-
 fs/nfs/pnfs.h     |  1 +
 fs/nfs/pnfs_nfs.c | 74 +++++++++++++++++++++++++++++++++--------------
 3 files changed, 55 insertions(+), 22 deletions(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index ff0053ce722b..694e08e4a447 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -679,7 +679,7 @@ EXPORT_SYMBOL_GPL(pnfs_lseg_ref_to_hold);
  * reference is dropped, so a recall either finds this reference or keeps
  * it from being used.
  */
-static struct pnfs_layout_segment *
+struct pnfs_layout_segment *
 pnfs_lseg_get_io(struct pnfs_layout_segment *lseg)
 {
 	if (!lseg || !refcount_inc_not_zero(&lseg->pls_refcount))
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index e05f37bdb916..6b320c379467 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -291,6 +291,7 @@ struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg);
 void pnfs_lseg_release(struct pnfs_layout_segment *lseg);
 struct pnfs_layout_segment *
 pnfs_lseg_ref_to_hold(struct pnfs_layout_segment *lseg);
+struct pnfs_layout_segment *pnfs_lseg_get_io(struct pnfs_layout_segment *lseg);
 int pnfs_pgio_update_layout(struct nfs_pageio_descriptor *pgio,
 			    struct nfs_page *req, u64 count,
 			    enum pnfs_iomode iomode, bool strict_iomode);
diff --git a/fs/nfs/pnfs_nfs.c b/fs/nfs/pnfs_nfs.c
index 14d419b8bfc7..c2187d779bb3 100644
--- a/fs/nfs/pnfs_nfs.c
+++ b/fs/nfs/pnfs_nfs.c
@@ -76,7 +76,7 @@ pnfs_free_bucket_lseg(struct pnfs_commit_bucket *bucket)
 }
 
 /* The generic layer is about to remove the req from the commit list.
- * If this will make the bucket empty, it will need to put the lseg reference.
+ * If this will make the bucket empty, it will need to release the lseg.
  * Note this must be called holding nfsi->commit_mutex
  */
 void
@@ -94,7 +94,7 @@ pnfs_generic_clear_request_commit(struct nfs_page *req,
 out:
 	nfs_request_remove_commit_list(req, cinfo);
 	if (bucket)
-		pnfs_put_lseg(pnfs_free_bucket_lseg(bucket));
+		pnfs_lseg_release(pnfs_free_bucket_lseg(bucket));
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_clear_request_commit);
 
@@ -323,7 +323,7 @@ pnfs_bucket_recover_commit_reqs(struct list_head *dst,
 		ret += nwritten;
 		freeme = pnfs_free_bucket_lseg(b);
 		if (freeme) {
-			pnfs_put_lseg(freeme);
+			pnfs_lseg_release(freeme);
 			goto restart;
 		}
 	}
@@ -356,20 +356,31 @@ void pnfs_generic_recover_commit_reqs(struct list_head *dst,
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_recover_commit_reqs);
 
+static void pnfs_bucket_splice_committing(struct list_head *head,
+					  struct pnfs_commit_bucket *bucket,
+					  struct nfs_commit_info *cinfo)
+{
+	struct list_head *pos;
+
+	list_for_each(pos, &bucket->committing)
+		cinfo->ds->ncommitting--;
+	list_splice_init(&bucket->committing, head);
+}
+
+/*
+ * Returns a reference on the bucket's segment for the COMMIT, or NULL if
+ * the segment has been invalidated and the requests have to be written again.
+ */
 static struct pnfs_layout_segment *
 pnfs_bucket_get_committing(struct list_head *head,
 			   struct pnfs_commit_bucket *bucket,
 			   struct nfs_commit_info *cinfo)
 {
 	struct pnfs_layout_segment *lseg;
-	struct list_head *pos;
 
-	list_for_each(pos, &bucket->committing)
-		cinfo->ds->ncommitting--;
-	list_splice_init(&bucket->committing, head);
-	lseg = pnfs_free_bucket_lseg(bucket);
-	if (!lseg)
-		lseg = pnfs_get_lseg(bucket->lseg);
+	pnfs_bucket_splice_committing(head, bucket, cinfo);
+	lseg = pnfs_lseg_get_io(bucket->lseg);
+	pnfs_lseg_release(pnfs_free_bucket_lseg(bucket));
 	return lseg;
 }
 
@@ -391,17 +402,20 @@ static void pnfs_generic_retry_commit(struct pnfs_commit_bucket *buckets,
 				      unsigned int idx)
 {
 	struct pnfs_commit_bucket *bucket;
-	struct pnfs_layout_segment *freeme;
+	struct pnfs_layout_segment *lseg;
 	LIST_HEAD(pages);
 
 	for (bucket = buckets; idx < nbuckets; bucket++, idx++) {
 		if (list_empty(&bucket->committing))
 			continue;
 		mutex_lock(&NFS_I(cinfo->inode)->commit_mutex);
-		freeme = pnfs_bucket_get_committing(&pages, bucket, cinfo);
+		/* An invalid segment sends the requests to resched_write */
+		lseg = pnfs_lseg_hold(bucket->lseg);
+		pnfs_bucket_splice_committing(&pages, bucket, cinfo);
+		pnfs_lseg_release(pnfs_free_bucket_lseg(bucket));
 		mutex_unlock(&NFS_I(cinfo->inode)->commit_mutex);
-		nfs_retry_commit(&pages, freeme, cinfo, idx);
-		pnfs_put_lseg(freeme);
+		nfs_retry_commit(&pages, lseg, cinfo, idx);
+		pnfs_lseg_release(lseg);
 	}
 }
 
@@ -469,6 +483,7 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
 {
 	struct pnfs_ds_commit_info *fl_cinfo = cinfo->ds;
 	struct nfs_commit_data *data, *tmp;
+	struct pnfs_layout_hdr *lo = NULL;
 	LIST_HEAD(list);
 	unsigned int nreq = 0;
 
@@ -484,6 +499,17 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
 		nreq++;
 	}
 
+	/*
+	 * cinfo->ds is part of the layout header, and a commit bucket's hold
+	 * may be all that keeps the header.
+	 */
+	if (!cinfo->dreq) {
+		spin_lock(&inode->i_lock);
+		lo = NFS_I(inode)->layout;
+		if (lo)
+			pnfs_get_layout_hdr(lo);
+		spin_unlock(&inode->i_lock);
+	}
 	nreq += pnfs_alloc_ds_commits_list(&list, fl_cinfo, cinfo);
 	if (nreq == 0)
 		goto out;
@@ -498,10 +524,16 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
 					    RPC_TASK_CRED_NOREF, NULL);
 		} else {
 			nfs_init_commit(data, NULL, data->lseg, cinfo);
-			initiate_commit(data, how);
+			if (data->lseg) {
+				initiate_commit(data, how);
+				continue;
+			}
+			pnfs_generic_prepare_to_resend_writes(data);
+			pnfs_generic_commit_release(data);
 		}
 	}
 out:
+	pnfs_put_layout_hdr(lo);
 	return PNFS_ATTEMPTED;
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_commit_pagelist);
@@ -1358,14 +1390,14 @@ pnfs_layout_mark_request_commit(struct nfs_page *req,
 		goto out_resched;
 	bucket = &array->buckets[ds_commit_idx];
 	list = &bucket->written;
-	/* Non-empty buckets hold a reference on the lseg.  That ref
-	 * is normally transferred to the COMMIT call and released
-	 * there.  It could also be released if the last req is pulled
-	 * off due to a rewrite, in which case it will be done in
-	 * pnfs_common_clear_request_commit
+	/* Non-empty buckets hold the lseg without keeping the layout in
+	 * use.  The COMMIT call takes its own reference.  The hold is
+	 * released when the bucket empties, which could also be when the
+	 * last req is pulled off due to a rewrite, in which case it will
+	 * be done in pnfs_generic_clear_request_commit
 	 */
 	if (!bucket->lseg)
-		bucket->lseg = pnfs_get_lseg(lseg);
+		bucket->lseg = pnfs_lseg_hold(lseg);
 	set_bit(PG_COMMIT_TO_DS, &req->wb_flags);
 	cinfo->ds->nwritten++;
 
-- 
2.53.0

