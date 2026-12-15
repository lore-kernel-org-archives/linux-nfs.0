Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327271;
	b=ChOppSMvv2vNjROYN2nhK8w6MZXw9WoNKpAMSGA+qD5wTvy/fb5As2zjyZNqTCJtLmY2
	 2lmXG5lYkKQco8JQBCRLnWhOrzddIswCjPYvnU7WkV9dfD39QPXf3eCULYctsm6BvO6eb
	 wGZcv6Ar5xTsYt1C4oHn6TDS2I//Y+KX7vRXCHLJlMA4DYWVPI8xxEbrttYLvi9fWQn5C
	 5x7QHzzgMw/3kz6PSze25Rk6UoSDhZXe6SN3xu+AsHdknSDDvNgmfpyaOXAYFaRK1Ls4+
	 dMs5tRbLvD2diBJbO2vLlk/VvRAybrHkcafZu331fmnn9FLyMIzIpl1L6RWfR+htSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327271;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=aTChMXzqNMUD4jM/8vwOn0V7PEU859rNNA9865usao8=;
	b=DzZwf5ua8R1D6UdvVzWP7JvpXtYjIi1+u7YBnZwhBKyn1i833LvWNOEBmpVdbwO++97s
	 d0VsT9EtuW8/L6XkcUKbkVb2Z9SwdmE1EQHjERfB4asWG61UwhMZlVGIQ5CH6lArxspGP
	 70OxeE7xEG1B3AKcbnTxFfLU4WJRP/LSHMgi34R1GJSObLv/6zEMpUfeJ5ACfkig6lD9p
	 QBklJn+hZ20m3qe0mUy0fgXvEoS/B7XVu4b1Ul7mTQJgLNQIAbISbnIDlq6FUD+Ertgxt
	 62+Sz2dztM5HzfSau6KNhlGdtJWk4aOYXE//E3jKK97Nbbp2gGxDaTut4ely7NGX2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Z39mxSdo;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713EE606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Z39mxSdo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327227;
	bh=aTChMXzqNMUD4jM/8vwOn0V7PEU859rNNA9865usao8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Z39mxSdoljXZNWAWvMxJ5UBZGOt21LG58c45glQDxVg/wP6hPifwAIeUysWwzDcEd
	 xeUUoRZpTSN/bOflz2APdS/1oaP0PPEYKxKsrcZeOEP7a6Ba2EfIl5XbjUof0SxOHI
	 ylWQU+CkyjdsVipj21lOilvIvXgzJCQ70KRU5NpQLa5OVvwNfmnXdbAFm/JCNqEcRQ
	 YCTCmRIckQ2aBjBHEx+Tk8Ug8n5Jhj1L9cAYO8/lE2xgefi49sduNk7JyiOukA+TWL
	 byKgOVBy2ML1JETV8wuG+BaS+7SjrkVgf/U4n7lASgU8INEBANx1R7fV0HUhwlNn8m
	 b1lRq8L9OLLZA==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id 163EB5FF57;
	Tue, 15 Dec 2026 10:33:47 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Date: Tue, 15 Dec 2026 10:33:20 +0100
Subject: [PATCH nfs-utils 5/5] statd: Remove unused variable.
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-2k38-on-32-bit-v1-5-5291812d18d2@emlix.com>
References: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
In-Reply-To: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

Signed-off-by: Andreas Fried <afried@emlix.com>
---
 utils/statd/rmtcall.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/utils/statd/rmtcall.c b/utils/statd/rmtcall.c
index 5b261480..e6195b61 100644
--- a/utils/statd/rmtcall.c
+++ b/utils/statd/rmtcall.c
@@ -263,9 +263,8 @@ int
 process_notify_list(void)
 {
 	notify_list	*entry;
-	time_t		now;
 
-	while ((entry = notify) != NULL && NL_WHEN(entry) < time(&now)) {
+	while ((entry = notify) != NULL && NL_WHEN(entry) < time(NULL)) {
 		if (process_entry(entry)) {
 			NL_WHEN(entry) = time(NULL) + NOTIFY_TIMEOUT;
 			nlist_remove(&notify, entry);

-- 
2.43.0

