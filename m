Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734720;
	b=PpQE8OFDoR/cZBH+7wGVHF2Y2ObmSKG6A67yCMP7Mdhy9quxc5T/+ww7YW2E01r1b+ze
	 3Ph0px9LjMCQPlPwuWkw8OosNcyJ/pGu9uLAQsUSIPS1POo7XoiZCfv8LyPL71zsQyMSZ
	 jkPT/EdWDtFPWSERVSAgpTsx1ZKJns692IQ4kgr7NOqYgJiYh5l0YFqVJj/fBfOWcUN4x
	 m3J880s7IHcPf6UghG6ZF0klLO3uCWBg8afVQBnrsSTsmjfkdkPLXH8jN2p6ufrva7Ntk
	 3NYbWjJCkZIqpsebJsO1G8Fqrby3p6fiZWOjT3r8ydVMZTuiqx7M3OagcXu+0s1plVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H/vTkcwPq71HlgO+wzLL9ds2AYT+4k/g7u+pNyOrHo4=;
	b=sW5QjMEQpYOK0uUWfAb7xN5TeeIk2klp5Wt4Hgh7xOxGFonn91HLZLbfli9hAVkb2LjF
	 FnHI/ksng253bj8jqTi4q8L5RviWFeUXcygLDVF0oHKTnveBIJ1Sl8CDAzw+sNf8jK7rh
	 Vk1/EeTfJ35eBw0o/bqilK6y51fozWt72M4OneNMtBo1ClG+7c1NoMqt2xEGEWEoQUzM7
	 HIkDTDeCDgWC1M+XozGLdw66ccFSByli3o/mQiUe4hspVZc5JWK9B4zqts0jX7jhBxc7p
	 tijy80XobiweaFTConjw3JHSg1VGh2dilU1ja/3DdPneIaVTcX4AHBz5vtgSiSxD6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="OkGTsSu/";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD8F606A680
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD8F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OkGTsSu/
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-844a8bf7e25so2329416a34.1
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734719; x=1797339519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/vTkcwPq71HlgO+wzLL9ds2AYT+4k/g7u+pNyOrHo4=;
        b=OkGTsSu/FIL+YzfkdXpu1xmSMhnrb99eKJ1WLpVUk3ZwcdBIul32hqzfdsgW+EXieC
         IYlOdJ6FmFUw3H15cIolGRcmY3TBr+OTuQg6yL3rZ3CCqf8JK4Tx832pakGuzkEIpITW
         PaTW/NDNsSgTklYFx+wQ4PeVso9QsXXlztDDTmDzmBUBG6/k0dfwAyWvgOVxiC4T2U5n
         PULrxHnyCtoSYYQ4VxwUci6ywj/YBZg/cYR0aRKWHJ8AZ+77Pp3jQoEL6kXUKVnX6OD2
         v+NbifuLl+f5Y+QRDL6xqLSLnsAc2HmSu1G+HjYZPCIZa/iS7CQn9yyEKbDrvuz7/QdQ
         Lj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734719; x=1797339519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/vTkcwPq71HlgO+wzLL9ds2AYT+4k/g7u+pNyOrHo4=;
        b=RZMU/7p2Xg4enBxTlQ0JNHHWPfFV+0UQ8PCKs3wL/6l4LzfmRe9nySY3vMdy+ryMA0
         HuEPmyp04KmuOj+Xj8qIXiIsylKTYjfrLGACK7InF5+AjY0Cl9v3qWboLQp8LlXWOX5g
         y0SFtyIcnlUIXduz6NZUNSc2UXs9yJBMQP3FBgdM5C1zhXIvck0qOxSMLv6ajERZZMB1
         xPG2vk+CVvQjMzxb7ZrO4Ac0XXL1aLoCyxXrdw9oFgHf4Qj10Q+1LRDxXj25N4eB0tV8
         giqSTKfgb3o47HLtUBRLAutZWQRoMZNJlcMwA8POKERfTWCMUOf3CAn2SDESSfTxMAYs
         Al4g==
X-Forwarded-Encrypted: i=1; AL+hErFvSPbzvPJRywLaoWKT/9Ixm+sU4xN7rhIDiPo+B/NVJ9Y+7t7gWvMa3fl/6i6ZFzsIBow1NdmB4dY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ORy9r8I0NWi/sgLPTdEex4KpoABp8WPX7nEhzO/Ya4yvEwCSf
	dan+W20Ee3ACPTVBrSTUaUbCGwxy1eJ/9Hfs1uUoViBaNGT08vWHv8YvbKerWxi+TSs=
X-Gm-Gg: AZFdTZfcIl1ruFf2X7zd6Okz42w243KrqVMpzIHAp/qVJLleatX71dQ0xfQtdZ+l8cE
	7LHOd1D6CEGwcvkzg0Db77vPv9UIkLzABbek9I332TAtbcsccKFb3MqsoVArtv6Lb+lHRvn9+SI
	+Un7L/PY/JBPP6yQyR/5ymksJaWx2JO4SDiLuSqeHbsfNiOPL+cdbouoYzKNeDRFqUrw6Uw6OHA
	eN+xwF1AEEHm3+NlcMzSdi8aHNGO56gmCj7OPjkHQW9F6CgpbhBp6nuZ2RYalPmcK1hxj3yNoOp
	Q5OQyH/phYBr8iPDFoCvh8ivP3PUetaJh54LhrABH2A4/aVHQf5+CfLJJBojgDuMK7AJIwg9sRs
	6mZbuGT7MHLPG5Up+utWXzepocMjWlHLGubMDCPbmkj7gotQ6hRp0PqjS++L5LvUVT9oVoBhC+r
	czmb+MUzvXFSMma5ktnPDeWTePpgqR4PHTEqzych/tl0pZjWly/RjvueHeDG/iK3qkvoKoXvIZO
	mDa41liOZe8k9kYQ02UrBunswjfAq5m4lfJhHl7wf4T1zZD53ehpcg6o2R1rsqVWqkVBGCmu8Bn
	q6isAYASNdjny57GmilP4fCANlTc9TUkCbFuTnseqSIyuXu0fC4FwnlV+NhdLToPxZnoVfsa
X-Received: by 2002:a05:6830:4414:b0:862:a53e:6f5f with SMTP id 46e09a7af769-863f89bf1d5mr14067587a34.11.1796734718650;
        Tue, 08 Dec 2026 04:58:38 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:38 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 12/14] pNFS: don't keep a layout in use from a commit bucket
Date: Tue,  8 Dec 2026 07:58:20 -0500
Message-ID: <deea889ffe928d34c69dbb37b65673e8949842b1.1796732785.git.bcodding@hammerspace.com>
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

The requests of an invalidated bucket are released in the caller, which
may be writeback.  Drop the commit data's open context there with
put_nfs_open_context_async().

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/pnfs.c     |  2 +-
 fs/nfs/pnfs.h     |  1 +
 fs/nfs/pnfs_nfs.c | 79 ++++++++++++++++++++++++++++++++++-------------
 3 files changed, 60 insertions(+), 22 deletions(-)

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
index 14d419b8bfc7..aead572c4cd4 100644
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
 
@@ -469,6 +483,8 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
 {
 	struct pnfs_ds_commit_info *fl_cinfo = cinfo->ds;
 	struct nfs_commit_data *data, *tmp;
+	struct pnfs_layout_hdr *lo = NULL;
+	struct nfs_open_context *ctx;
 	LIST_HEAD(list);
 	unsigned int nreq = 0;
 
@@ -484,6 +500,17 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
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
@@ -498,10 +525,20 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
 					    RPC_TASK_CRED_NOREF, NULL);
 		} else {
 			nfs_init_commit(data, NULL, data->lseg, cinfo);
-			initiate_commit(data, how);
+			if (data->lseg) {
+				initiate_commit(data, how);
+				continue;
+			}
+			/* The caller may be writeback: see pnfs_write_reschedule() */
+			ctx = get_nfs_open_context(data->context);
+			pnfs_generic_prepare_to_resend_writes(data);
+			pnfs_generic_commit_release(data);
+			if (ctx)
+				put_nfs_open_context_async(ctx);
 		}
 	}
 out:
+	pnfs_put_layout_hdr(lo);
 	return PNFS_ATTEMPTED;
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_commit_pagelist);
@@ -1358,14 +1395,14 @@ pnfs_layout_mark_request_commit(struct nfs_page *req,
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

