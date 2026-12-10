Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867107;
	b=FqNTo82yDNskS5mX4LhHoeOXMHsrq/G7dDDjRnBKp94HDVtD2ZXMF2/6EEEynUaO150l
	 NBvgdlmGjOIxFUfKFTPFZFUSRXF+mtRei3IyGIADdTzez23NidN89FZDSQmV8WC5CqbQG
	 co4NGwzpTD4FOdoC5dQSt+QY4zeJgiBhvtk0hQFrK2WELcznq2MIC26sdesvui8d5MWRI
	 LFMHLzXzsAwINixXUuqGxfvdoKjy/RKdTorVTMGTCfcagd4txsR6mrBe0i64Yej9HtnMN
	 krQpvVW1PsY25K2MsGJHPBQMWO/SrizEGqDN8AGGlmHKzxu/dESgeLp3mTCz0L4sLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oo/5coJLivz1PbYRzxnhmY3yBM/EnuCdJKglWg8T/Hk=;
	b=KE2GpjzaN+IQRBsEUeKWhpF0PIiBQazHCLEGSNKNz4nTrNYluOlrooo25BcHL9Ay2tKM
	 0haWtukP3FWJweXuLzm3RO+QPwDamrzNLB+7j/gbG0Q8Mf0ejeSakCvTJMO9VPMkjsKRn
	 L4MAJouBk5qBxAhiVxNDZjTgKdIDYBBEQkc3D2fN0WRUPz2LRN32W3uUlyFfVwWfP1Bmj
	 sDM9w5/sI/cku7Lk7QuECOEgu9LxBK47g8OQrUk5eD+q6gFPYSPe6bcBHku9kUw07Y7uq
	 nzldibkYA8sc2XUUH7WAyNMImlUgEVKfpg9B0XEbJlgkAw4dCSgw9AU0N/C0YP7G5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6eNSmVT;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA51D606A323
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 01:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA51D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6eNSmVT
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949b0d32315so9011285a.1
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 17:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867105; x=1797471905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oo/5coJLivz1PbYRzxnhmY3yBM/EnuCdJKglWg8T/Hk=;
        b=w6eNSmVTBx1nlXIwIKZe/Wc/47MBfNtJ1amEW2v50c/kikNZ3+CpRT7O/8/X936T1W
         ol+DSQi4bdXQSM6yvddR5g79iQprvFXUuilxe46m3dj2tdwCMoGoqsDT1RnjBUzM9R3C
         e7K+x+KAGbNN6zC6A00tg1tuBdOljQOPVgeyoCUjs6YwG7fLQSpwcIZVkfuuMa87EV/v
         YskVGzElQPhXJT90fTgW+B/fNaOjdJe/XQzoBXWETtNVs4lybaXtRLMmmS49KzgLxzp1
         fL1qnspleCjO2qsa3K6IaGVvs11fVPB9nHupgOwg7w10ytgS11aagmH8CRpRcW4I9pnd
         7XhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867105; x=1797471905;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oo/5coJLivz1PbYRzxnhmY3yBM/EnuCdJKglWg8T/Hk=;
        b=SEQKf/o6gM34B2A2vVPL+BtKOxWRCYBJdWZ7F6huZGIdL9dGbMTY1yjDjctms4HNFg
         /E7HlccxO18G6k+ZmDxZtEwPS0t2+S68/c3pGKaOXcGQAD/tTrd30U993bEDvsW8kT1j
         +Y+DuH8zH0IMqsiaz4lzJKKbwHSG26mOZ8YYCpdhmvdYR2l+hLR2rWh8T5jc/Hl69MkN
         rT0bCD6e1GBPmNuqZ0d0NI/cHpQO7etDF1pq5CgwU5RceDyp/wpMttuvMqGqcpJvd9SC
         Fw1InB42+qCKoWkIcUqTqPo+faKJVbFd97b78jbot32GL4IvswpVI7ARmZ/B0M21+piK
         hhrQ==
X-Forwarded-Encrypted: i=1; AL+hErGmnTMRZ6QdZktHvlM05NwE3qP+oVN1m4uK7aCkn2JWPDInDDPpEr0RwGPJPZGcvAJEQTeHeLND27w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NvfQGTBYuaZDqNZdqGP52xHwFZ/rnuHoRsHFytfKzk4oUmxHU
	r6wcitt5lSzPwX4GHE3N8zVc4QbiS10j1WTWN8PWLcgPV+h3I9tWmLBD
X-Gm-Gg: AZFdTZdYtMauaecB9LD8+BAa8zbhyds+OKGzoTLlULaoD6CShYLMJJZfLPrYnYBIEoa
	Ofl+gGVgsr9nNuKibBKp79tbexJAlPBD07Ww3iYI5ZVJjoiWlqqf9Kd/eLNJ7sCX1N4MsLnCA+L
	xMwTlTT3j66B1T5ley+5OT1cgnzVLg4uL/GplZZpa4KIGe8427Iy/G8hEhkdfU1bBCexSgoAxM8
	nxCo+reRjZKklmnGaRgtSFqw/ygnaJz9uNPmhgU9JVSzEFaGisZ1PMVsVMLzJZxAKRSmKjkVL5g
	Bt6qy58WcLcdOxtM/BqsU3F8lDMpr2YWVKi0V0DRfKji3XNyKQkoQ20wncztVKBQDXtil6Hp96u
	a5eFLCmmqy9Ub01WMILGd6nMe+O5yRXKjhPxu1REXFvx1Ir1r/+6e4cx1CKBP5vOPIBe3kBkz/E
	uVbOtJwp8U3Rme4L7DqEIb6+ZkNgEsNKx82OgUjy6dLyiIXEuTIQgLBX/HP514+mJBEeKwQ6brg
	zuieMFJcS5ldFNCj+6g4LMmOC0Dzk6c2IHe5bWb2JsUCnG0qmsz4d7WzSm95FxpMkTQOs/q3FDP
	txcsz2i33+L2YA2cN3HGeqM/LUCr2/ccR6E+MIZbJPiBAg3ibkeqJ59yaPnt+jX6HOpWiYC1L08
	ybcoy0vNLkgSlx2jShktwoJLd62WQJQ+SrIAA3uIFeDu+3kdaAd3QrXcFtNw=
X-Received: by 2002:a05:620a:2a08:b0:949:bb71:ad83 with SMTP id af79cd13be357-94ac2e7108fmr822729785a.30.1796867105462;
        Wed, 09 Dec 2026 17:45:05 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac444e900sm313473885a.32.2026.12.09.17.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:45:05 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Dai Ngo <Dai.Ngo@oracle.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] SUNRPC: Fix RCU dereference of cl_xprt in rpc_show_header and tasks_stop
Date: Wed,  9 Dec 2026 20:44:26 -0500
Message-ID: <20261210014426.29854-1-achillesgaikwad@gmail.com>
X-Mailer: git-send-email 2.56.1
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

clnt->cl_xprt is an __rcu pointer. rpc_show_header() and tasks_stop()
read clnt->cl_xprt directly, so sparse reports two warnings:

  net/sunrpc/clnt.c:3433:9: warning: cast removes address space '__rcu' of expression
  net/sunrpc/debugfs.c:78:21: warning: cast removes address space '__rcu' of expression

Read clnt->cl_xprt with rcu_dereference() under rcu_read_lock() in both
functions.

Fixes: bb504321b965 ("SUNRPC: display total RPC tasks for RPC client")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202411270142.dpt7kOPF-lkp@intel.com/
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
 net/sunrpc/clnt.c    | 7 ++++++-
 net/sunrpc/debugfs.c | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bfd54..a9e25fb15d15 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -3430,9 +3430,14 @@ EXPORT_SYMBOL_GPL(rpc_clnt_xprt_switch_has_addr);
 #if IS_ENABLED(CONFIG_SUNRPC_DEBUG)
 static void rpc_show_header(struct rpc_clnt *clnt)
 {
+	struct rpc_xprt *xprt;
+
+	rcu_read_lock();
+	xprt = rcu_dereference(clnt->cl_xprt);
 	printk(KERN_INFO "clnt[%pISpc] RPC tasks[%d]\n",
-	       (struct sockaddr *)&clnt->cl_xprt->addr,
+	       (struct sockaddr *)&xprt->addr,
 	       atomic_read(&clnt->cl_task_count));
+	rcu_read_unlock();
 	printk(KERN_INFO "-pid- flgs status -client- --rqstp- "
 		"-timeout ---ops--\n");
 }
diff --git a/net/sunrpc/debugfs.c b/net/sunrpc/debugfs.c
index 32417db340de..87453360e9d3 100644
--- a/net/sunrpc/debugfs.c
+++ b/net/sunrpc/debugfs.c
@@ -73,10 +73,15 @@ tasks_stop(struct seq_file *f, void *v)
 	__releases(&clnt->cl_lock)
 {
 	struct rpc_clnt *clnt = f->private;
+	struct rpc_xprt *xprt;
+
 	spin_unlock(&clnt->cl_lock);
+	rcu_read_lock();
+	xprt = rcu_dereference(clnt->cl_xprt);
 	seq_printf(f, "clnt[%pISpc] RPC tasks[%d]\n",
-		   (struct sockaddr *)&clnt->cl_xprt->addr,
+		   (struct sockaddr *)&xprt->addr,
 		   atomic_read(&clnt->cl_task_count));
+	rcu_read_unlock();
 }
 
 static const struct seq_operations tasks_seq_operations = {

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

