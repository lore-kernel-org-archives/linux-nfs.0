Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406136;
	b=zoWiQE43Si8LjVjyd3NGNWG2uvIgxR7E4YxMPNxx72nrKYrARZFjSBobsT3KDLA4ObYa
	 WVD6kynLs+pbAoVg6i4P72TrAuOXOIE/nQil9nxTn6T9Ov8SKUsSrkOOO8zEn5YeLF81E
	 AENIne2SoMf0uxfSYNbGeePZDDT0byf8HJ91CrunEihC3nnJNAerkzLd6xhSpxPg3g9qU
	 /i53S/1UOJrjQXcLpWgvIADf9V0fTLYiVNSl1Y4wI2afMZayf2YwweG4/n5BR1rRHrvyz
	 K2BnHbrx0y+CsoxR/T3uAKGqejDr/OsF6lia0fCD66MaIgJOT/E/hFYxjcKfQCRuNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
	b=NQ7qTP/T+RUOOCp+fY7T3BpDy63qyYJrGcOh0/aA1Ab9tzl4mjCixM2k+jT2f6BA2kBO
	 +Wzjwlh+/WqZUkzUw1lL009FmHwUb0kMkieLocTzpHZFmz02BlNFQ19XP44fR8+zF/1O0
	 qFi465PYomRzhmFk4XdvEIxYhiEJ8t1jrb2yPtzhpS+SpkhvoJq6bvqYktyqX9N/FNUtn
	 GlpCXG1v6aQYjew3ehsaG76/+GxWt56rtA82Zd57piJzO2u1YIeRsBIMrUPHl/A554RJ2
	 1QfX0tofBEJ6XKDaA3mMBJ9VAQOq7jrgtaovVfhNU+sSoWemq2EDSUbycjkHpFjF58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=kL9cUm7j;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E709606A686
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E709606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=kL9cUm7j
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so841866eaf.0
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406135; x=1797010935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=kL9cUm7j0QPGTskD0B7+eAn2+s1y1noSm5whnTHwA0zBkHx6hM35b/h0a3BA4nulnK
         Zq0ffBYPJdst+kR0NEroytMy150MVIhTcNs5+MsFN1QTE1NJ6hnQb6CFi5salJvBcSPE
         E4SYW7bcybmR+UaZ++g1FYYhcgTinEiOdbgLDJfqhQTOqBVardhM3pxpwN0GUomZjdwj
         MuPvhZkRJbtCsfMLwXqZBiiMeTtq+IoU8OJUEOYBesl/MGD1aVi4G9eycIznfdkv1swK
         eB9gOlcO+Fo6dCu3xCyrxF/DMRUd7mTTovDEW/hZu3aJDWn/QdBxuuKCXR8dDevJplIA
         yHyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406135; x=1797010935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=FYpzAJNiMYUfMJgsJLt7CoXI2UhwHx+6xhVuwTcX9cLX7ZsYzypaPOH7PmSZ5vy+zz
         lKydOZUd/Mz9YPyTBUQFkdQIRFAOislK8dmPYfZYGh3nHnLtgx+amuY8p2niNUBjvgok
         zecen2fN900rIFn7nc855IHHXN3MUItcZK4zJszw4tCS92KaCFeuU8+9O19EuEfThS3k
         eVbHbSVPAFmYlg2fIZwcLqXX3jU6RxTJjMYx1W948WR0z+U1IiG8pWvBnZra3DQphhSY
         zagP2tAQSfOE9bG6/PtoULlbE7Ob9NoXDVIWmkzOUSatNtx9/y+HTbCUS+MKRfc6ux83
         nwZg==
X-Forwarded-Encrypted: i=1; AL+hErFOS1Oo+oKTUXcy5QhaaS4OPjaoReEvlRMOMmVoXM9IljWQYW4nYdse+QntOZJ2en3/C3nBkvkMf1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TQMhnykUGd2hz1K3Dkqxm78iyLOxfDb9hs6Bssdknqd5VBZpk
	97w01bYukttux3kC5pUCXJwHM40z5em6ebqjG19uAQcTiipTV7Z3MXZlo9x6hT6qa3M=
X-Gm-Gg: AZFdTZf21Ic3rcoh26Fzv6Oe9t8FtvVywgAIV6Lc3Ouy1Yj3zYuxhtiILmeuXPAt5qn
	zX6bx9EMFtfNgy94dO9/3A9RvbrK2fpvFhpULmQZ0yU1VAoADxEHuJxACFE92xH6thwDYrHNDF2
	GPl2LUyPY2loQ2Z6/L5r1fW1d5WoER+oTYjhkt3TCS3Q/S/SINLsJWzxIqNbUqqAjj7EyJzpvOQ
	NweIzwr4qKL95KJy0I976cwfdSMeOpQDRjzivkvTtDqQ+/pb2UgggVRsyrD843EgtX5LaT+vtHV
	PufuE5706RemIrcNTsf11a+lTab45mGLGYNrH4KealJ2VAUZ7RqWitlyQKM0j4lcidfXSTX2eq1
	cjsIB/fqU6+Vy2y/qf9du4CP3xIjo1BNn3lwwCR/hrCf6+p3Ang+riINbZKtKgLVbLrotBiD/5N
	OoaiYdsblkKYvimE7LPUP/EfrqwuWw5hcoE3/SurD32EKZxmTd3JCUDx+sUCVE7zLZQY/KMwfOM
	kmd/mCrFWG6iqpYFyKpJs75hLMKpXwvV4uk9+M0qtVS0W28rt1F6diTC8CHnz0M5tgWjt4QRgue
	fuuU1ZvotO+5FLAU1CffBAiz7CIK1hb9HLS0FizPdDmlQJZbkGsrBIVqhrnCLud9mnDtg+0+
X-Received: by 2002:a05:6820:1345:b0:71a:ff98:1735 with SMTP id 006d021491bc7-71bf203de09mr2306144eaf.27.1796406135015;
        Fri, 04 Dec 2026 09:42:15 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:14 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 08/12] pNFS: add a layout segment hold that doesn't keep the layout in use
Date: Fri,  4 Dec 2026 12:41:59 -0500
Message-ID: <dbabe5d76855f891fb340136138026557c585d5b.1796405840.git.bcodding@hammerspace.com>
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

