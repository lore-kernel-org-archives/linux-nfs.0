Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734711;
	b=Ce6Cx8WbR4K0QpXXPCJuonvEoqQITOflvGuIdnHoOXi0zgPBidxpS+VtgFGKPmgDfFWa
	 PpV+ZA8WU48Y++K7zQ9ogFrOITM//vARUYC4RfvpuRmguDzylYAugXSobT1xL2IPt7xtL
	 Y7ji/+e00BxTrza2FpMZ73ZAyiPqEgeQaW+PGG6fjUwnpNhXkPDgSsXD1/m6npGju8faB
	 nzD3PIc9T3pFY5IuS5RbRit4/bwOaWHrMpDqwjmpbppnvdo/x5lW3VuQJ+0ZdF66xoLmz
	 rlgGHe8A3vybGPR4GTiBEst5esjLIX9eWnazOXmdZk3FTMQw8ZMFy5nEGKX6Lg7KzPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
	b=4YnsuwWByqwqnZ/Wg0C0pvQJxBzUwaDwCPr7FVjNRqVyM4cbsBt9qyOFMVye68assGJI
	 JLMMp0U5KKzyEAwJdMaVQmLQTMfBGENhStpSG3BF9pqbTU3ZuC6zZ1XVHQ50uB7wUbtFY
	 FudCEJZSN6pjvXfxVwa5DeMfJkYwHAlXsZqmNdP4GfSTU8Z6DZRqB6BT/bmPaAGOQoH0t
	 5yUObx2sG/wOzQilsybKxRDKDGMO3U9tZpHUiCZxm6z+4yM6LE1idPJYfI9lHYzUWgYz4
	 MvRT2s+sqaIviMtJXZ+UXPWX7neMC0PoynhFtV/NJ99G38ylZzcCRAjGQ5b3i8XflYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=i2wYxTU1;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C05606A330
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=i2wYxTU1
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-84a248254f4so2559668a34.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734710; x=1797339510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
        b=i2wYxTU1HhU2v2AhLdYo9bXRdMh2sDRqOBH5lN+x7NIJLpHHYpLn/yAoFA8GK4v+MM
         0iZAzMRrLz03AaKYKsUrNh2iPQg2hpSumM32HrbDvGcGV2s/Nz9DlyRs8JdmWsBDsVPE
         3559YHLqXzIMVfuxzQcZwCmhOp4ScaScTl0pckfJAjhZIPQxKg8oS0tqxQ78MKpQYHuo
         Kkn4c+wVj8ykQJZ9XsoWs1mhXCeBqbfk82QHe8jIFPKocQx8S/WectwWw3yncqeCtNcW
         MhhxqVIfVJeApgRsL91yKVDywh20TLGWfKHyzctg7sdJ2ffgImaaDhKe5U8ZGq+CZ8+S
         +XxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734710; x=1797339510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fD9QrKKYovPRK42OjygpcZa6fBUySNYUDj9poT9UiM=;
        b=vF5esLqAxF4XY8N9H6k9q3diE+PWa7uyzQdZUeLMIDSNPBdV9KzAMSn1qKmS4YC5al
         U33cwewdOWSkdGSAntErSHX5SFol77b6H5kk6w4ZlVnICxNQpTZ2ISnEGgg7UZG9RoSd
         c3tjGznQCqJ3bo1xx0RAbDUoPYevWgNJ5z90BCZzTLXyiRzzAgiwHjgKrTuDchKMasHM
         HpLYsf81ZLzzFCDNncoTrZNz/EOVXu8/QDcdtEEpPlodzSeWrOFYCoXlC/lPB8WJIaq/
         5pefTPIFbKkS+m0dM1rVXj1e0uhCfk9d+HNkWZxcTKjUMRJaaJueZ/jnAPgsSpf1fryv
         BucQ==
X-Forwarded-Encrypted: i=1; AL+hErFrNWHE3gtJy62cfqV7c6EwxK78x35P7HaWxPzHvJhAGuiVeTQz9/OP4byV3TeCIx+SOlv3JP8bZi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+syglid7Av958LWSl1/9bSmFE+fGkclClHpE6Lxes7x1jZ0hoJ
	HwDjGxJjPo4JtA4YKvEmd3dPoGEB45cNdXDCyQQZrnV0HQ8yERHbJBhxu5AguZQx+fu34as9mK3
	Ms+AV
X-Gm-Gg: AZFdTZfdhoWhMmtIj4fxplOAHbUiiWutLLBIomtnhi1jp8G5J1rDbZq16nGCk8pEDMV
	crwGzKLRbDnhJvkSLLFj/alNCFIhsIwTS9JcUx3oVtlwPYRgKssEAi63U0R0ZpESgRXo2L7iRo9
	qa9GmTuIlER2AaR4Vc0LAc7WBMVndNBn4ftv6vGsiEZnM3/2ZKhTi4YCtpgX3X+DO+AnesaDBd1
	XJR3L4tcldoeLJRhJvCYa9vqbt/Ot9cSuJm1L47W8bMJlpFEGsPN3B37k2mQRm15ws579KRpQ3c
	Kd3AOtGUWBzfiCxxGG0cIgePZcLpIaMJ4sFk3Mna8YEzJvhgk+7bKtjDsg+91DAaaPzdAi8gYAp
	fMvLIS3azViF1LYiFtaqRDF8sAwcOYWeQ1MNY3BW8QFVD+Rf+g2iJ5ezVkWzMmJwf2nxmYI+0iH
	vUVC8Yr7uWYSJDypNO3MB9beVkeIsOBc8hX0d9PQdTXwS122+m9i5uV1owIffPsYjVQ6OCsb/23
	FFB2YBxLK1y0Rd/LqQ+PN7jEUjX6M8X0f/iCFSA87lyhNdpWplJKY4RSjpuppd1DBtec6rObNO5
	sy4gm5OLIE6RugnRjWcahC4DOa9XFzv6WDImYGSPmSYtxHjqUvqGefPdV2/QYuFchejFWuOEiGi
	DNcOCJ2scEA6Isy7xTw==
X-Received: by 2002:a05:6830:918:b0:844:ec25:c7f2 with SMTP id 46e09a7af769-863f89bf521mr15975060a34.13.1796734709739;
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 04/14] NFS: report the error when an O_DIRECT read's requests are never sent
Date: Tue,  8 Dec 2026 07:58:12 -0500
Message-ID: <f371c48f1d65259c7f7325c40c5ea9fc002c4cc4.1796732784.git.bcodding@hammerspace.com>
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

When a pageio descriptor fails with requests still queued, error cleanup
releases them.  For an O_DIRECT read nothing records that, so if none of
the read was sent, the read returns zero and the caller takes it for end
of file.

Record the descriptor's error in the nfs_direct_req, and end the read's
count at the first request dropped.  Most often the requests dropped are
the last ones of the read, but a pNFS read that is resent after an error
can drop requests from the middle, and the completion of a later part
would count over them.  A read that got data before the first dropped
request returns it as a short read, and a read that got none returns the
error.

Fixes: c18b96a1b862 ("nfs: clean up rest of reqs when failing to add one")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index c771bb1b0730..77df7e3b8224 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -333,6 +333,14 @@ static void nfs_direct_read_completion(struct nfs_pgio_header *hdr)
 static void nfs_read_sync_pgio_error(struct list_head *head, int error,
 				     struct nfs_direct_req *dreq)
 {
+	struct nfs_page *req;
+
+	spin_lock(&dreq->lock);
+	list_for_each_entry(req, head, wb_list)
+		nfs_direct_truncate_request(dreq, req);
+	if (!list_empty(head) && !dreq->error)
+		dreq->error = error;
+	spin_unlock(&dreq->lock);
 	nfs_release_request_list(head);
 }
 
-- 
2.53.0

