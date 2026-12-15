Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327249;
	b=2niJI0trXSVYxR5My1hK2k8k0kIRb8+7zo2oDIL73trzLq3k/zI4ZOEqEuZ0bMC7l9FI
	 w36omR0gIvtfKFcqChxQbPCwm1IILQtcZNBZcDfuDCwoj3XKMMIDEdtQubfJqPEpNzVrA
	 018a8mB36uJvaF3eGskcULaMjMUUnvvLMJnJK5uv0hMBaqi92aY+sq906lss7yKKV2vkW
	 SHtKVBom2HQJh9d8UXVXWxIZKVBumQhcGlxo5bEkW9kahpBocSv692LEzLi2ZsCHK6JFo
	 n2SyHXs7nF0MuemMCOY59Ha6z57nICEFt9QqJn7+FnRvlB/P93xGXxNspPffiskTtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327249;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=FT+9fu1koLU/NoifoiegZ025TWklX5qJhiA5OXhs3x8=;
	b=G2AfcS7LzzjUGrP1JQrl5FG7vU8a4bQUcHMDkt++/Sb8mBXC4O2nV3/dW4Z3YFzA1TaE
	 5OLCFkbE/ci2tH91M5EXu8uFkSRiPtk4g1inKul1GDSCXMv1xuBNxPtWVGtXumvtU5JO1
	 bfxgdMZuXwCWtBEk6eWu73WwBCT8xqTcHzY5kuSmeaImoJTeA4ngdyJEaCnJ0wIRr5WMw
	 9hbX8HFD8lQwg8bACniWIozA7adOZj1JSwEaiECUjVHTHUytbNpnKUh1ml/HM+m2TmTGi
	 7InUiOzzVe0DHHbm/qeXnL60owooN91SQu0cjoMtg28jLlu6D1iRjUuRXhDUQF6n8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=EGijPUYq;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9749606A33A
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9749606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=EGijPUYq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327226;
	bh=FT+9fu1koLU/NoifoiegZ025TWklX5qJhiA5OXhs3x8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=EGijPUYqgXF7/uCh43hDglWJshk0fR4Ng3eFkK0/WXOLQRHHQyURPRMQ96U0PCja8
	 /fvX7ST0Y76Ct3YAk/4x6xTEPRB3zskw+jhTFGIgM76B++U6vGS5JGMRamQFLMA52V
	 OoHI+ARVVLcLQPoncXqkNkjaymp3/AFUt6znrCJv0yzJ450tksOPOhUCCrC9KsFp9m
	 Y5wdN8VFIpO8VZk67qfK2P51Q7Y1GybXY6LKDld7S7cMcSHwgKRzmNnd715qENNl5Q
	 G+O5KMKOvu8CALZvKr8bJdxTsGjOR6PdCw7FMdiYTuX+WVqKObb7Q/Qb6MsKOrlQXL
	 Jbi1jn0mm5JwA==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id B41E35F9FD;
	Tue, 15 Dec 2026 10:33:46 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Date: Tue, 15 Dec 2026 10:33:17 +0100
Subject: [PATCH nfs-utils 2/5] parse_rpc_status_get: Fix printf format
 specifier for 32 bit systems.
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
Message-Id: <20261215-2k38-on-32-bit-v1-2-5291812d18d2@emlix.com>
References: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
In-Reply-To: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

On 32 bit platforms, long is only 32 bits wide, so not enough to print
a 64 bit value. Use PRId64 to be portable. Also use nla_get_s64() to
indicate that we expect a signed timestamp.

Signed-off-by: Andreas Fried <afried@emlix.com>
---
 utils/nfsdctl/nfsdctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/utils/nfsdctl/nfsdctl.c b/utils/nfsdctl/nfsdctl.c
index 505b38d6..80867a5d 100644
--- a/utils/nfsdctl/nfsdctl.c
+++ b/utils/nfsdctl/nfsdctl.c
@@ -20,6 +20,7 @@
 #include <sched.h>
 #include <sys/queue.h>
 #include <limits.h>
+#include <inttypes.h>
 
 #include <netlink/genl/family.h>
 #include <netlink/genl/ctrl.h>
@@ -213,7 +214,7 @@ static void parse_rpc_status_get(struct genlmsghdr *gnlh)
 			printf(" NFS%d", nla_get_u8(attr));
 			break;
 		case NFSD_A_RPC_STATUS_SERVICE_TIME:
-			printf(" %ld", nla_get_u64(attr));
+			printf(" %" PRId64, nla_get_s64(attr));
 			break;
 		case NFSD_A_RPC_STATUS_DADDR4:
 		case NFSD_A_RPC_STATUS_SADDR4: {

-- 
2.43.0

