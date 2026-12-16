Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434341;
	b=a1GK9JSRSrU5VB7BQgGvkGCdY8/IQ+lM29xxVIr8rU6BRPitmp+aYkTzaj7m1+1lvKny
	 9lWMBgNqbish0RhFtwfWQXoiDYYECgn0H7autKXbHksuddFn+Z+r4/w7Sgnj5c6SeVHOg
	 ki7f6uB0dZEh0ekQdlmVegvkcG6Ab0gLn94khprrT73fnGfAGKDPYASauzPxJheffDPA2
	 LNm30Md8Pw6h/qUN0kifWKJn/vg+Q45jdXafbC/EdAMAhRrF2itAU/LqbHZnHC6GEvg7K
	 IxKjMUAwDiB//2XmkpoTJzdKmX8VjbXV8wnipAfX1c/AZHSThbT65XPJUKLYyXv8pCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
	b=yN1M5jGtLwPlevpvPeZlnKgtmw2h4Oa4HD+ODGXkUcKCJa2/HH4QKg+c21wtHECvEwTa
	 4wot4Rg1Pg1CfkaZaKE+0f7X46MW/5q7opvGNLh6iaHUoqfaq60aA5ZqhpsKGmn3rf+sV
	 Z9LnUFnjEabifuZ6wW9FDx3HKih5Qk6rWoc7jAe61uIA4RYqH5PFKTEFbScXE1z7RG0Qz
	 d0WSm/fwB4B+QYqL+WShvtiNP1Amd3O23Skso3gMAlEkRShjN4nuNV3w9YfKimr0Az8F5
	 ix2AUmDEeUCK6fas23sq5cYa4njBHynmzHCIb58ha2roxSILreZOL4BraqVcG80HmHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MdoL8Rrp;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37403606A31D
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37403606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MdoL8Rrp
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5366ae57896so15885491cf.3
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434340; x=1798039140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
        b=MdoL8RrpByV6wkxFvNTD9h23khj3NASkTuNmb9k32AQug2xtipcp5CcOv7eutXPPYU
         GuWhx66jiKcncCPtDVQCe1HGP7jhGVrNdnSVP329z3B0kw+wOWFqk+X3K2y6Zdv/9Kfj
         b7rv/WU4yjdmnyfL0i6+CXjEeYxuFD/6b4ULViLNdqQXYy4EARFfA9kzacBJiuP+ATuj
         QXdQEcxch0mOb1iwMU93uVieBk9XXb9sq3sl+iY+VG33tzbKVPg4YoWcl/O3tSYBmrrW
         /GUnl/LaEqUcjML+q3UJtan0EksOsig7RhnSLO8jizNO+R2v4dnQebAA8pAW9w4hTzcQ
         N7ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434340; x=1798039140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJtBZOkKrYzGXPphzEBUr98Zwt+QmBOPvc3G6VZvSEw=;
        b=0XjOSNgu0io00/TcTya7DWcMZO3qqRHm1GD2+tOp03c+GFBoPgTIbPitfEJTtEqIQq
         6vRZR6DPwVxPAtVhKYzvnBwhXM2u1nfEmI4PpbJ87fwfTCxTf4gmrfzbt9aarXIEqLRA
         56dN06guNWcOjX08JwC8J5W2hBCneCJylxcKPc1zaqeD6/UV31RcCRQx8ysTpaClOag/
         6vjlnve7B+9VtZ9T4k1T0l5ud86Qcl1EL2lpyByDCXafvN5yYXWeAY6eEtAF+Mf+zifG
         +tPrvDbSJI+D2BsD7RjK6owa70KMxPO7ZcKusAd65JJqc3fmAHUPMNYDGvc2ca2M7dCP
         HCmQ==
X-Forwarded-Encrypted: i=1; AL+hErGFxcfkntNYWL8AvHmOd8U2B/6SJC40sU0BDtGVAK88AVxiJDRbKBEOCXkGIlWJKFUBRJCEZteuvu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWQpXKZdwHxvvP8pqukTA0oR9Du38BfZZBqOUJRTryEWWvY2O0
	s0hRk6yyj0N/OK3esRYuoCEdF/U5zH5uMQz53nWnD7r6vmNqZM8MFX+CCeSoTm7S+Kg=
X-Gm-Gg: AZFdTZc2DtWl3kpSJlJooHdSZPl7LczQEAqEC2Wx32nvmujtcnzKdJ/yBrEPWS7zt9N
	fhz02BnYQPCC+1UsuARS3Q+TJUELa0q1JgvLMUOpd8wyZdtEaunVTioyBbzmuOAeGzJ7i37HyYy
	9Ss0s/jlhtt85ettCIHWVRzqJ6jqlhV6Tu/AfZZ6c1PGJFjFmPNYBTfcY/PbETAt6SODL+O7ppU
	7O1qT37hfUTNPGvieeou15k9rCRhGKWLuYAIQv9NGC++bQStJ2uoTMgvc9fyORXvzaSwmWMqKol
	erWQCKgyQn57dDFY8yEqMqiUNXNELwtJIEB1wmbgwMA/nlvAHKSbzHwB7ARkAL3qjv6zSDVIDbZ
	eiKkHd45qRIBNPsEJriOFOOTevhqoGaLpbgnpQsBjSP/u7d2XDmJcyAP7oUwVen2DMzIb2oUue5
	lZPpQuE5RTQ3XarbqzWRvimQ8oXSa6VPnaSosF9youl/7oAXh0gzrokK6a4jjPniVFe8RP0CZmp
	yshU1QUoYzhi50Hp7GZaxhNj400j25C738cWAZylzFm/2WQ4T+nX7RR93geMAh5/Pe3F7HpUXie
	KiOovTU/oai2ZHpdNfw7c/ncxnfjdLyUOAcS2yPXgRTJkjIyIU7qXSYXc7K/l0QGjFqNS4DRFNC
	81ew9BBJBGy3Z1rLx9lqqfg==
X-Received: by 2002:a05:622a:34c:b0:560:4613:e730 with SMTP id d75a77b69052e-56046141d76mr16892161cf.17.1797434340098;
        Wed, 16 Dec 2026 07:19:00 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086eefsm21427221cf.9.2026.12.16.07.18.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:59 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Scott Mayhew <smayhew@redhat.com>
Subject: [PATCH] NFSD: Keep the server scope when changing the thread count
Date: Wed, 16 Dec 2026 10:18:58 -0500
Message-ID: <20261216151858.83967-1-bugs@stellman-greene.com>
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

nfsd_svc() copies the caller's UTS nodename into nn->nfsd_name on every
call. A write to /proc/fs/nfsd/threads from a different UTS namespace
than the one that started the server replaces its scope when it resizes
the server, and EXCHANGE_ID then returns the writer's host name as
server_scope and so_major_id. Copy the name only when a scope is passed
or no threads are running, so a thread-count change on a running server
keeps its scope.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 7627d7dc79a8 ("nfsd: set the server_scope during service startup")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: a resize from
another UTS namespace changed the scope to its host name before the fix.

A reproducer is available on request.

 fs/nfsd/nfssvc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfssvc.c b/fs/nfsd/nfssvc.c
index d945944c1514..156e1ac59729 100644
--- a/fs/nfsd/nfssvc.c
+++ b/fs/nfsd/nfssvc.c
@@ -843,8 +843,9 @@ nfsd_svc(int n, int *nthreads, struct net *net, const struct cred *cred, const c
 
 	dprintk("nfsd: creating service\n");
 
-	strscpy(nn->nfsd_name, scope ? scope : utsname()->nodename,
-		sizeof(nn->nfsd_name));
+	if (scope || !nn->nfsd_serv || !nn->nfsd_serv->sv_nrthreads)
+		strscpy(nn->nfsd_name, scope ? scope : utsname()->nodename,
+			sizeof(nn->nfsd_name));
 
 	error = nfsd_create_serv(net, false);
 	if (error)
-- 
2.53.0

