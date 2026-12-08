Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734718;
	b=TBy4tGkHNewgkNqupp7IE+etKmN9/HONLWz7HLIwJAbOG/rJbLQAhasft+yvJ8zyEXSp
	 tfFX1C2C5dtWYty7+L3TWn57lwn5U/O0YDoQWEQH1rE1NOiXZHf9L6AnMiM0IFMUcGmru
	 oU+iyKmsxryGsMJlAW95Q5ASRRzf61N9/rOMPD3VcByKCd+TGAaDySotQA9c9/uynx60g
	 NLT7A84TkmR/Y6yxFRAAJJSo0Eb1vyBcoS62VgTz9a0ozQxfGnELi2zRbS11hiKbwLWnt
	 Nesrqe0RtI1sWR+0VNWH6lAPnAXoga2cWrFXOOVeJK/dBzcnsjweIGa9KvgPPNBhQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
	b=BtZjocnCRFYfVhQlaNpXiQofepYPe2cn8qjSgW6VfN7i1BGJQJQfgRmiB7N01CHBsVsi
	 rZuk1wGgWN/a4UO2WXuvAqpG9aC5sDzsg9XMOlyUsfc2OvUZKkzyGP1koa3Gr2Uu489lS
	 cGqCh8hJBGY5Hsy3KyfOhCIQ5DIzR+RcZTSjnxwvJJNFRTE8uqLtcr6yJESJbh52j4Fse
	 1bXsX6yzdakrHIDgVuxrMkwu23D87fLx9wuschVt0Z8y/fXsD0wVlFACZwXQREpg9G/a/
	 QyLl2hlAfeYYnPpAEC8Qhe2nGkmzsq5i6JzldmdEW37OD88wSFOPZv4iRLxAxYrAuVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RbtWlEKz;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9878D606A680
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9878D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=RbtWlEKz
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad2c6491fso520627eaf.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734716; x=1797339516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=RbtWlEKzKAGyW5iAY/NB+oK0hH/C5fpFo1jkXv2TJWZeADwlw8l+yjgrXmdcz3PkrO
         Mzc3LbC1+cCVZMuIijQNhhPbvCvqZFJwDL+MjSEYL8ZJYtnx8KjbgqQ6glioPqn7Dggu
         gWzWTGgG6OyfeycvefnYgcPA+YEmxrQfG/sQD43swMBX2oTTuqUD4vkq+vQcC8lmb8lN
         71BdYTCZew59OOoacHqwfdYDP+YOgAcwvk9X+ahnHkYCldZkktjjs9t0OsBWGWTxL8bI
         DPQrMMFHckUROJ96+RFsFrZyj5rPcLZnvW3Ngw5ReB6g5ExvKsv8SFPI7tAeBgXT2rp8
         SjaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734716; x=1797339516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=MDyoRSlOfzJ99OOiJvfF5EUMAkeDyInzQWbsMBsdSP6t3RlNcKabziKoyg29QPrxjv
         q/5kzrM6Z0I5WLPJqLnPanRouJ/GDCLjG/my4XDGZO+iZUzAoPqloIZDo2ZrcMZY5xa1
         ZOfzp4X21C5j7wzjFBuQPwwfdpb4YNTr035QpYD16ChD9jb0Ct1OKedWhOaRhz/hYQuy
         8gBooWVXAxwiuO5jBRB8yavGQtQlu3NLlZn8nvW+z2c5WNwJNghMyrXl0aSPzZf4jvyV
         zoUnWhpA5BB3gSJFxhhv9RGqz/3n8DhCsZwfPJQxStpFAKEzVZeiz2SjTt7gLTAOBOV2
         QQZw==
X-Forwarded-Encrypted: i=1; AL+hErGf1XLLa5JPRNgteCG3iH8hZxjQ0+v6h1I95vFqPkL7WiJd0lioqHCbbbT4Zkss7HOdjhdpm57RboM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JZKO+i56KRuoV4JuJQsgvzXHL3O31rgV5tdsZwt8HRfplqoIv
	kT/TqRQ3n3I/1Qou6g0xNXSzQuaK2N1KA4dBoHFa04ulPrKGUQolfmMxM0zDwouTy5o=
X-Gm-Gg: AZFdTZfuddFEm2AQZ+R9CXGc0lxPMhynJbAsTvg3Q/60a+msLT7AuNCDgkm2jSlcK9Y
	u09SBOj68ngC5j0PVUKfPLOCy6TIY1vFtUNrJJ41sVLfzx2w2o4mAXj1sQGRKGMRG5oXnM4SU4k
	Cpok30wB//JE8qxAZ/O0eFWblPBZkEE9iRGejK6U512Zk+nVRbCT5v8R2GWTfzXmhjErsqrABDh
	d1hR8MQxbzAmr5xjkuAea9Tzups0tno9wILt1JSwBezDjz5wsfcKLl9eMgIKkts0Wqb8Bakuyru
	QdtjKY5u2c1AS2bwI0SYEelemG+VarbAhvbS3UpqXFV1KK/IbhG2DFYPVfKn/6b8UIAY5d5c3AA
	h3ff8B9MpFgYHH84IE4VKK7Zw3tHbwNasvKD9Z5iTbWGYx++RDJIdwQgBy8EAQmfL1726DYfAy8
	sIcRJ4JSiap6j4hhpxhv5ZmX6wZ0eplR+st8c4uy4civ/omsaUSE2Sxbh/gUdqS03wylr+cXMNJ
	4JBLKwk8iUHFfFu1zCJ4VKkDA11cCFyZ2SLYAE7O1cOZhTUKxEBJHb3UiGZssBakYynjAoLPv2r
	xysuyFbrcwZ1D2vZ8gJheVk7yKWy3IKyPbYEgI7VQaqLE109zlSZFkEU+Q+FSDA/qtqBfQiO+Vd
	UiFxAgEDD68jjpWMq+A==
X-Received: by 2002:a05:6820:2911:b0:6df:7512:951b with SMTP id 006d021491bc7-71c1b032b4amr1946838eaf.40.1796734716316;
        Tue, 08 Dec 2026 04:58:36 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:36 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 10/14] pNFS: add a layout segment hold that doesn't keep the layout in use
Date: Tue,  8 Dec 2026 07:58:18 -0500
Message-ID: <f18ea80c31026c8551c4b06f7457af5e2d411d6d.1796732784.git.bcodding@hammerspace.com>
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

A reference on a layout segment keeps the segment on its layout, so a
recall or a return of the layout waits for every reference holder.

Add a second count, pls_hold, for holders that need the segment to stay
allocated but have no I/O in flight on it.  The references share one hold,
and the layout driver frees the segment when the last hold is released.
A hold also takes a reference on the layout header, which the segment
points to.

Nothing takes a hold yet.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/pnfs.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++---
 fs/nfs/pnfs.h |  3 +++
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index d2ff78acbed9..58ba779a8711 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -595,19 +595,65 @@ pnfs_init_lseg(struct pnfs_layout_hdr *lo, struct pnfs_layout_segment *lseg,
 	INIT_LIST_HEAD(&lseg->pls_lc_list);
 	INIT_LIST_HEAD(&lseg->pls_commits);
 	refcount_set(&lseg->pls_refcount, 1);
+	refcount_set(&lseg->pls_hold, 1);
 	set_bit(NFS_LSEG_VALID, &lseg->pls_flags);
 	lseg->pls_layout = lo;
 	lseg->pls_range = *range;
 	lseg->pls_seq = be32_to_cpu(stateid->seqid);
 }
 
+/*
+ * pls_refcount keeps a segment on its layout, where a recall or a return
+ * has to wait for it.  pls_hold only keeps the memory: the pls_refcount
+ * references share one hold between them.
+ */
 static void pnfs_free_lseg(struct pnfs_layout_segment *lseg)
 {
-	if (lseg != NULL) {
-		struct inode *inode = lseg->pls_layout->plh_inode;
-		NFS_SERVER(inode)->pnfs_curr_ld->free_lseg(lseg);
+	struct inode *inode;
+
+	if (!lseg || !refcount_dec_and_test(&lseg->pls_hold))
+		return;
+	inode = lseg->pls_layout->plh_inode;
+	NFS_SERVER(inode)->pnfs_curr_ld->free_lseg(lseg);
+}
+
+/**
+ * pnfs_lseg_hold - keep a layout segment allocated without keeping it in use
+ * @lseg: segment the caller has a reference to or holds
+ *
+ * A held segment and its layout header stay allocated, but the hold doesn't
+ * delay a recall or a return of the layout.
+ *
+ * Return: @lseg
+ */
+struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg)
+{
+	if (lseg) {
+		refcount_inc(&lseg->pls_hold);
+		pnfs_get_layout_hdr(lseg->pls_layout);
 	}
+	return lseg;
+}
+EXPORT_SYMBOL_GPL(pnfs_lseg_hold);
+
+/**
+ * pnfs_lseg_release - release a hold on a layout segment
+ * @lseg: held segment, or NULL
+ *
+ * Frees the segment if this was the last hold and it has no references.
+ * Takes the inode's i_lock, and can send a LAYOUTRETURN asynchronously.
+ */
+void pnfs_lseg_release(struct pnfs_layout_segment *lseg)
+{
+	struct pnfs_layout_hdr *lo;
+
+	if (!lseg)
+		return;
+	lo = lseg->pls_layout;
+	pnfs_free_lseg(lseg);
+	pnfs_put_layout_hdr(lo);
 }
+EXPORT_SYMBOL_GPL(pnfs_lseg_release);
 
 static void
 pnfs_layout_remove_lseg(struct pnfs_layout_hdr *lo,
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index bbe56b682dc0..2b8e77f0437b 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -77,6 +77,7 @@ struct pnfs_layout_segment {
 	struct list_head pls_commits;
 	struct pnfs_layout_range pls_range;
 	refcount_t pls_refcount;
+	refcount_t pls_hold;
 	u32 pls_seq;
 	unsigned long pls_flags;
 	struct pnfs_layout_hdr *pls_layout;
@@ -286,6 +287,8 @@ extern int nfs4_proc_layoutreturn(struct nfs4_layoutreturn *lrp,
 /* pnfs.c */
 void pnfs_get_layout_hdr(struct pnfs_layout_hdr *lo);
 void pnfs_put_lseg(struct pnfs_layout_segment *lseg);
+struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg);
+void pnfs_lseg_release(struct pnfs_layout_segment *lseg);
 
 void set_pnfs_layoutdriver(struct nfs_server *, const struct nfs_fh *, struct nfs_fsinfo *);
 void unset_pnfs_layoutdriver(struct nfs_server *);
-- 
2.53.0

