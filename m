Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734722;
	b=ffq50dlCdZNDRSRxL9cvmKy9rt+i/f5LMMVWQ6/mXQWHFFvFSOQ7xqrbPWeOMioclnl/
	 Yq5safFLt3pKi814jRTDpCsn/iAP5o14KgZfJ58Th+RKbY/04zYeG+H5u3j66PNx4MGP+
	 GBi/wxFKwACTRXKIOkqnV7NWbR8V3NE+YThXzFwO41kj2d+FbjiM44eLLSEkwRQjqFmN/
	 8Q6eqZii74zX++B4RVmAaN0mGKYcD7deuCLbD8+blBn/f6XiM96gX4jLNyepMcLXIJuXU
	 timy+IONeX+YhciQC0Qxhz6fdzyOAnqiKHE/1iv5JWMYLc2MqDhMJdCrKc6T82Xc4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lStHWVi1lOVH5Z4oMNbHAF5iJRY73azPOM+nfJhPH+Y=;
	b=xGlXXhTbb0OwrzDJ1LthQzAAhlYaNetqIrfefTgXuyfAp8ifKmQqreTyx2edKBbB0fJO
	 Dtf7Kdo6Ylv1bYSEkawisKP5bf88aUHWArmAyDcYPHJSJCVy5Lw+43BMK3EADNPlODpD4
	 stiqmu2hZhylDJx0ZmDu/84v6ulDipVG6+3eLOczbthjJ75dwQRY0dxJTqICdAALZqQYU
	 2ILeOIYmjGg7qa5TJbYeeqxNX2lqfXuB9LJvcBQ1eQaUN29Guiai+9KZAT8+W/407EuTe
	 Y99ZtEcO9f2QKkL7+7dKe0woMeexhcASrkoVurBDOmu6BdfEh+Spq/5D/Rwor6IFOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=WeJSEUpv;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F9C606A333
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F9C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=WeJSEUpv
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad099391dso336219eaf.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734721; x=1797339521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lStHWVi1lOVH5Z4oMNbHAF5iJRY73azPOM+nfJhPH+Y=;
        b=WeJSEUpvomnZB+3IOpvLa8mZVfXLIDbX7x6Og7m/oCH5wEPdGrdT1mDMX0vJXhTyDw
         XXDMk40WYel/h9g8F974FYVL61D9K4wH0sunrfWsiIMUJVzOW0dbhPg2weK9wsLvXzjt
         sA/Nxjtwcs6ebc7Xfy9FaDWXRLFmxyJrdgIRp70unXF/RI4GXtw13TEHE/2Gcjv80vJi
         Ul7OEbpNQnNRiouPz4RvCDTd5gkfEbviTwHdX1hnkIbqXXWdK2LSc8JLNc2fiwf2+5Go
         bZVO32Qz/xTajZoyYgMJGnb6HaWxxspHVB5f7172xRPMMZIqMSSNsUd5mkWKTeALql2f
         jbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734721; x=1797339521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lStHWVi1lOVH5Z4oMNbHAF5iJRY73azPOM+nfJhPH+Y=;
        b=ruGKZHRImw6RHOgsRPQFIFQdjmykcvSKvg2Q/EgxTmD/YukQAiTRAjbDN+0gJA5bXH
         aWcv0Eyq6tknl8zdaTHpmh/Zk5cya11Y/3RacbkaieejGDENpIATJmPvdRtydsWANBXB
         lWTHAE19IIO89hdk9Ol+pT4Jh4w7uMDDk+6YsbM0ijo+fDnpfu9fT1CIfguyrzyYllff
         46o/xLHKoCQTCOU3Pseoz2RvDnueqN+IB76reD1YT0kOnS1Bn+FszmTE369S1JV1Ga+w
         OYzBu4mpWJOYS9LffXq+sbvji15J10vE0dFLM74fx5YudvuD0fVUTBWEXFwnaDRLzUpB
         7pPg==
X-Forwarded-Encrypted: i=1; AL+hErEaJhm0fOHAtxuqZ7nETRzgMRmPY9hn8wL2/CYftcqQuUR8QQkO3/e/EWNFBU4vTy2+ccC/zGn04qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ubz0iY8IE25rL5rQJwq9F8AmdPNW1kN+2NR4kUV8WHtzyVr7V
	oFjpITnkM6ii5ruLzhYQKdpepPHnpUo/eB90PtKJfL+Grmpk8rY82UQNRez/U+RfHB8=
X-Gm-Gg: AZFdTZe3rhymOOOJVBee/PwxdMHQy8w2FbDhRTKk3+hdoOmh7U4+QoubGqDRBzSGkol
	3ZxS1QXahOIO0jbGX+t1L51QSxHoYoJGBQ5j1DpcdnUR43/cjaIphFmeXSgd55NIFfdc4xDTre6
	t6hGpLF9R9oPM6tp6T60W3Owcyc+frK0P8nA7j8j3mCXwKvditK7u6dC6AFnxoNhVo0Wb4C1kLQ
	kGCFHp8iz0q6V1fnnUOsrUJlUW4CtgiTeWRZyrEw+lVnut+U+8XzMhZgADbYnaW/hFPUjHI8p9S
	alBeTaWslcOtD6oSLzI7J13N6E1KQ6N6EEviGYOGjDDXcEfH2+6cOenR9ImJtkC7EgHcev8F634
	e6yxqNr99LGv9TQXBC+R2+exfezklxa0SATDnyS5z4bBBgkWFb465JYM+3Zktif8j7CsrQwzHcq
	kGr9//q507TAcf+8d3iw9vGFBh+1Fo7picTD9NLjvVA1R4oKzm7fEETmyf/+gF6O+zWZSiBmNRJ
	yosupfln6xx8rSkwy/iIj3motRqqFwVC1W0hitdEZxbWLY4rvhEEVUzNzQegEw1R+XUDgib0cy0
	M6dF1oUiXze9PGlP/g2B3IWmNfYzMwIiFQix7Shs5OF9Ys8FIGGpoN6HvzETYDWKBNWUAodi
X-Received: by 2002:a05:6820:2227:b0:71b:bfdb:69c5 with SMTP id 006d021491bc7-71bf21af07amr12073921eaf.53.1796734720959;
        Tue, 08 Dec 2026 04:58:40 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:40 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 14/14] pNFS: answer a file recall with NFS4ERR_DELAY while I/O drains
Date: Tue,  8 Dec 2026 07:58:22 -0500
Message-ID: <b34e2e70ad0cd493b26dad394e1f3710c9fb50db.1796732785.git.bcodding@hammerspace.com>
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
index 694e08e4a447..d537138c1492 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -2887,6 +2887,41 @@ pnfs_mark_matching_lsegs_return(struct pnfs_layout_hdr *lo,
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

