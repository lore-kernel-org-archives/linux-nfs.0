Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618488;
	b=RqxkwjrjpAkeLgvpB1zJlcpgSVmdq9vXh8OHYtZrHVr9U4kNTVTorOf3Bt2Tiqu4znxf
	 XAFn+AC4KfXwTar1OLtzauCbR13tg9WiTTMBT1X0BLVRKD825NxEJO6UsVXcx3uDSvVZl
	 9BoE+mjD10FEq1jw4kz2hI7SEK8H41Xx8rTehVqJNPvj8aDwwCN3J6I27IVnaLhE7oiI4
	 6egCKkr0PJWaUe41812MNR15gvZzYZszE8vprWc/iRUVIIVSTC8vzENRyCk5TmkDDwNbQ
	 aNUqEWY4Bk/iE9kYKCEtp01jkiLsakkujys6qVnOW6yNRamqVJeunlz59A3rni7W5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
	b=ERzYkA0zfMfKkNXyy7LasjrTzXiVZOXYBQbb0dawrQffuMY2iYbjyAg8+DsXHcb2keSs
	 8v96eKwEot3STFSuOTJm6M+0MXrk2ZkAKM7y3XdPr76OqNsv2uAxSFW2QpR1mLSZClEay
	 4lFmXBqidQ840g6ThaNXK1SrN5erNk8nXAziNbystHnnKlURcsW/Yv3WycpmQ7TA+/HGE
	 jP59KKAT42VPn2t1qpRC9um3SC5/eMaVqSYPHljCEESjgxYjZOXai+bvAPsIxmlZ4JU8u
	 rYF2539W5Qo2SWJ5w+gGpf2sN4tLojAr0Iz6xTDeFI/zt9YESu0YNxntFyRH+aa29ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwtNN4Q1;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB153606A688
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 18:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB153606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nwtNN4Q1
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-943e8d35f74so239888885a.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618487; x=1798223287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
        b=nwtNN4Q1pk2bn1jum0pBaeYJQOxFxAcS90q786LY32OFC91DDgQ8DosygNRd8UvKUe
         mznX8C26V0y4W9ZN+TYEjHsTOre+kWeSQ3DYJV0vRpJFF+o2aDP1Up3SC1+Frj7FThBI
         GnirE7KlRk54hmVQqSVdSO3QmyneKDQT1c1N2Rg+yWhLLnbJQ11EKc3Ua+nKN0W8sgPU
         51XuviaSQvbG7MYUMJvMCUu7cY/kO1aFoh5bN7zrgAhqteH2N9srVirfGYWt8b1G+rqU
         8edOAJoPrAcSYs4OVtVpQaCtLFfe8KgTYsWM+y+xiCOdQHhAbZgMu7ZRsFilEFdNW0nL
         0FMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618487; x=1798223287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of5sJKyAKdiVcdw/588mX1O1Txu9xMacJpcs39m5a10=;
        b=fgpK50W0E5rzB8PGchXt1Ktogw7iEXgIhlyysNxX0r25VCBsW3064nLm7dU/WWXqJb
         1oValZPx9jyDCEIu+caW9TfaKn1q2vS+SNPUrZGHCnFQ+dSIdSHHMqzfqzxIYN66z5BG
         ZGzDZX3OokVaEsjbHh0V2Mwv9Dj2ZQ2fXdpAWKcnAUE2XK/rno1O9DyW4tyLwAQpMNpk
         aoXbGQGZRVgaI4P9WUZcY8W+8JgQ1JZJ9/juv7rT8wHlckAQy5KHjAFLHSwa86yzdzwO
         2pQpi0oKMh51V6aF8hqBz51aWK8WJAS2Yf2p/Hnm0dd67myVKuUiekD5C80g/OhFIyYR
         GaFQ==
X-Forwarded-Encrypted: i=1; AL+hErGrl68Y9BmkcaewJdxURsNaYc+WCvqh4jgVJ95AoNB/zLsvXKUcL3xlfvi4m72XkOJ8vD46jEFVlv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHljFkpmc+6YUbjKRPkvXvq9EVDONJiLyW3H8Tf6dw5EEmRyPL+
	aBzHTvFiK5Mshbd+sTL8nkFR+YcWr2yZf3UHaZ1GTCdLztfq/iom4XRf3Bl3nR5Pshw=
X-Gm-Gg: AZFdTZd6y8b5EkiM7OGdMXQYd8Etpg753zDn7/GL1c6JsyNKarFAfZ9crWOn67V124O
	M/rI0qtxWexZSvcPGjrKfGm7XaevUyBqcb7guFotaQyppMmuitOMTdT7wwPFEtO6etVsNLdFWvR
	pdQExWQhnvEbyryYtX7EbFmTOnTMATPNpLGI7zjoPvfsFsgpefofikIJGWp5dEXjWs9U2umfRtZ
	XsuvSWGnNExRbdXyoNikNoPk7FpSumdwYQwRLfeBG0zIIOE14CRtwDvFrvPTSrY8Sb8NMuasce6
	FK1cvUjXVbhXMlXKWrFsQsSBOJkB9IbxSgDWp4y/c9VWK1o9KTlt8S1yuZfnw6jwSRiJNEmkRgb
	BcYnbO4FO46bI+tnE5CVRRIzNtlqYy6XsAePhx+7/wA+XKKAN+hkg+uJz2MFTR41zrRxImWUqhd
	77dSQCpoCtH3C9zBkFZRw1fMwJdaYOFsJIMqcBWMT5Eq+E3P2aR+wmeHGFJlYvxlFmX4GKFakti
	YYzkh7HHA5ULP/EbG7gyzQrtCPcWsfipUi4KgOk48cS2CC92Gaw06E9R76YgEYYqJGdMcXZ+9kQ
	fB8PnpUaFj9vwdxPv4jJMCmxrPHkCE/36vamlRGRi2MjUR8GzBLNnrBRMLwwYPsFHb36dyeFDyW
	K5a7HUDM0aEOAlgO78bMTxjFz
X-Received: by 2002:a05:620a:199e:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-9504d8f8568mr567702285a.17.1797618486752;
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm703375285a.43.2026.12.18.10.28.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] NFSD: Advance flush_time and purge the file cache on netlink flush
Date: Fri, 18 Dec 2026 13:28:05 -0500
Message-ID: <20261218182805.61393-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218182805.61393-1-bugs@stellman-greene.com>
References: <20261218182805.61393-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nfsd_nl_cache_flush_doit() doesn't advance flush_time, which
nfsd4_encode_fattr4_change() reads for a V4ROOT export, and an expkey
flush leaves cached files open. Call cache_flush_and_purge(), and purge
the file cache after dropping nfsd_mutex. A netlink expkey flush then
closes cached files, as a procfs flush does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: 70b7e3526c53 ("nfsd: add NFSD_CMD_CACHE_FLUSH netlink command")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
 fs/nfsd/nfsctl.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8..10671e57bd18 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2523,6 +2523,7 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct net *net = genl_info_net(info);
 	struct nfsd_net *nn = net_generic(net, nfsd_net_id);
+	bool purge_file_cache = false;
 	u32 mask = ~0U;
 
 	if (info->attrs[NFSD_A_CACHE_FLUSH_MASK])
@@ -2532,13 +2533,17 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 
 	if ((mask & NFSD_CACHE_TYPE_SVC_EXPORT) &&
 	    nn->svc_export_cache)
-		cache_purge(nn->svc_export_cache);
+		cache_flush_and_purge(nn->svc_export_cache);
 
 	if ((mask & NFSD_CACHE_TYPE_EXPKEY) &&
-	    nn->svc_expkey_cache)
-		cache_purge(nn->svc_expkey_cache);
+	    nn->svc_expkey_cache) {
+		cache_flush_and_purge(nn->svc_expkey_cache);
+		purge_file_cache = true;
+	}
 
 	mutex_unlock(&nn->nfsd_mutex);
+	if (purge_file_cache)
+		nfsd_file_cache_purge(net);
 
 	return 0;
 }
-- 
2.53.0

