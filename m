Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780041;
	b=FI88bo/6I3v9kZZD1XQ7yqSj6TdFO5omzWynNG65pVmdbaEsWxPLBpDz0gNE2W+YDyWk
	 VNRpwEeTQO8hu2uMDvncAYQb3IxKlnEDiYM0YipFKVeBPJwBigILyfCCQDeGX89FWaZed
	 pNSse6O1tOnjHr3lCPO0G5QpRxjL+jvRnMwKbqS6CuuQdwJGBHyPux4dwS8yY8TpU5oe+
	 U6BU8WDrPZP9zmErVjiXTflvWbi4CHOaLeSRCCAFxV8a/7KGKMz47AEVGJljXqYTxWSOc
	 i1bAOL4kxqq9A6283+s9oj2V+hag2PSsBbfZImvogJWBsBIuZ4p9Q6Ph53ooR+LGoTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3iGzqmQoEMjyBy3QM3gDsh33TMFLIY30QMfLz2g/2Wc=;
	b=ztMDLg1+9Z92CAtk93CVbtgZ5jWVvHJwUjAM7OVKHeAcH+FHp1jRj1FOKEoo18W8Wyit
	 CKNn/wddc+SuuJ+jBUg7l1rhpxNWTMj2D1cR0zJ8onCMS+dteztvlI5mI26a5UD9DOHTn
	 0MSL6rLJBR/EdZOJHlTGdEuIn+moMPmXHGf0N/k2uIAILK6wWfkElWi81tJK+3NlDqkBS
	 aDiE4F9t0GrW/IrC5bPVyDvGV3ra0suP/LcMbAN0cTYDtOmIhmKEnMzdGUgHuFm1CDvvI
	 rRg3FO9OLTEKtXYtZBnxCbEBpYSnv1W+KiKyjP6i4QJ33kwZkcf9IkPI7abnxtDXunQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZ9ugI02;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25159606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 01:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25159606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZ9ugI02
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91ebf4cd218so2007326d6.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 17:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780040; x=1797384840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iGzqmQoEMjyBy3QM3gDsh33TMFLIY30QMfLz2g/2Wc=;
        b=LZ9ugI02LeysShf66B/gP4G12RxuV3o1riD3E5Ogp/bJ9bmS8Pnn4xhbECEFhg8NqP
         EgILcByKj3WzmQI3de5t+Ag6l98f750Vq7NI/qi8jD1ULth5dtuYMjXZNpaNmjHOabkU
         GN9F8k7h/ZYI4TTUuwRukhnQKNM+qX652IUPLEYu++lnvvIZI68FOBDcR3a5KWdfSgEV
         Rq6SZ3hUDTGNizCI2B7y5wbw0crX7Hr0Sqpii1E8u0Cdl1W5qBToCckWj9yTxJPGRtVA
         2B2HGhPWVq+7umadsx5DpOqMh3SfaDBMrAj8Owxjk2E5Z8FburSwRsRQbjSdiXbv2H3s
         NTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780040; x=1797384840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iGzqmQoEMjyBy3QM3gDsh33TMFLIY30QMfLz2g/2Wc=;
        b=0n0nDy0szSJ257kn+uLZvbiQox+ACXFa6G6CNrZvBm3t95Xlw/oRFssI5zJ/RPnVZf
         /8uIhZcz0A7/lvz0z+lvYepIK+KqW91UgeJWxSKNGLCoiYcF/ELFmK2fd0Gua8o9n8dT
         sqSJekZw8SkiYiggr7jda8ny05c5IP5HQ4Ywq8ozC3kb2XC4Q20ZMX32xOcFTRSW2ScT
         Loff+D27RLNQ4Lg9VtvuZXfWiHaGKwPhMpUTi6cf7S9bzB5uD90xWMjZ1kuP+nHedaT/
         o9Q5OGhpluI5hd1baJYM4IyNk3ql5IYvoEN2E2FmZIXPhb2KEVc1naVfFt1ba4AcSgR/
         0sWQ==
X-Forwarded-Encrypted: i=1; AL+hErGY2Aif03R5u0TgHsp2iAoS5Yqt08MFoGrhPfaYi6ViGAno2W6wpG5hNaq276a/nTN6cGVkF5KILzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjrpDaEz3EAq5BpUPP9g9xB6kSW1ByMGcAf2eyC8j29enMvFbF
	2nMo5cL8BFzhwclIxYFKeNQkok5PaUC/85XS2hGn3ucW0R38rFvAJ9zV
X-Gm-Gg: AZFdTZf/L2bXCc7Y+UbdNalvFO1PQ0O6eZPdk+iAnbiQfAPMOS8ojbDPsTIU53RR0z8
	veOdVp4dVKFCsvo02ODLpm53XGVRIQyeQsVWy6B2RGhF98EdH9SK8lS2+4xELgxMv4Jx7lW8Sr/
	DINYvJsV4GYRjDjJma4OMvwBHXtlrLryEKb3H8SZkMKPOb31iHFew+qSpDNnaMWoyslN0W9UsNp
	ups8//Yzbp2EJuvCGStYemrJb/OY47ss/EF7Okjxs4r6+piKa8v3X4ZUGtJHrlqDHOyY62+NTtW
	hry4CG49gtp8FU36V8WI7V2/PQ+ItwuDBSaqF9p5p+jNTTObzrJBbELuip2OQIjdNNnYFPUKftd
	uWcuc/DG9R/02MXEijmHDJcpyCeDYPZ+vNZawO4MABWR6gGLU8LgvbZ9LzD6mOWZ4B6rjaO0/E/
	hMlCXF5H5i9Z8tLGJ687j0mP7gCI1H88UUIxmidZnXPof/2TqYmhik+fnyWsGTg61/OApX+9x6N
	7eBnk+4oxLhBy3brUuvtdFsnWlGV4Izu7kjB8kzB4Y1u/n/aaMrKMuUcWcchTSbLUDctf/nH4O9
	dRFoAC2l/Ti+diXU1lZaVpKP146w1BbLOjBhuEATJAmnPpjYstusuyTnKRy5NB3r3uInUZu0zj1
	3B4JibcHKhPE5tC3mUfZhrqT6towyF5cgaaHPPg==
X-Received: by 2002:a05:6214:2481:b0:921:889d:861 with SMTP id 6a1803df08f44-923c36fb951mr16157536d6.29.1796780039821;
        Tue, 08 Dec 2026 17:33:59 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c315c381sm7321916d6.25.2026.12.08.17.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:33:59 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH] xprtrdma: Remove unused RPCRDMA_MAX_REEST_TO
Date: Tue,  8 Dec 2026 20:33:58 -0500
Message-ID: <20261209013358.97445-1-achillesgaikwad@gmail.com>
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

RPCRDMA_MAX_REEST_TO has been unused since
commit 675dd90ad093 ("xprtrdma: Modernize ops->connect").

Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
 net/sunrpc/xprtrdma/xprt_rdma.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/sunrpc/xprtrdma/xprt_rdma.h b/net/sunrpc/xprtrdma/xprt_rdma.h
index b3016e1eb172..f6b6f0f749e1 100644
--- a/net/sunrpc/xprtrdma/xprt_rdma.h
+++ b/net/sunrpc/xprtrdma/xprt_rdma.h
@@ -64,7 +64,6 @@
 
 #define RPCRDMA_BIND_TO		(60U * HZ)
 #define RPCRDMA_INIT_REEST_TO	(5U * HZ)
-#define RPCRDMA_MAX_REEST_TO	(30U * HZ)
 #define RPCRDMA_IDLE_DISC_TO	(5U * 60 * HZ)
 
 /*

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

