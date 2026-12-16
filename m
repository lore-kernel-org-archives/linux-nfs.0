Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434343;
	b=ogC+lAEnh/1Cu8lQSmNsv4+osZgDB9XJXR2JbVAiB64ghDHR6mTl/wiAUDSmzzTr13QK
	 kHUCQBuyrQ6GwEFMer1ZT8/Z+J1HHGMi6YRiJK8WOV3q/vspv4hSDGodUnakmD60DgYjt
	 8x2nzVjdz9WJ1hCDbuWgXw7LwEe3fSz35OTPqO6ip2ofH3QhHFSo5hg7CLBLTBkaUULga
	 KHZpJiElSmfIz2RlAG8inebwObZ8vQisUdeUxTtyF8YCItH8HBYqsf0fqdSJT3STav2u0
	 H3xwAafMLr7PaH0ADnpmEOlVG+VLbrYfgijA8iiO5CuncVkkBaSz++VZzS1JZ9mfgag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
	b=m/B1npdW+b4mhkAKV7kWvlB0c7V9eZYfWjfBMefDXnpWO5f9Fj38AKZL8/x1CAT76x8W
	 ZABHdZryWc8j44hbIbBlaPBhF5WSY/EovzrZSeSmYt2fGQokJD+eqJBe6T5YjP9NFFFWT
	 kHNxO/DGF7l3Q8W7suRGyvW6B3ZjFnH3AufyQLBqObEG3YtGfl3lXpos/Mbi7hZYHPbC+
	 ga+8GZ9wODTjn6k5CavNQ00XRl6jWYCp2Y62CgDaQv18w5NMZ6+scY6RW8bIzoacQjW1j
	 rTd+H5pCKVV1Anbsx8yNZePrOEBV0TAZ4Zsvf3x8EFS6mNNkTHowncJ1KRBhQxglrFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C8eITkJD;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748C3606A32F
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C8eITkJD
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2f2edb19so196593885a.0
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434342; x=1798039142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
        b=C8eITkJDj0nwthNJLNDhMvQJlIfAE0waWs2eVZiRWKhNYKORwduI24wz26dbVgiURE
         B4uJfPV3uLsZIJT3bv/DkD2NpqeDKcI2+8UZ8HhISSX2/elqhG8HUgH0KWNoypJiMdNr
         0j9iyumh1ZSfa5Z1Q1kSchBcRTNs8B/tFpcvP1Nhd/NKVecdBSHYorUr8GD1ozD8oq1q
         NdZvqPxCdOooZ6V+65Lz2aTIkhfVx6wfmULK1AOhHXSy/19VMKoQBhi8AgZHOtzdJqOj
         Ic1GH+PMqHN0xAjxJEX5AdZ/e7ycK/goaUW1SydhKra2zDTR4Wt+iTHnHfwmnfxJJCqQ
         U/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434342; x=1798039142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3JUuFYGV5ce3WamBzgh/f/ogMfKuv5mNj5mv0DutjY=;
        b=zKOTWZYxf45sS8HAI4zTT/7cxCPeRxXMTbPKQoKV4K5eTnMqL/18UxabHiEFifBxRd
         w8q3fTl+QOIS338f9Kpsr8F8y5oLTolEzdv2cz4CJ7ivAvL3OSAnMWWAomlkXCxVTlWX
         50iRHHkVSMWqgZpu35FM9tpcPAS7Ot1GaS8GehL2OnDABMGXx+1hyerRkwxjmR1+UQMd
         TRP9B6ZOMYfDnnMjbJYpTKC90lqVGRBgVSrCQ48jHcBnkyoPgCE8in6zU56/BHDgkYKA
         k9vUGolbnKsKQIOuo6AdqF6eGb+lpwSOcc5pS0vmdiHt27Uw1Ag1pnXRPVuHTiC78iJr
         TkMQ==
X-Forwarded-Encrypted: i=1; AL+hErHhKH/CQYHYvqmbB3JtT+79kJAPxKnXWfiY9iTq+XHIJ1adOslrErzGySzryCcKPaMyfqcT2oDJiew=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhl4N9Gsty+tuKnJpxtN5jhyfS94oRp6cSJOXJ+2WuXO3KTe4g
	bDTrEayLryDlYkkwb/JsLOC8klybqGP4klGLKdm4kQx+12bjrOzZ9nwIRDKDZJSDrL0=
X-Gm-Gg: AZFdTZd1jBIndYFQ4q7sIoxJjnwow1j8ZeD6qPkPaJ++VHDVwqeOePl3FICu4cgSu6w
	bkOjS1l1hcMmdSOGIoeT4kG0zKvQLKkiBckBRrUaNN/71OUcrSoayDmZWKEHse8UCE/4jMuWsZx
	YB4N1/gQK9AKQ+AcUVoPyD6RrihBddkZCkDZxuXaNcsJR/DiRVa231Rl2aOIBum6t+1uxD+3DfU
	L2cZirFEdTwzzp6A3K+EvrI3rvtKRtszdx+hhlCtvgcV4NSGRtIecipAZgXkEACagTT0upuv48H
	m7YoYldZPMLOsZ32kcu32H+8INE3JdWAy/sYAw3YytLJN+LoYzecrqWFeHuUW1JVXGo1bmJFdY7
	MZJqmES0EncnL+YGlpjjXiSi5hE5JlZERq6hcV6qe1rUJbAx71uX92kO0V+EDBUbbDWvOGzq2hq
	SEFIzPQPNXbZV0LTnuUpR1iESep0uV3cKYY9OIUu7w/+ZwHseSzl72cfiJyrbDqgz9Mqw3BvQFD
	76CJr7yKtomp8bOGQZbiFcdG4Q6yQeN7a2sAlOZi6EYU7vilJ8z1JfEysCJMkAGhZL62Sjg5odI
	L6NrRz/A+BjDj5TyE0LmcZLE6OH+hP9iOH46dOmWqsERSOJyn33qxPet94pz3SkmiEZdXCMW2+M
	r8VjdWYHXRoLpE0VgYOcNtSE=
X-Received: by 2002:a05:620a:a802:b0:94d:1827:bf88 with SMTP id af79cd13be357-94d48d721d9mr417256285a.36.1797434342351;
        Wed, 16 Dec 2026 07:19:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm198548885a.18.2026.12.16.07.19.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Advance flush_time and purge the file cache on netlink flush
Date: Wed, 16 Dec 2026 10:19:01 -0500
Message-ID: <20261216151901.83988-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nfsd_nl_cache_flush_doit() purges the export caches with cache_purge()
but doesn't advance their flush_time, which nfsd4_encode_fattr4_change()
reads for a V4ROOT export. An expkey flush also leaves the nfsd file
cache populated. Advance flush_time for each selected cache as
write_flush() does, and call nfsd_file_cache_purge() on an expkey flush.
This makes a netlink flush do what a write to the procfs flush file
does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 70b7e3526c53 ("nfsd: add NFSD_CMD_CACHE_FLUSH netlink command")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 (arm64 QEMU, KASAN): a mask 3 netlink
flush advanced both clocks and emptied the file cache only with the fix.

A reproducer is available on request.

 fs/nfsd/nfsctl.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8..e2077966152a 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -2508,6 +2508,18 @@ int nfsd_nl_pool_mode_get_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static void nfsd_flush_cache(struct cache_detail *cd)
+{
+	time64_t now = seconds_since_boot();
+
+	if (cd->flush_time >= now)
+		cd->flush_time++;
+	else
+		cd->flush_time = now;
+	cd->nextcheck = now;
+	cache_purge(cd);
+}
+
 /**
  * nfsd_nl_cache_flush_doit - flush nfsd caches via netlink
  * @skb: reply buffer
@@ -2532,11 +2544,13 @@ int nfsd_nl_cache_flush_doit(struct sk_buff *skb, struct genl_info *info)
 
 	if ((mask & NFSD_CACHE_TYPE_SVC_EXPORT) &&
 	    nn->svc_export_cache)
-		cache_purge(nn->svc_export_cache);
+		nfsd_flush_cache(nn->svc_export_cache);
 
 	if ((mask & NFSD_CACHE_TYPE_EXPKEY) &&
-	    nn->svc_expkey_cache)
-		cache_purge(nn->svc_expkey_cache);
+	    nn->svc_expkey_cache) {
+		nfsd_flush_cache(nn->svc_expkey_cache);
+		nfsd_file_cache_purge(net);
+	}
 
 	mutex_unlock(&nn->nfsd_mutex);
 
-- 
2.53.0

