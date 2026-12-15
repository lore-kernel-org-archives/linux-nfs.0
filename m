Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327242;
	b=0Fnd3ki1YPXx9Vwu47ECREH2TxO8mORYkbb57XwXNoQISFCH8Vu9IhgjC2GEsT1Lu7d+
	 B7h0mtl5ZxCPxRYBmZEe3oCZdyzrPVpxuVvWiqRTRTIkLc4aFbLFCREXSvmE14y2BoY1v
	 8Foi3GRO7yeAsEVkcrBzoHIRRKH5/AptJ1rjlCn2uMpd55XByApOwfjeji3N1029Y4bE1
	 GI2zd8LdOgPrXkC5LN6d73sESpDKHaFpH/bF9GgQodCcG9VWoiRTqcWkjsS4Fwue3/Au9
	 6GGKDddagb1/3Dl9Dzd9oP5voelzSNhEItuUKxdWVzNoWD0sHN7qqs/GmeoVgSZQ+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327242;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=wqpWyyHBRiRF4PkpaOt5eOyQmzHAIzkD0/AydUi1un8=;
	b=tavtSZaKFfi/fKuyjZ/0AaAEbqr5qz//1Ro8SD0P45KZketEgCu4jhjrBfuOJBz27KvG
	 Mpd49RRFz8QaVL9x7NgFsdiG3DDEqvmkmUf0Uhb5qHkeKT7mi4IS6GRwYXiwb+93We6g5
	 npzrV11mueaZS71Qej1GbDmMvDgg+p37XMt8wyRs+WQV4p0Y/lA1FcxT7vc8Z0Yz1y9AY
	 aoc8MKEnxy02c4hOr06qDc7gyqjbHLQW7B95eAXLy9vwOGuipTi479lSPmwqXwD/o1lC4
	 NUZ6bcnH3U1rGRfPSz/iJUsQlmhQDOxAOppiDEc99lX4ros1BtTewmvvaJjJVHa2cWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=WPk6l2Tz;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33790606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33790606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=WPk6l2Tz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327226;
	bh=wqpWyyHBRiRF4PkpaOt5eOyQmzHAIzkD0/AydUi1un8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=WPk6l2TzMLXMjHaO73rEyozehig/v1s6bNUBiFwtvxMyAjT1LXx1ES4fPHnpGzLIU
	 U2RMeRY4eZQy7IdB/N9I9YJXJhKLVMLu+xmXw+jOugQuwVCaFmmQfb7QLNY7hR+H26
	 VyUIfclTTSw1C9yc2MRfmr3xGonbthwLWO5TmJuY6MloLEun2wt1K6SCl9QGBDj825
	 XSCiQuUK3E14TeEYzNua9FkpFFUt6uwlRI3f7SJHbKQ1zMVSH6slpOBrgSiVhF8UZ7
	 YQmFDD1SYL9nS9D0uxHvyXRn9+kEMMHN24vnoWnMA95ZzEemFDHktD7D+z5LL0fVZv
	 siPQgJpsg8rvw==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id 8E54F5F8E8;
	Tue, 15 Dec 2026 10:33:46 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Date: Tue, 15 Dec 2026 10:33:16 +0100
Subject: [PATCH nfs-utils 1/5] exportfs: Use int64_t to guarantee 64 bit
 wide expiry timestamp.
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
Message-Id: <20261215-2k38-on-32-bit-v1-1-5291812d18d2@emlix.com>
References: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
In-Reply-To: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

can_test() wants to use a wider integer if the current timestamp does
not fit into an int (i.e. after 2038). However, long is the same width
as int in most 32-bit ABIs, so nothing changes there. If the system time
is set after 2038, this makes can_test fail on 32-bit systems because
the maximum expiry timestamp is too small.

In addition, the width of time_t on 32 bit systems depends on the libc
(uClibc: always 32, musl: always 64, glibc: configurable). We can only
use larger timestamps if our libc provides us with a 64-bit time_t.

So check for a 64-bit time_t before using 64-bit timestamps (the actual
check should be optimized out at compile time). Also, explicitly use
int64_t to get the same behaviour on all bit widths.

Signed-off-by: Andreas Fried <afried@emlix.com>
---
 utils/exportfs/exportfs.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/utils/exportfs/exportfs.c b/utils/exportfs/exportfs.c
index eb08ce46..26aa1feb 100644
--- a/utils/exportfs/exportfs.c
+++ b/utils/exportfs/exportfs.c
@@ -28,8 +28,9 @@
 #include <errno.h>
 #include <limits.h>
 #include <time.h>
+#include <inttypes.h>
 
-#define INT_TO_LONG_THRESHOLD_SECS (INT_MAX - (60 * 60 * 24))
+#define INT_TO_64_BIT_THRESHOLD_SECS (INT_MAX - (60 * 60 * 24))
 
 #include "sockaddr.h"
 #include "misc.h"
@@ -592,13 +593,16 @@ try_proc:
 		return 0;
 
 	/*
-	 * We introduce tolerance of 1 day to ensure that we use a
-	 * LONG_MAX for the expiry timestamp before it is actually
-	 * needed. To use LONG_MAX, the kernel code must have
-	 * commit 2f74f972  (sunrpc: prepare NFS for 2038).
+	 * We introduce tolerance of 1 day to ensure that we use an
+	 * INT64_MAX for the expiry timestamp before it is actually
+	 * needed. To use INT64_MAX, the kernel code must have
+	 * commit 2f74f972 (sunrpc: prepare NFS for 2038),
+	 * and we must have a 64-bit time_t.
 	 */
-	if (time(NULL) > INT_TO_LONG_THRESHOLD_SECS)
-		snprintf(buf, bufsiz-1, "nfsd 0.0.0.0 %ld -test-client-\n", LONG_MAX);
+	if (time(NULL) > INT_TO_64_BIT_THRESHOLD_SECS &&
+	    sizeof(time_t) > sizeof(int))
+		snprintf(buf, bufsiz-1, "nfsd 0.0.0.0 %" PRId64 " -test-client-\n",
+			 INT64_MAX);
 	else
 		snprintf(buf, bufsiz-1, "nfsd 0.0.0.0 %d -test-client-\n", INT_MAX);
 

-- 
2.43.0

