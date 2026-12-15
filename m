Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301221;
	b=nkM9HZSGI4pvf1cwk8m9v8cc02X3XlJIWPc1BClZ16vyz6MmrEtmCgPm7ErmyM0KeX5E
	 v5pUPBdKWKEECCw4/gtqWbb+wPeq5lgY6FbYv7VSjwa9Qq1hnaAlprgMwUgZy0W+zwrbD
	 tEhUOn1p3MMTxR8jaHNUy9swZtigVLaqRIDRZuxG30gojArz0UfDXhI7tyybbbczrYCxl
	 bJkil11e3H/q/8ruDikzbbFDguIXhXmUmuo4EG/ToUVKHzjD95nJfCeo6cHfULJaFT3JY
	 VZE3J5mY69pZWTcncxu3DN1blnL6dx6XcxEtlw3gLRy4UHI5RawNvRa3mt3fjD0kI9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301221;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=5kGH4Ol7pvr9F2sZJOL2FXz531js5gJ1sz4oXJgg8Ok=;
	b=c5ZMnJoORP6MqpC5hMwBHKw7Et8E4lx6+T5IQxBgDfCo2zh/mrxzZb+rXtKfEIwoEw5R
	 WH5W8xcXITkH0ZjjxJYkYCFWS2+z5KM3NVhTwbFzeYhi+k7HIG8c0spaZM5hhkVUrSW/p
	 7So+9XCaZB4HLqqKCJdjp+Zp6ZKcNtQACnaDbO8OSwLAWE81xzrH2yFOHILfGkxdJu4h5
	 NLEtCuiKjhShqMi/Px0F58IK9hY4BxoMQnULg6x8PWShxQw9zUSY1qwmcy0mq2gpN6DF/
	 bx0VquR04rZqbQbHewUxSlOutmpDWYCe3zl1kfNCYdir/8OV75+oWj87HSWP3c6fMqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPBqxtit;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC8A606A32C
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 02:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC8A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aPBqxtit
X-Envelope-To: linux-nfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=krLQfFe1eLapQ9YkC1kpM0zu74T+CNEP0a3ehL9WGUc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797301218; v=1; x=1797906018;
 b=aPBqxtit2IcwfyI7CBpI4l7tK3DHiiMELhjcVekY8nKPsqV/vost87gxrOZDBfV2CFMrxAV1
 0InG4eHkkqcl7uJUCAbz358s4CaR/Hnpq9mw4pPOf63xU33Ck0rKj2PJB+tXjStyoT/DL0MrrVr
 z6+0dY91dzu25t6POA2/9Twc=
X-Envelope-To: linux-nfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 16c0d38111d9cf12;
	Tue, 15 Dec 2026 02:20:16 +0000
X-Mizu-Trace-ID: 16c0d38111d9cf12
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH 0/2] Speed up starting and stopping nfsd
Date: Mon, 14 Dec 2026 21:20:09 -0500
Message-Id: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIANqjIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3bTUxBLdvLTiFN3knBTdgvycHN0Ui+SUZFOLZGOLtEQloMaCotS
 0zAqwodGxtbUABfT3vmQAAAA=
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Starting nfsd sleeps 100 ms while it waits for nfsdcld to open its pipe,
and stopping it waits for the RCU barriers of destroying the file cache
slab caches. Together they take more than half of a start and stop
cycle, which runs for every network namespace that serves NFS.

Patch 1 polls for nfsdcld every 10 ms instead of every 100 ms. Patch 2
keeps the file cache slab caches for the life of the module.

Running rpc.nfsd 8 and then rpc.nfsd 0 with nfsdcld active on a 32 vCPU
VM, kernels without and with the series among three nfsd modules
rotating over 3 boots each, median of the per-boot medians of 15 runs,
range of the per-boot medians in parentheses:

  operation      before (ms)             after (ms)         change
  start          126.6 (125.8-127.8)     42.7 (34.4-43.9)     -66%
  stop            77.7 (70.9-78.2)       49.6 (49.4-49.7)     -36%
  start + stop   202.6 (196.7-205.4)     91.8 (82.9-92.8)     -55%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
Qiliang Yuan (2):
      NFSD: Poll for nfsdcld every 10 ms when starting client tracking
      NFSD: Keep the file cache slab caches for the module lifetime

 fs/nfsd/filecache.c   | 54 +++++++++++++++++++++++++++++++--------------------
 fs/nfsd/filecache.h   |  2 ++
 fs/nfsd/nfs4recover.c |  4 ++--
 fs/nfsd/nfsctl.c      |  6 ++++++
 4 files changed, 43 insertions(+), 23 deletions(-)
---
base-commit: 6753463c9840447944b42fc0415c085e9093db3a
change-id: 20261214-feat-nfsd-cld-poll-d8cdc58c38fa

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

