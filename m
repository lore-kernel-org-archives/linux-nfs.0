Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306239;
	b=PJ8FC7tVczyRup4pCDOgM1N4PU+0fS1eS+6lk0U2tZwWlbee1D+iNmxtcJSlcW1fH7mR
	 a5GkJVpjHROBLvB0yBR8Si3pNvs3ZSddzU9KyLbP2Itm5Mi4mupkGmBSItv7tXysotJVz
	 ARSbrCAJturBTp6eRx7Q+YbRsHAqaT+sPnn5ijPcvY7Jn7TrKvrKEJaAmkI4IqegdYB9q
	 65iD6CduENEl5EvM4cjDLTrS6J9bzzktSQ6uQo1XTmg3qgRBfKZeQ/K1fwPj/FYFR2vxg
	 CjddihO5UYh2uEvQxrJpK5JEEIFU0DvqLbdBlsjnSMP5dSKMkYTsUGj5povasVuzPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OIvdNLAweVijr7+rHiiTNc8UvRe4ausqBFjeExXnPAI=;
	b=V6EjF/6XIXe2ZeZ7e+m1j8nV7C4929dKAc0AojX8YFutTc+Hey5aXBogwjdsoy6nsuqk
	 nrjzjTvMUns5V0Wj+cgoOFCybyEUtoB1nphLlUbq54sJOQlQqxLpmpRfmku7sjocYHyn0
	 LI+2nm7Z9v4HlJT6npwU9kE30zALI9zLqYtNtiBFeJp7wiVYuxkuJHx6s9KC8FUEJuf70
	 VFYCQmKi1sxRZgHlR5wiyU4YO8pR9Y0TfGPkhjR1aGtX5yRRr0tJ6jRZGTdhgYL/H8cuy
	 n1WiYBme41Asq/u47mvWrDnGgJbOAtDxumhVVDUp8AzcmzN2NLqzYXRlkMY50RpEOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RC5kOsrD;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C21606A32C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C21606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RC5kOsrD
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4af81963f35so9916208b6e.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306238; x=1796911038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIvdNLAweVijr7+rHiiTNc8UvRe4ausqBFjeExXnPAI=;
        b=RC5kOsrDDdUWfpf0ie/KQ9K+1xo8FFI3unqNpwFBEKsbEnrk5LavlO54pvqhjQCew+
         WxhF5FaAqqWIyQW/dzbJYfFeTVONKsdla+Ad1aaGbxiADBl4YRe77rKXiNtN63wc1A75
         bJ39eOJrdGghfz4alaxgIjL8Owo89Zetvx/wtoxOzi+4QwKYABxdNuDMT3DEdIx/qRdB
         1GUBGu8gK8MaUVLpKINtsW25HwBvke3kWzbOePRpfAPWXgcgrhbDq/hG+WOhNsRFY7eR
         xjfBw6vg/if/nJx8Tb5rjyhDimapZoFlsWliYBLB6vjvwbrwjmShnFtLXdCvUIaQ6Xfx
         A3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306238; x=1796911038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OIvdNLAweVijr7+rHiiTNc8UvRe4ausqBFjeExXnPAI=;
        b=VmFCJuaJb3dxXFoWv20FzxF/rj1H9tLxA6Ict/WrvXUEUlaN8/FbJabq4Qyj2IdU8b
         yKYMgWXsgNIUiqo1zPww7oLGHG1fV+8z4jssIPDmkVKv8ZchROC6XdHVj/DAvn9xXLDR
         wlSFYSwafUFbfC3TDb+/WnHoCvgl87EhYy3hyxO+fk4RTEzsbfVv/TygdjvFInxeGGEP
         YcaWKNhW6iqpKNnUlOePV15Gr6/kvObvaqcQs30Ts+Yh2vil6y1ie0fck4yEF+10W3IC
         H6LuRvvFMUNUKZ5R9yRu1XQLmNXlxUetZvI14IVZQGOqlR2B752Mp6H8Dqny48HD7b2Q
         9o/w==
X-Forwarded-Encrypted: i=1; AL+hErGTvvyUO+yTBb6/a7OvLCyXh0/UJzjl//ApMLcqlSl1UuLjwwSnG7MX9X19X0dPuln3ijWn1t0BOeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YO7TAG2nqGZxUPDsakoC03g6+9x4Cgry28LV9wIn3nJwA/u6d
	oPyoXKEroKhXurpHUNJTCcW7tZ2ihVccpJLF16nJ/A+ANZlvigvWVzi1ZU16SvzHgbs=
X-Gm-Gg: AZFdTZd4EZL5TLZ5OzN24HUjW4L9M0y3WirwAdYA3zd9L6X3LqH0c8tGQpvsRgT4skd
	hF4kimyqRZS6+i+Q41UT8x2xAc9FYBbjAdUQXfYGBrXz81zO0lJiRNQqzaEmNi3S3n7b38oKhvs
	5ntRZ6R1alP/ftaF1fSMnpYwMixlJTCv/RJXfZdVnXcrOTMdmANXkCOGADEluvonCqht1TAPmZX
	naxheWSlcQICLwpz8NVlw3pYYbIQm8VkplirujIbenrpvw2koDgvZeduTKvyJnqqQwRDjOBc2Kt
	8FJ55mPh2ECbYdliefFz9PJB+xhGfhlI9YrQOabfRsZgteFVKk10K0Iy5ikLM2ZOOnHci/LIdNj
	sQ5ePCwrhY6W7upmLrqYFOeftMaPSVrglmZmsARToEMmSFZn/8ZVIdJ2vOEyehnjlqF3jWC8zKI
	VJf8SJByFiTUUII+pW1H5V2YK++q4IL8aq1ipnHEKQsZARv2wkgSI405s+ehDDxjMJYPNcSHoyj
	PwKon+Do7G7m26uP6eIt5FEs38iSm30eoUJwgJukVZurrprrnwABkhakStq67BgSrKhdp5JWINq
	Is1daExmPbxrs54S72tN/AFAluj3w5/a9CCaKwQlviATPRwjD1YyJ/ImT9Er3MHHP4Bvb3Igp3z
	xUdJDsVTwowUPvhgaww==
X-Received: by 2002:a05:6808:3384:b0:4c1:e6f4:f2c5 with SMTP id 5614622812f47-57a06d1b5a9mr47310777b6e.2.1796306237725;
        Thu, 03 Dec 2026 05:57:17 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:17 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 09/11] pNFS: don't keep a layout in use from a commit bucket
Date: Thu,  3 Dec 2026 08:57:04 -0500
Message-ID: <6326e6e4e96b447925bfb21581b56d19c13598ea.1796306148.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796306148.git.bcodding@hammerspace.com>
References: <cover.1796306148.git.bcodding@hammerspace.com>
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
COMMIT being built.  The files layout driver used to send the COMMIT, and
now writes again too.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/pnfs.c     |  2 +-
 fs/nfs/pnfs.h     |  1 +
 fs/nfs/pnfs_nfs.c | 61 +++++++++++++++++++++++++++++++----------------
 3 files changed, 42 insertions(+), 22 deletions(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 3c01acca147a..4a0ae9ccd859 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -678,7 +678,7 @@ EXPORT_SYMBOL_GPL(pnfs_lseg_ref_to_hold);
  * has been invalidated.  mark_lseg_invalid() runs under the i_lock, so a
  * recall either finds this reference or keeps it from being taken.
  */
-static struct pnfs_layout_segment *
+struct pnfs_layout_segment *
 pnfs_lseg_get_io(struct pnfs_layout_segment *lseg)
 {
 	struct pnfs_layout_segment *ret = NULL;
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
index 14d419b8bfc7..5487c8ee885e 100644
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
 
@@ -498,7 +512,12 @@ pnfs_generic_commit_pagelist(struct inode *inode, struct list_head *mds_pages,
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
@@ -1358,14 +1377,14 @@ pnfs_layout_mark_request_commit(struct nfs_page *req,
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

