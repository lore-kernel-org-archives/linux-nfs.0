Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829942;
	b=ypV9N8+dqSJuVHze3T8aDmpLLn0BYSGU5aboK0Eck3pYPbBTSx3dS2xW5nbXtukgTiEE
	 s65+nV/p88uvicZTVKnHiUzNS/IUkBK7xz4XEDdPg5XmCtJrzLY6xkYY7ol/KjPtLsd4s
	 8C64mjYR0g1XMFfuPjnImddiOWPULN2nOHG80vTBU/acZG9eQEwiPgiSDN9pIT0cgiKn8
	 zXi/BQxJyg3JZPYrK608He5QyE3sDJ/fTpC7Qdy/XVr9OblvMu62JpU4znnwNgjae6xS+
	 uCdMLXYCjDF2AKRasR/KR+loO/xsIHS5UvmISriDakhupOLPWszTH4ZLs4UyxDowJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829942;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=E2TEDFWFy8bHmXeu0+l95OSPxsEzhLADtkp3Args4d8=;
	b=U2H9A3iCBAlq0Vjg0Eaj+0ulKJHc92k7pxCFss1FWuTgIP6gOP5x4BvP9luf2VYvmgyk
	 CzbBdxfCUvvP7RZ+HOmsL9IBusvjUmWAAVMINb/Q/6DnQ2QPuuqRZmIrVGLjdh/ABQPSh
	 v6grZOVK1rZ8NOO+nX3ifBTtV+Hxh4RarqMdc1W8BQlosqC/QhVIR1gstHok8MS6Vz3Ih
	 00q3S84vw8Gu18RYyFrDflaiINu2XJK9LNtBmrXLmbLJUpdt8ScAiHthVOk6sjm8bOTVB
	 8WhZpXAGamCKg6DDgT8YOUP5aXhFukqsn5a/eJ8r+lFSA45/ECzUx/zDLSVihi3VKPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60856606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 21 Dec 2026 05:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S7;
	Mon, 21 Dec 2026 13:12:19 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] nfsd: replace smp_mb__after_atomic() with smp_rmb() in
 nfsd4_check_conflicting_opens()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992657.3852368.8033146309864761630@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S7
X-Coremail-Antispam: 1UD129KBjvJXoW7JFy8uFyDWry3Zw1UCrWfZrb_yoW8JF4UpF
	s5XF17tFZYqw4DJ3yDX3WDX3W5CrZYk343Gw4Fyw1aqFZI9343JFW8uFy8Jan5JrZ7Xa4U
	Zw17W3yFga13Xa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5W5l5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_rmb()` in `nfsd4_check_conflicting_opens()` (`fs/nfsd/nfs4state.c`) because `atomic_read(&ino->i_writecount)` is not an atomic RMW.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/nfsd/nfs4state.c:6621`

```c
		return -EAGAIN;
	/*
	 * If there's a close in progress, make sure that we see it
	 * clear any fi_fds[] entries before we see it decrement
	 * i_writecount:
	 */
	smp_mb__after_atomic();

	if (fp->fi_fds[O_WRONLY])
		writes--;
	if (fp->fi_fds[O_RDWR])
		writes--;
	if (writes > 0)
```

Analysis:
LKMM violation in `fs/nfsd/nfs4state.c:6621` (`smp_mb__after_atomic()` after non-RMW `atomic_read(&ino->i_writecount)`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -6618,7 +6618,7 @@
 	 * clear any fi_fds[] entries before we see it decrement
 	 * i_writecount:
 	 */
-	smp_mb__after_atomic();
+	smp_rmb();
 
 	if (fp->fi_fds[O_WRONLY])
 		writes--;

