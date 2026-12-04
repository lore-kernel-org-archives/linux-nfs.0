Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406135;
	b=hVaMnv60eRGyf9PXBpU4jIa1K1hX0DRR8V5eHvPrDRIEwGAy0NspX4a607bAqrIX8Erm
	 PWzEh1Gm3FjTeQT+ZLi46QCybB8ZBbKJ2qXEBuxRirutsLJOdBpTl8K0M4J//DcuI/krc
	 Ns9V6EiNZW+OqBI4DiW/8p1D5ph6qGLJd6clMuNbpX70AcDtaj0M/XF9DYQOd6RckmEIV
	 GxW/XquDMke7uWrHFKHMlraLCBk3wt+n5A3jUE+dbA/D/ta/I3p5MmPelSCXdrbh6sTXp
	 AgFyRFAsrMfXN//n3W1FD3GrPlGv5FmM18a5nsl/jlI1Ut/0Bcpcr1TAv8Vl9zES+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kYn3OxMXqal2MvIB9Kak1uoQek+sEBTY7vY1lXx6w2Q=;
	b=W2p4Kx6OTDPEY5qfX+1jo8Sn/5GjYn+XdBp3EfDeWvWmoiGd86HjZhf3Zcj17ptB0B8c
	 dhEkEYXuUBv8UPNgl4OMWUPHUr/wsENhGNOepFJjjeiisxRTb4HDXqDwk6oreYPyYoS4J
	 MrrXNXyKbzeGqVq5Ipg9622PqDwLdscclwxtThaFHE5D3kLVtJ2C4F9d3zE1GmkrWk0nn
	 zrdcefbdKVoac+44hHk6Fq+YBz4wzWfhQMQYofJ9W+Jb7LQ05VCQKfTuMfa8YtcwQkUDT
	 NtUEpKkTXwAL471VoraKFdeZJPZkUOWFvVq+2q6YduOI7zvZreAzhXQ9lYDeQC4fpSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Ptn20MxK;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466E6606A334
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466E6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Ptn20MxK
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b47eede22so718693eaf.2
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406134; x=1797010934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kYn3OxMXqal2MvIB9Kak1uoQek+sEBTY7vY1lXx6w2Q=;
        b=Ptn20MxKxADXqNCMQmfkIFp4vMajDfp/U72RBfSgeNy+hKFMY6p5DhJBXHRWNkfD5/
         OGqxwqlisHC2V2Gnt/viKfNGeywyFmHaF6pQPKSuDkc4zDsexB1Vpup8EzEIS5BAeim4
         CnRCFVnYjZ71KKCfOxo0klhsrExhrlogOtvUCMc+74TfO3XjEMdQxlgjKKIDCpiHFPDr
         Tib7EbAN2wEH3dlQ+JJ6X6I3wGIB14KincCsOB3/+TygDooU6KmsmXpuTpDh2WnKbw4U
         3Dma3M+Md5iI/HigJTjMF0d8m6H054RgQYX8fA/7uueZJ7dGsKPzO4PZiWfdn+NBfkEy
         /OAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406134; x=1797010934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kYn3OxMXqal2MvIB9Kak1uoQek+sEBTY7vY1lXx6w2Q=;
        b=Y9KvWS5KApS2kTqaxBKokMfnuL1fC3tyuQyjDWJ37CSC6DI8MgWbpt4aB6Kr7fSoju
         75By7svqvILwnngfQS49MUidY8A98DnK6xiV9Ol5KjsdSOTJv/vS9S0jnMHcwMIwYf+Q
         Uc6J/zC29O3bvWf/er9GQyk20+U26DzrID3Lj8ZqDS106XTAMhLI93bKqA+8L9YOVnXz
         +eXbVXOk6weP9PM/MBLtBEOfcgpOjPmdKkAjlJZOZJtq4TMNbcrMMhCgaryg8GQ0BpoA
         3tyfSzMTU3sp05KS/M5iT5b3L7jAyeYT5ZvbidQV5tUYXp4r16qD6xU29Ew2/TyjrWK5
         KjOQ==
X-Forwarded-Encrypted: i=1; AL+hErGrmt6HTZSGpysVaccjhobJCm0OZZe22TElItKHtTJuJE85yElsD0OZIrVtaAgB9f9nN2+Cz51t4W4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8CejJh7jsqHN7SYYwJioffU0zYY892MVX2P0Q3L7y7PsGv94q
	mgCZ8S5YC4cx5b3fojFBsogGV+5kiyaWIikn1VdE1Qm9X5VxYlRAk/Vi38FUrYIFAog=
X-Gm-Gg: AZFdTZeMoZ4cwRNadzjyuHSDqufQ1eHG920r5MU54o/JxYCzsMiO4VpzIbhYyy87YN5
	JnSebO88HeTadoDwgqja5sVNjyV9KEKqANagS8hz9YJaoTDZnqO2dOK4a+ILcJmtr122J4N21GQ
	cy1XlUggH2sZHEcoI9i/vYvvQSAoXs9oMp4Q5JEdmHzpolH+O0tDNeBbm9N0pzD56w+4MtxW/6E
	NbUarnxmN6mpVbr87y24VAdRUScv0O3iCjFIFy42hE6qWHOqBqdXjCP5/Ay06NUojErt5/iJ4CI
	lfN/w4qVjGAfeO09KcqliiI8WPDxaPpFYZru6VGAefEwmi5+vGN5MfsjW0QLX4IMf6l6e3o23f3
	0f+LA5Uipg4qP3KGFLtt8eskP2rtpbkPLOr4+mQZBQtykr8BU/Zo/1XNRTwkCfdGRHDNjbsyzrD
	u9QbmESylyycvLTny0klQvsPMlgLg4KjojpEPuNtUI6SqOQA+UBUq7IChJOlwhAbkOREnSfPKbq
	rN8WENO3Hx1g95RhDZOEG67a7ZsKYcXYA43KH/0RRY4AGQ6PvhTSuhs1D011YQdXYpbWSfrPUsT
	z9jEgZj9O7LqnRHfKNSIXzN6p4TDoSFKZK9h9NN2oUbFPRfDz5BLMo+nF1iCrOD8vhb+Jn2j
X-Received: by 2002:a05:6820:1c85:b0:70a:4053:52d5 with SMTP id 006d021491bc7-71bf1abc6f0mr2618569eaf.10.1796406133963;
        Fri, 04 Dec 2026 09:42:13 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:13 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 07/12] pNFS/flexfiles: look for a deviceid in the layout's segments
Date: Fri,  4 Dec 2026 12:41:58 -0500
Message-ID: <4473c98ff94c04d68e5f35ebef0ca8773ad574a0.1796405840.git.bcodding@hammerspace.com>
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

ff_layout_references_deviceid() walks the layout header's mirror list.  A
mirror stays on that list until the last segment that uses it is freed.
The next patch lets a segment stay allocated after it has left the layout
and been returned, and the recovery for a deleted deviceid would then
find a reference in a layout the server no longer counts it in.  If the
layout stateid is still good, that re-establishes the client ID.

Walk the segments on the layout and those waiting for their LAYOUTRETURN.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 28 ++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 7af1d0a94e64..f663dc026347 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -2707,19 +2707,35 @@ static void ff_layout_cancel_io(struct pnfs_layout_segment *lseg,
 	}
 }
 
-/* Called under @lo's inode i_lock. */
-static bool ff_layout_references_deviceid(struct pnfs_layout_hdr *lo,
-					  const struct nfs4_deviceid *id)
+static bool ff_lseg_references_deviceid(struct pnfs_layout_segment *lseg,
+					const struct nfs4_deviceid *id)
 {
-	struct nfs4_flexfile_layout *flo = FF_LAYOUT_FROM_HDR(lo);
 	struct nfs4_ff_layout_mirror *mirror;
-	u32 dss_id;
+	u32 idx, dss_id;
 
-	list_for_each_entry(mirror, &flo->mirrors, mirrors)
+	for (idx = 0; idx < FF_LAYOUT_MIRROR_COUNT(lseg); idx++) {
+		mirror = FF_LAYOUT_COMP(lseg, idx);
 		for (dss_id = 0; dss_id < mirror->dss_count; dss_id++)
 			if (memcmp(&mirror->dss[dss_id].devid, id,
 				   sizeof(*id)) == 0)
 				return true;
+	}
+	return false;
+}
+
+/* Called under @lo's inode i_lock. */
+static bool ff_layout_references_deviceid(struct pnfs_layout_hdr *lo,
+					  const struct nfs4_deviceid *id)
+{
+	struct pnfs_layout_segment *lseg;
+
+	list_for_each_entry(lseg, &lo->plh_segs, pls_list)
+		if (ff_lseg_references_deviceid(lseg, id))
+			return true;
+	/* The server has these until their LAYOUTRETURN is done */
+	list_for_each_entry(lseg, &lo->plh_return_segs, pls_list)
+		if (ff_lseg_references_deviceid(lseg, id))
+			return true;
 	return false;
 }
 
-- 
2.53.0

