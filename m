Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618487;
	b=bB8VNEOMHGcGcdScNy9ysMBQmQ8JfdLpKxaWfn9zTKgl0QBjAMnYsPOsXaOmfjl1eUbS
	 IKvAHz1R4OdZvKvctogs1iVuBwTu4uUFat9vRRrG+LYDUSidTdCsmGKSLYaUqNf5L3aR3
	 q7q5sNyV6wgLecx7+4HHAj/XtJ/PducYTsuBmz1KJ0rrtJMXZRLeLLRTNTUUtX3tUxk0j
	 W6in5ZQre5cL5g0oBwMO890FvQD9oYrXtRLSrRg2cTFO1CbGZ8QjdnGSXfRQ7QIIVmSNs
	 BfIGvsUwC2rBhW9SjKaWO38NR+hHOKp3dKGRt5HS+/LLeIBYuIWTn8fematp3fbIldQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
	b=rjwgrBn2bo4YURoHHOQDIG+wYDo9XASS7M6lo2UVo30rJ9DFcSBqi+QUhrIX5/gZxC/L
	 e54/X/nW6C/vAu1b6uDcK+YsQ4/89hRyXM1kJTAZIxP50Al62V7VQ4+v2VTXnJTEJ/iqw
	 iBj4dAhqBZ05HOUIt4Mmkwz+g/k4wDXthFlCxBIYI8hBysxD4ZAROtu2ViGyKTJ4NyPhC
	 YBeq9LBjgZrnUiurqsC7aX5+ZUOdwRsNxzlK+5O1FHOf/zk4Ijw0Sowp432YHjI0/hPsR
	 Jo4WCzUxGP3X7yyh9nEzAEA5ZUjqntCR7TEpDnamG4CkRjHmwsqMwmNpSqf+lhZPDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T312zSV2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BA5606A33C
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 18:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BA5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T312zSV2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-930c0f9c1b1so297308685a.1
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618486; x=1798223286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
        b=T312zSV2RX977KtNaIf1W1fkUHlyoPyAaaOpk5L2OKnmHz9mWAVnMFJnYgnkY0EEmB
         5yagPCi+N1p3UPXJELbKkT9R/Cp57hooudDNtG9VmsbSxhZP/CX9ThHd3coDuXsaYEfB
         tpJ0D6WshCfXmq+y4oxBSBnuVJIaaUt9YFPnfThsd7+2uHZkArmlc/bRXpf3xZz7PUE8
         t9393iqKJd1UUS+R97GZkVuhU9M8uS2D4zCksbDw2yzJtnj1MGD4OQBdejfDRwCKj72N
         u0rIItNVOEDq3lkmVjgcZKRt8NxdDrGv7n03AGZotHGjYuqa1Vecx8D878qvkTwgj5t9
         hQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618486; x=1798223286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
        b=Gs5Wobkm4Oav1jHHJSZ+oKjBsHU1soubRebs+lqDdZutS0B0OVNTkg4kNM+fNdOBg/
         5mfOptcHDTFZxZjb/NclAcYDsXJVc21uzi9tmiyVx5Xd0K8d6ckVuTG8pEQZZZeaw3gx
         Quzt8O/Onm9lYJPJ2S381hYogcAu+yFX4/gABYH8acmWh5uioBkc2KBxe5JJnPvj2ZWd
         U02X6DIL31+mKdazyhmXjdL0OTuMSK9L3pqK1mQq/4oZn1qmUmv9pxZ5DWDAWVjXPQUW
         UEqWr39n+46HNKGgK+HQ4AkVBr1IKe3N0PN+xv7c2ekOr2e8YvOacu7nxt04MqKBbzgZ
         BvCw==
X-Forwarded-Encrypted: i=1; AL+hErHXec/wxVa7EGWYvqg6kTcI/4UjbvGy5aYrveN94tQytzbNH9+vNJ7r1ZZEstv2NCLZUXqvJTclWyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUYwlNg9FWScjUXk0H0yg0QTuN6CJGPk7MXVsqiwpnTDNCnhnf
	7LTU/RjRfakVXY9clJVeefrOwcvOzXOtsdLdZJNGCZ2AZgCEolI29bmD2B0pzOgJQmk=
X-Gm-Gg: AZFdTZe3FXKOBTZhn1h8njIKTXO2f522+yGkC+NozIbxBejFQG0ieRkNJX1PXJqo0Bj
	MMdBvUjc66LPvErMOJT2Xfu2WwOR9wa5TeNNJKm/XklBoi+wHrbFBA4RpcIqPB2GYT8LiL5qOOy
	6pHe1bdcjtpBvd69uqXLwdQq2W+W7v5rjlX8XiuJEek/L5ORIEVEqQpZRYyx2N1ZRGsCscaMah+
	sR2pELQpZY/mHR+avaeGj2icqXTB97GcDRy39JwZD1uCrxtSOz+0JMw0qFyVoLQ0I0scKPoFKh1
	CoMeR2RLZq5tL4rcYppBD4dQD0wkosUIOYY4iwphIgdc3gWfLHKx0CPx+s63qAdUzR5CuoRyry2
	CFIIAA8SScX8FoEZ7q8zb4Zs8oJaNbVBotSWwBQ/Z4XfYB5ec3DHJvjyJNS/O279UU4YY/jyLYq
	0jgy1mJvSG4P6o02v80LGAHRYllRHPOx18l4ejjVzHmHS+hocRLSJEDlPDrlreJ6X2yN1U4d/E5
	vEQX/gbCXdksjQsNn0lgh3wT4oTueBWVjuCxZOmwfiAA/6XZg4Pr8n8hkj62WrxMjqg48t/f0HE
	m/jflN34/qQo5PGR1bUo+86+5HeGQC8I9qzh3fv+qRaMZzBu9fqUKcM5d2YdoV2AuiENJglo1s/
	1/J/vufesZiaJsuLM7Xadbn8=
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr855574285a.51.1797618486069;
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm703375285a.43.2026.12.18.10.28.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:05 -0800 (PST)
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
Subject: [PATCH v2 1/2] SUNRPC: Add a locked cache flush and purge helper
Date: Fri, 18 Dec 2026 13:28:04 -0500
Message-ID: <20261218182805.61393-1-bugs@stellman-greene.com>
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

Add cache_flush_and_purge(), which advances flush_time under hash_lock
and then purges the cache, for NFSD's netlink flush. Make write_flush()
use the same locked update, because a netlink flush could otherwise
update flush_time at the same time as a procfs flush.

The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261216151901.83988-1-bugs@stellman-greene.com
v2: add the SUNRPC helper and purge files after dropping nfsd_mutex, as Chuck suggested

Tested on nfsd-next 6753463c9840 (arm64 QEMU, KASAN): a mask 3 netlink
flush advanced both clocks and emptied the file cache only with the series.

A reproducer is available on request.

 include/linux/sunrpc/cache.h |  1 +
 net/sunrpc/cache.c           | 34 +++++++++++++++++++++++++++-------
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/include/linux/sunrpc/cache.h b/include/linux/sunrpc/cache.h
index 2735c332ddb7..db3b3906503e 100644
--- a/include/linux/sunrpc/cache.h
+++ b/include/linux/sunrpc/cache.h
@@ -236,6 +236,7 @@ extern int cache_check(struct cache_detail *detail,
 		       struct cache_head *h, struct cache_req *rqstp);
 extern void cache_flush(void);
 extern void cache_purge(struct cache_detail *detail);
+void cache_flush_and_purge(struct cache_detail *detail);
 #define NEVER (0x7FFFFFFF)
 extern void __init cache_initialize(void);
 extern int cache_register_net(struct cache_detail *cd, struct net *net);
diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
index 871ba9562684..213ffbc7a969 100644
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@ -546,6 +546,18 @@ void cache_flush(void)
 }
 EXPORT_SYMBOL_GPL(cache_flush);
 
+static void cache_advance_flush_time(struct cache_detail *detail)
+{
+	time64_t now = seconds_since_boot();
+
+	spin_lock(&detail->hash_lock);
+	if (detail->flush_time >= now)
+		detail->flush_time++;
+	else
+		detail->flush_time = now;
+	spin_unlock(&detail->hash_lock);
+}
+
 void cache_purge(struct cache_detail *detail)
 {
 	struct cache_head *ch = NULL;
@@ -574,6 +586,19 @@ void cache_purge(struct cache_detail *detail)
 }
 EXPORT_SYMBOL_GPL(cache_purge);
 
+/**
+ * cache_flush_and_purge - Advance a cache's flush time and purge its entries
+ * @detail: cache to flush
+ *
+ * Serialize the flush time update with other cache flushes.
+ */
+void cache_flush_and_purge(struct cache_detail *detail)
+{
+	cache_advance_flush_time(detail);
+	cache_purge(detail);
+}
+EXPORT_SYMBOL_GPL(cache_flush_and_purge);
+
 
 /*
  * Deferral and Revisiting of Requests.
@@ -1508,7 +1533,6 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 {
 	char tbuf[20];
 	char *ep;
-	time64_t now;
 
 	if (*ppos || count > sizeof(tbuf)-1)
 		return -EINVAL;
@@ -1523,7 +1547,6 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 	 * Making use of the number leads to races.
 	 */
 
-	now = seconds_since_boot();
 	/* Always flush everything, so behave like cache_purge()
 	 * Do this by advancing flush_time to the current time,
 	 * or by one second if it has already reached the current time.
@@ -1531,11 +1554,8 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 	 * that ->flush_time, so they don't get flushed prematurely.
 	 */
 
-	if (cd->flush_time >= now)
-		cd->flush_time++;
-	else
-		cd->flush_time = now;
-	cd->nextcheck = now;
+	cache_advance_flush_time(cd);
+	cd->nextcheck = seconds_since_boot();
 	cache_flush();
 
 	if (cd->flush)
-- 
2.53.0

