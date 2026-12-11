Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024403;
	b=jdxkKigfbRSgcvKYFSo4eAqCpOwzI6/rZPkm7qJRobvIEfz6gZ+TY1Was72cyz+uOebu
	 zKh4C4HgypmBQ/jzUM7oYnOBh7pTF2dKWvEPY+v5RUk7OLhyBR8R+eVx0e1tkq5XtOxrN
	 aE/cHUr5gpUaqC5kE95u7eN0F4Y2Qa8kXV6BX9eeiu+z1xsqI1UbANnB050l/PlCV51ai
	 hlNuWCLMHFLEIaAhCVDCDK9pcF/68VdoCSFdzYdCxH1t2GiEwWo/1szFJn6VsXZ/LzqgY
	 MmL76th8H1xhYjqDoB6tKm/CNhBcXoAPasMPQvpVLOY/Y7Eg1tbZVyFe/bSYmLm8YZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
	b=eAHZXO/wZqBPtVwhSuiZyxdAuDoctSwDUEPCQ1EKUfF/pJ851qECI2G98zlPSZXB885Y
	 tnA75SXZho3uItjkuB4qK9K6WL/77wJJCsetWVvu0D5Wc1b5++QQYTjpYkYo5ENyRsNPb
	 5PWCRn59uQXDjPh9+2+fx5/dQ96PRJi/yWO2QVhWgZcO3PeSPgvVB5RYDxn1xzS5c4UFQ
	 zv+awPuseQ/42jn9fHLjH4oI5wQQwYgLXIJ8fMdK5ndjpISMsVJ9zRKJOuaE5/x9Nxh24
	 RZuNHZPwcu9eXJMDefdRvPQFEQj8OKa00pqB0e1yMN9eGTGg95D1TsjjiBo/uEmNtjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=hHe0zhnA;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCA5606A31D
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 21:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=hHe0zhnA
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so612136a91.2
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 13:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797024401; x=1797629201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
        b=hHe0zhnAAFJd41BjttgMwrPr1ZVfS3rahulS1cWbXD5WTBXDNTQa0xoJPq8emZuPQ+
         Rsyz+8mcmi/XFwQxmNP6JRscsDSwpsluo2gXZA8uZ0ikJ0UYmEX28OvIidw2D+P5cPAE
         VZsV9ykdqLIx7IxK6dgByaXZkftbdcMSSjWn5MPOuak6CCle4dqgNwGV1uIAVlu3slfZ
         PktBG5QOz0i8ZSq81/PKFk/r4Z0gh/+bCwGHKczo8/iXA4otznULkrXVKmF1l4amJ5nD
         tMbrnRU/+lGPsuTL/siFP5nd7GIi52XCtSmvDgNXod2UfBz17kXdGYehEUnD/3Dwr9G3
         RBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024401; x=1797629201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKKnebbzNiwzjkQOutojYc91v3dFyGFafFmixHe7C60=;
        b=RMdqpUjaODdTtLUom2YhbLZQAvh5gDXW28haXShkS+yPM4dIpoPGx2lMJoD4Y0RAzJ
         +ihjyHTEm+hE+gbmGV09CApA8eoef1bX8d0xQuiYj4TEeHzSwbmMQgpq4yL3k8pPw7M+
         yKtrTyuPxTwL6VToND5epoXxJAHErMfa1iM5azjqyCP86mNnROubVq3otnl6mSvv3unc
         vEZtVZtA8/7Vs+kGodqHHudXjfTzWLDE5QsIPgnwlnClnEK3mQtGff7jnGI6ltGb96tE
         2upIrGjLq6W7wnMmUIEEwu9sgr2cxQ49guj35oe2CB8nzWMB0W0znQCRd/iL4kYUZhIW
         3VgQ==
X-Gm-Message-State: AB4q+uGb6fwO6rKOGhbhjulMarAN6GU3pulU1kaXloUpU2+/hIn3NzFw
	3bgLA3KPgHW7mPWdFML5OGt1692l354L2Sa4u2xv1talcFGNvRzOgtoGd73+PpjgatrduHV5OW4
	6Iar7Ig7L6QMJYXh3bmRNM8oLnl5GjUjjwL5j
X-Gm-Gg: AZFdTZc7cQakviJ5CO5HPXykLiCCsbyJR9CRvZC81pksp7tMBoEtadaBb2hs7eRY0EB
	EglfkPn23stFYtfS/7rxAYtCRk25zjojvNoEZ9/6WB87BxUAZMSNA7ydRiX7YU0cl0MtJtZR1gt
	d9ZTXzSu4s29buk5R4MMlarbHo7llUoADleo6G2k88O4IJUJekAIpcgOw+ghRXSxOlzoG/Ifk+M
	QTzo+e6sKsMz5gioQyBOxCtJGor+9wWOJzcwLfW/DregcQn+7xZRA0EFJdtXx+tWfYaE15zGjty
	+FnIWcwo/sU7HtT0m4ByM+JFoDskMs1Mu41JuakGJpkxgj4AaOOQsslWn6y9AIqFWUiK1nh1Tr2
	m9uO62mr8AkDwEHQWKXilDNUIgU3C6HswU9JFBNQ=
X-Received: by 2002:a17:90b:568d:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b8ba1c73b5mr2751001a91.4.1797024401326;
        Fri, 11 Dec 2026 13:26:41 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bea51bd9sm1567787a91.0.2026.12.11.13.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:26:41 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 845373414C5;
	Fri, 11 Dec 2026 13:26:40 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Eric Badger <ebadger@everpuredata.com>,
	Jon Curley <jcurley@everpuredata.com>,
	Shiva Lingappa <slingappa@everpuredata.com>,
	Tim Menninger <tmenninger@everpuredata.com>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: count write congestion in pages, not folios
Date: Fri, 11 Dec 2026 21:26:33 +0000
Message-ID: <20261211212633.859216-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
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

nfs_folio_set_writeback() and nfs_folio_end_writeback() account
writeback in folios, but the congestion thresholds are expressed in base
pages. Since the introduction of large folio support, this undercounts
the number of pages under writeback, delaying congestion control.

Account folio_nr_pages() instead of counting each folio as a single
page.

Fixes: 49b29a573da8 ("nfs: add support for large folios")
Cc: stable@vger.kernel.org
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
 fs/nfs/write.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 0b42d31f7a75..a8d5a657fab4 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -288,16 +288,18 @@ static void nfs_folio_set_writeback(struct folio *folio)
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
 
 	folio_start_writeback(folio);
-	if (atomic_long_inc_return(&nfss->writeback) > NFS_CONGESTION_ON_THRESH)
+	if (atomic_long_add_return(folio_nr_pages(folio), &nfss->writeback) >
+	    NFS_CONGESTION_ON_THRESH)
 		nfss->write_congested = 1;
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long nr_pages = folio_nr_pages(folio);
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_dec_return(&nfss->writeback) <
+	if (atomic_long_sub_return(nr_pages, &nfss->writeback) <
 	    NFS_CONGESTION_OFF_THRESH) {
 		nfss->write_congested = 0;
 		wake_up_all(&nfss->write_congestion_wait);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

