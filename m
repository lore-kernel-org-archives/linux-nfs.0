Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198773;
	b=kSgwS9kxHOu7GsGrj3kcU4ydzVKtzh+rVYEND3eUaRP98W3I91tzEJwM8qBj28U24CfR
	 zL8Ov1iC7nz7pawQLCjlHq+Yp6/cfoZhR+5b1FaEC2fIRvHSYmaXa7XnuuzmJMMwDrRqq
	 wjDqeuKo0kuWbYWzuEU6R3KzUx+69tfreIWLK6d8pEcPvYu4gbrBUJ6JKF53SHfFnBgN/
	 44qY/Tzv/drigEoDFhn8ykzcLH63e6cG+JrtWDiXv8oBgalh5n/npt2OhUBaJYfps8VRo
	 wRVe6yS6WPHJBB3d4PVSBZLRZ8gWwms1qaW9rDltQPvEMHo9YSRKr3uGo/ZePCo521Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VEFpyysl2qEujN1dg7iMs73mJBXPqCiER4JohG8Wm40=;
	b=aH1VLWDFJ7SnD3cbc5MnhVxG1nh/VhRZzvyTNEL7yTx+CatYbIrwlPr0mCw5469NxYMW
	 x1cJw4W2/+pHTZ+jTq0uCqC0q62GbAMfkN+EY38AtaSXMhF2gINOrpYQYDn/9Xg39MtIP
	 QJQhCbPLMKeJF1dQDRyeD/sLraj7R+UWxddQZJzQ8MVhUC6hYYigvdRk463KqXBG8gNFx
	 f5RHoMPYveBdxifo/TKnzQQW1TgVxQobJW6rWgAhnoix92KHfFd1W1mQKDcQemLWfhEqd
	 4JK59rh5Bib0wb51t87uNm/rsn4mTlbUbsbEvkUhxwkNFHUfdnWIJSP6GIG7FpOjR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an3zyxf1;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F74606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 21:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an3zyxf1
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1143630c88.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 13:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198772; x=1797803572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEFpyysl2qEujN1dg7iMs73mJBXPqCiER4JohG8Wm40=;
        b=an3zyxf1SzGgK8OJj7A04g/bi9d2lUJjZt5Linqgk3JF/GKl5mqpL506r9DQ0bjO26
         n08pD1nQxit91whyBrZKvnGKsr8TVlkHAVCUom+VWox7ckwYzM74K7oYJqDu5RBp3Ere
         3ZCg3S4JYjbdF2ZIeSjdhpyTuOCIKnWVemp6jeiambJ3WGSqCv9YKCKd/9QaQwQgKckt
         eLFx6NqDtet+mlB3KZNvYdOgz90hWwYk5jwm2KbwyaAzCIzUjl1XfEI6kgBDJTpBYg3M
         iT6PU54x1suy5yuZr1ghYy0B5Hz1pWpaWWN9UXILlFy4n5npjP1jCKI43j1zBwdbXdlZ
         /rQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198772; x=1797803572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEFpyysl2qEujN1dg7iMs73mJBXPqCiER4JohG8Wm40=;
        b=lhU8WrBZSQE/ywV4/4EAcv1BkYkdkJtKYqmtnniK2I7OTNeFWQVk0cNGwWTVP25DtP
         Cjrf6rRNNecaZTvtj9L6LwP9JXAhs7aX8ssRXvUzPsX91MFdiLMuYpnP9mFjyst8LMCW
         nNV0m4mLofcb08vSsJfRdE127lXZIx/ykZryQtagdA1SiNsxHmWuXwky64NCJbOXWTTy
         0WP33mqqGWil4NxAsGGIYJJB1nD2pT0kzxTKXMXGZCH+OjDTua3WSIyw0Ckiro9JbGBN
         E8stJyGq6eNOUk86FBOqr46ZsljYVJia54D9mS4fooy8/IBNVOlFB1QJW7PV7YewB9Kv
         Wf5A==
X-Gm-Message-State: APuU4Z/ksReX+wT92A9+D8jppCVTocjlkDne1jji1mwLUsMWDzHMd4fs
	x1ZUB5ryeMWKvgkU8W22O7R+MYQd0Z7ETJIdDcSNYF09cRl8+0zCwzRf
X-Gm-Gg: AZFdTZf/7c/kWIJ2ExXE5B+fy7P3Tt70DWwDOg3BqAY00I7uxuDYFdTyU8TJQ7CLqpV
	2eW9QY5Z7i+BtM0L95iPD9ss7cYoBeJQWP4Ytg2ssVKmNPI3momMPtdQfSMcVgGA5QopGV/wOxr
	UawCQZqZqTEkADP4+F53XZFYNJEaWb+Rea4S/WwKb4fYPZsOJ6FZHGpovRjEytROdeTSAsbyTC0
	cyghrwjcWRPUN5dOuItCLx3jLFh3Bjw2b0uq6nOrIbwUtZr+O4Glrn761Z5zObVs2Bd2uUgku47
	nQfzBvSOfl5oHLPVGKBYq0p501CPirZjkkANk8mgBZ5OhHssV+x3Eog15SVnEV9CbrgpldxjF/E
	7pzu440g/0QNYE+K3Hj8q98ayw2rBVfaRuhJVP0Owrv+HmpslzvveHE386S+VwmhF06RcxgC49R
	2FIIU0aEcorg40foO9ZEwEn/tTDV9kCol/VMl/faVs/t0vPjjFkZJweXZc39QnYWQQhdHAsOpzQ
	YrHsIpkUMw6UGZuuZz28ZDOvqAuPXaJQsrOyip1//2XeHi6JWmD6Uu55UIdc8q/FXFIOiE5sNoK
	YDbiDom3bSJG1/szQ5jwIdw1aAuNdFLdJKhg3b8KfjdxvrizNoc3rDCEhc2hHb+jsgI7+R8w78m
	7fKaH460nUL0Zib//1IpUsBrpm4s5VB/VZHji6t2sGuHNfXvlueNEYDoUlfOsHV2qWKX+zQQ=
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id a92af1059eb24-1b6250e1e39mr2948144c88.2.1797198772500;
        Sun, 13 Dec 2026 13:52:52 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm16978366c88.0.2026.12.13.13.52.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 13:52:52 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 1/3] nfs4client: accept a COMPOUND reply with no SEQUENCE result
Date: Mon, 14 Dec 2026 05:52:23 +0800
Message-ID: <20261213215225.4148-1-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A server can reply to a COMPOUND with zero operations, for example with
NFS4ERR_MINOR_VERS_MISMATCH or NFS4ERR_BADXDR. RFC 8881 section 16.2.4 says
"if COMPOUND returns zero operations, obviously the error returned by
COMPOUND has nothing to do with an error returned by an operation" and lists
the errors this applies to. The reply then has no result array and SEQUENCE
did not run.

update_seq_state and remove_seq_op indexed the empty array anyway. Leave the
slot alone in that case.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/nfs4client.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nfs4.1/nfs4client.py b/nfs4.1/nfs4client.py
index f871e32..528c3a3 100644
--- a/nfs4.1/nfs4client.py
+++ b/nfs4.1/nfs4client.py
@@ -585,12 +585,18 @@ class SessionRecord(object):
         return res
 
     def update_seq_state(self, res, slot):
+        if not res.resarray:
+            # COMPOUND can return zero operations, for example with
+            # NFS4ERR_MINOR_VERS_MISMATCH or NFS4ERR_BADXDR (RFC 8881
+            # section 16.2.4). SEQUENCE did not run, so the slot is
+            # unchanged.
+            return res
         seq_res = res.resarray[0]
         slot.finish_call(seq_res)
         return res
 
     def remove_seq_op(self, res):
-        if res.resarray[0].sr_status == NFS4_OK:
+        if res.resarray and res.resarray[0].sr_status == NFS4_OK:
             # STUB - do some checks
             res.resarray = res.resarray[1:]
         return res
-- 
2.54.0 (Apple Git-157)

