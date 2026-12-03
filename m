Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306241;
	b=pH0cIc1PH2onPbHTC6GqtNencBc4a8gCyxD4TKx4BCVDEz4ihKzSB/7ohIx8N6H1E6ra
	 NVgX3PLVmbFMC/hpgfj6pXtCDgpmf/ekB1CCrhmSXz+SeDdqb758g7d5n1nnRara/MeW6
	 1ycvAaDjB2QRU1WarYMspTf5GorlqwY0OI8CXQWHNVRRTwcqIn6DF4cRKfpjUYxXxMoe2
	 izY3cicIY54mLkY8tf0eHP3IXB+2iwPNoFem77gk0Tgam+HLupn3nHlC+xpYGRufSDkrR
	 RtC2NuIXkgKvwl4mAq74MaUSKSLI9RCF+QEYJ6Nnh4d8qUMahYPrTgLChoTTsbVHxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bIh6/8lipLNSP7zV+If/t5Pmo5uZqFxmiVoKr+ZHRss=;
	b=OP7GduDd1RmRE0sfUS37PsbrfNsvEWeFu0UbUu0tLEVMPvcRjnywg7iwo9kHqhKQkq+c
	 DbC1XDDHMbPiyWq0pcItFCWWEhlixxK5ikAv0Czg4PDeWbNxvIo16yfciS4+Ks6xSOzcK
	 BFO4F08pXnJ3z6sEKdTDOeVuV8S486CaO108/wstkP91GCkOggisfsHbjm5Rq0eL5Mt70
	 H6ACSRi+406D4dzwiyZInpc4yE79/zvoL0lXoO6wNfE5bKHRDeVux1E29L/KFp/u/KoiV
	 G09uHbFXXAe6cqrF+wXCOBfmRdTUD3L4QHhfTo3KXwQWWBewbolEBkp5c8QmUcwF9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=ooGetpq6;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF00606A33C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF00606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=ooGetpq6
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57f16997391so74356b6e.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306240; x=1796911040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bIh6/8lipLNSP7zV+If/t5Pmo5uZqFxmiVoKr+ZHRss=;
        b=ooGetpq6/ON3+rGjv829RfZck5kql5RA53jRDsv3ZyUq/w2RN9eCx5GW8F+HThfRAs
         RpJnCJIElWSYHVJAU3kRKBldz0S++zmY28vVigJgJJkNx1cuDttqnW6rAdtHU3CTqBCp
         qXo2+fbIx/phf1FMfy0TV5D5gxDsNyHB4Cke7ckPQspjkXuhLXE4DjcxcFqK3lDlVACl
         g9itBYn9HqdOhI9Nb/W3zZGsQzBQa5doHzgekzYS93nZq5+CnJ4OKNR3CyUcwgV1VejZ
         Yy1cjFG1uofTDYCOaxlrBDXhvaAv3FtpcCqqpSUQAvclQpe/5x/wtVfEy1nCrrdUuVDE
         6qYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306240; x=1796911040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bIh6/8lipLNSP7zV+If/t5Pmo5uZqFxmiVoKr+ZHRss=;
        b=NerV5CxwmQ8OrYkVH9Co3pQ5PgGac/zDRm136a+TdZQ+irk4YmKBpLRf0UVTjo8mpu
         g5JjhtIcsPWMwM8yyxozrqP5gtgvy4NMM/ujsfs6Oy9hMPZrU+xwQ5n+7H+f+nyCAEh9
         DILgmHk2EpcYAuEXoFO5eRxUK7Ry4M1SEEOVd90C7R5vEEYq2MMTxxJuOVOTOjO9MTgG
         bU7R9y46gvinvhF25chjxYOvO3yC+LOb9jFYIjyGb3fCMLLdC3hgSf5ULgSkE0WnT201
         EpTD1NXgrx/q6AkzkR6DmfSbb1448mEs2AdwCSpYYL4aM4oMVrSOvt6KitLUKAA0F0bw
         MnQQ==
X-Forwarded-Encrypted: i=1; AL+hErHEEaT/FE18O0Hf3FFD/sZVkOcWYqkB8BI50lYASXgnWgep0YfgQjFIBK+ksqBveDy5/K3sFYiWXV4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3op3InJ3zyyG+03TNij7eZvBMpL47D7QegDhhk2ZsmqQmlBiW
	1QRv72TmB+PNQ/BQzrgAM5M6Xvhtf5J1pOCcHGiKtoMaQYTPlXhgXu+bN4Q5qPi1PUs=
X-Gm-Gg: AZFdTZdy0/XAsPfIP+7cpuVQ1SnUVHvVR9khh1D+hgSS/RfdangZHkLeufpyNxVEBZL
	qDQKJSeN0wjtnUOJxDWyFIqohJPIMczANduSbc1FZAA8tWm1HuWwajhtj12KdkW8GFsZ1/UdPOM
	aM+Qw5etKnEs19ioHug8DOnS0Dv0iImos3l0l7uumRaku7WEOUSdOOyWIPbbGzyrxZkp8z82wGx
	3KKLuU0T0x/ZH0gUbBpbgJ6Dd9sv63d7axiPS5z6dWf8SnAZuUrHaGPEILVzAtrgIIEss8sIzHE
	FEi9upkCrFBe7Hnn/Dn4n+F1ZjIsbSEvHS2SJHgeufpBWracds2nf8bv7XbipD3ovUtHQW+MNSQ
	uwMpWoi8TAvUNJDgmnBTWuLVjVwraVkthjn0WPxFlRJpPG6zYiqV42EGuhVi4Aa9yEMIe0DdDZx
	7UCgVH15iHyv91O6dfwGLZu3ymTWs3fERBiTn7Pi+mkXknUv4UFRUFY3v9ZsSE7R9GvkNP8XhQA
	w0MphLqFLyR0fZGNYPJHsmLhYHpX50jCxDKqdYGievPj6+ktG/zDTXx/pMGfqUtv8Kh3Tz9dszF
	DBITG/6tLRchfaqVVilbT4ik63bdgyT3dCbanmgbPOE9/+H5N5clP5fjZiD1GPVfITzdMgtw
X-Received: by 2002:a05:6808:2f0f:b0:577:2888:47a6 with SMTP id 5614622812f47-57a0d2f316cmr41915432b6e.66.1796306239845;
        Thu, 03 Dec 2026 05:57:19 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:19 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 11/11] pNFS: answer a file recall with NFS4ERR_DELAY while I/O drains
Date: Thu,  3 Dec 2026 08:57:06 -0500
Message-ID: <b2adc25d7978276f9f6e2a729367e02d56cf22b1.1796306148.git.bcodding@hammerspace.com>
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

A layout stateid can be invalidated without a LAYOUTRETURN, for example by
pnfs_destroy_layout() after an NFS4ERR_BADHANDLE, while I/O already sent to
the data servers still holds its layout segments.
pnfs_check_callback_stateid() then answers a CB_LAYOUTRECALL for the file
with NFS4ERR_NOMATCHING_LAYOUT, so the server treats the layout as returned
while that I/O can still reach the storage device.

If the recall matches the invalid layout stateid and a segment within the
recalled range is still in use, answer NFS4ERR_DELAY, and cancel the I/O
on those segments if clora_changed is set.

Fixes: bd3d16a887b0 ("NFSv4.1: Fix a potential layoutget/layoutrecall deadlock")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/callback_proc.c |  8 ++++++++
 fs/nfs/pnfs.c          | 35 +++++++++++++++++++++++++++++++++++
 fs/nfs/pnfs.h          |  3 +++
 3 files changed, 46 insertions(+)

diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
index f9362f7409d1..fb70b2af715c 100644
--- a/fs/nfs/callback_proc.c
+++ b/fs/nfs/callback_proc.c
@@ -276,6 +276,14 @@ static u32 initiate_file_draining(struct nfs_client *clp,
 		goto out;
 	}
 	pnfs_get_layout_hdr(lo);
+	if (!pnfs_layout_is_valid(lo) &&
+	    nfs4_stateid_match_other(&lo->plh_stateid, &args->cbl_stateid) &&
+	    pnfs_invalid_layout_busy(lo, &args->cbl_range,
+				     be32_to_cpu(args->cbl_stateid.seqid),
+				     args->cbl_layoutchanged)) {
+		rv = NFS4ERR_DELAY;
+		goto unlock;
+	}
 	rv = pnfs_check_callback_stateid(lo, &args->cbl_stateid, cps);
 	if (rv != NFS_OK)
 		goto unlock;
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 4a0ae9ccd859..78cd101b7485 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -2889,6 +2889,41 @@ pnfs_mark_matching_lsegs_return(struct pnfs_layout_hdr *lo,
 	return -ENOENT;
 }
 
+/**
+ * pnfs_invalid_layout_busy - check for I/O on segments of an invalid layout
+ * @lo: pointer to the invalid layout header
+ * @recall_range: range being recalled
+ * @seq: seqid of the recall
+ * @cancel_io: cancel I/O on the matching segments
+ *
+ * A recall that is answered NFS4ERR_DELAY is sent again, so with @cancel_io
+ * the layout driver is asked to cancel the I/O on every pass until the
+ * segments are freed.
+ *
+ * Context: the caller holds the inode's i_lock.
+ * Return: true if any segment matching the recall is still in use.
+ */
+bool pnfs_invalid_layout_busy(struct pnfs_layout_hdr *lo,
+			      const struct pnfs_layout_range *recall_range,
+			      u32 seq, bool cancel_io)
+{
+	struct nfs_server *server = NFS_SERVER(lo->plh_inode);
+	struct pnfs_layout_segment *lseg;
+	bool busy = false;
+
+	assert_spin_locked(&lo->plh_inode->i_lock);
+
+	list_for_each_entry(lseg, &lo->plh_segs, pls_list) {
+		if (!pnfs_match_lseg_recall(lseg, recall_range, seq))
+			continue;
+		busy = true;
+		if (!cancel_io)
+			break;
+		pnfs_lseg_cancel_io(server, lseg, NULL);
+	}
+	return busy;
+}
+
 static void
 pnfs_mark_layout_for_return(struct inode *inode,
 			    const struct pnfs_layout_range *range,
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index 6b320c379467..94bf24eaa0dc 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -335,6 +335,9 @@ int pnfs_mark_matching_lsegs_return(struct pnfs_layout_hdr *lo,
 				const struct pnfs_layout_range *recall_range,
 				u32 seq, bool cancel_io,
 				const struct nfs4_deviceid *devid);
+bool pnfs_invalid_layout_busy(struct pnfs_layout_hdr *lo,
+			      const struct pnfs_layout_range *recall_range,
+			      u32 seq, bool cancel_io);
 int pnfs_mark_layout_stateid_invalid(struct pnfs_layout_hdr *lo,
 		struct list_head *lseg_list);
 void pnfs_set_layout_drain(struct pnfs_layout_hdr *lo);
-- 
2.53.0

