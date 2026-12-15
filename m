Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327235;
	b=kAqj46A1Z837G0yXQEkDggCU5MIT2P6ViU2gW8GZhH++zKGyx0aqUxpViEDzqFKwpPh6
	 k2c7NHFRu1zyJ2cIV9pU2XR/sOG7B3L9lAJiC7YMpYy0DO/j6JZMg4LBvJEM1leRnh3x7
	 YkTAR8vMV/Sw8isbmd5JKv2OyJ3ChWv1fzGeMsRz29d35pX6fJvMS+7pWycaEWhG+eT9Q
	 oQRYGoXLgc2/rWZoG7mRxV8YXHkqgbvbEFgsMfQQ85DNTDRWo6KnhQAhEaNwjWElJnH61
	 xLSXNSWsVr9fSCmYqPJS9SBWBv7kmGne5wghKAZlV9iMqWI1nIYM43cJ0u5hd/t2JOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327235;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=3/tXXpvD0WKr6CKwcq2nFtqk+aoXWoxyVFqvP2yINGc=;
	b=WG3JmsBo/1J7zObweZf5EjWy2N4NsLLKWJtPJM9ptrthm3SwUnnpXjki0c/foa862dwW
	 lHr5ze3qcSTvTgMDvVpSFgyZPJRxiRAsqAds3L9Rp/C5cri15oPkT1Ni5xwt2Bft5u6T4
	 WwKaQNApLeoSZL/dAMohZx6G//jsdT4qaJOuyzRTbIK9Zk8KyXV4qVkI+bnXHg2lAiCcH
	 Lz3o2Ure+Gt/Ux6YSSd70j6KmSmFFN2eratpNIvjXDHczyH9a77fxYhBrZyvdf8uq1Ovq
	 puo+ajUSy3dGzKcV96C+0bJ5yluDeeURo1OTmcVP/Q0KJXPywcVNPEERHcCjfJGALGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Qi2PXOLC;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE13606A32F
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Qi2PXOLC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327226;
	bh=3/tXXpvD0WKr6CKwcq2nFtqk+aoXWoxyVFqvP2yINGc=;
	h=From:Subject:Date:To:Cc:From;
	b=Qi2PXOLC+MLZrkAwC2DNhbWlW4xKjkOID73B0t1SNb5c94LzZlaZHyRKurkcSvt62
	 5KdymTzeZKo63Y6ocM7u+kDANdez4z+CwdhzKl/teiHIW3uOlarpcFNrxAOJ98YXs9
	 pDyEsxaSyE6Rn+3GbsocuwZdHgRQMWtp6J3QlrByDll6bDeaz74OTze2EsJkQ8/zK/
	 9o1EypI7KQQK9KgCg0VF9aarP5i/ajKLUeAb6bo2E1uFPtSBuhPWvoiZyEL3EiuOXp
	 1r+BXpVbQDPcBCqHu9Yx1kHttHB5yYDOrEefp38JmjJwohMmEtZh4cS+eNDn76GQE+
	 Zitc4+cDhWFiA==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id 7528F5F8B9;
	Tue, 15 Dec 2026 10:33:46 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Subject: [nfs-utils PATCH 0/5] Fix post-2038 timestamp handling on 32-bit
 systems.
Date: Tue, 15 Dec 2026 10:33:15 +0100
Message-Id: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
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
X-B4-Tracking: v=1; b=H4sIAFwJIWsC/y2NWw6CMBQFt0Lut036AK9lK4aPPm61GkDbYkwIe
 7eKn5PMmbNCphQpQ9+skOgVc5ynCuLQgLua6UIs+soguTwKIZDJuzqxeWJKMhsL46iwk53hrfJ
 QR49EIb5/wfOwc17sjVz5Vv5GoudSn8qugTWZmJvHMZa+QY3IKWjRCuGc9CpoJNtR8L5VBr3Sl
 vNqwLBtHwEYf/2+AAAA
X-Change-ID: 20261117-2k38-on-32-bit-0737525a043d
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

exportfs fails on a 32-bit system when the system clock is set beyond the 2038
overflow. Both kernel and libc of the test system have 64 bit time support, so
the bug has to be in exportfs.

It turns out that there are various problems to do with 64 bit timestamps (i.e.
after the overflow in 2038) on 32-bit systems, which this patch series
endeavours to fix. Existing code assumes that "long" is a 64-bit type, which is
not the case for most (or indeed all?) 32-bit ABIs. Rather than using long long,
which is guaranteed to be 64 bits wide, we explitictly specify 64 bits where
possible to make the intention clear.

We also need to take care of the different widths of time_t across 32-bit libc
implementations. For example, uClibc always uses 32-bit time_t, musl always uses
64 bits, and glibc makes the width of time_t configurable.

Quick overview of the changes:

- Use the "PRId64" format specifier to print timestamps. 32-bit time_t values
  will be cast to 64 bits, but that does no harm.

- Use "strtoll" to parse timestamps. Check before converting them to 32-bit
  time_t values, error out if unsuccessful.

In addition, we also fix an unsigned 32-bit overflow (i.e. year 2106 problem) in
the procfs RPC interface while at it. The kernel has been able to handle 64-bit
values in that interface since 2017, so nfs-utils can follow suit.

Finally, a cleanup commit.

Note that this patch series does not "fix" time_t overflows of the form
"time(NULL) + ttl" by converting them to 64 bit. The addition only overflows one
TTL before time_t itself, and then the whole system presumably crashes anyway.

Signed-off-by: Andreas Fried <afried@emlix.com>
---
Andreas Fried (5):
      exportfs: Use int64_t to guarantee 64 bit wide expiry timestamp.
      parse_rpc_status_get: Fix printf format specifier for 32 bit systems.
      cltrack: Fix parsing of post-2038 grace timestamps.
      cacheio: Add and use qword function for time_t values.
      statd: Remove unused variable.

 support/export/cache.c          | 10 +++++-----
 support/include/nfslib.h        |  1 +
 support/nfs/cacheio.c           | 11 +++++++++++
 utils/exportfs/exportfs.c       | 18 +++++++++++-------
 utils/nfsdcltrack/nfsdcltrack.c | 18 +++++++++---------
 utils/nfsdcltrack/sqlite.c      |  2 +-
 utils/nfsdcltrack/sqlite.h      |  2 +-
 utils/nfsdctl/nfsdctl.c         |  3 ++-
 utils/statd/rmtcall.c           |  3 +--
 9 files changed, 42 insertions(+), 26 deletions(-)
---
base-commit: 79770ef91411cc2d3f97eb5efdd43a7d39b0070e
change-id: 20261117-2k38-on-32-bit-0737525a043d

Best regards,
--  
Andreas Fried <afried@emlix.com>

