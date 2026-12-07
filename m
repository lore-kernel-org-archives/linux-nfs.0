Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612485;
	b=dikRIAUYJwE8vXdEvEktKUraCrw2hILy69Zj+2VJWFcPJMbxukt9+f4lPqf8+w2zp/Fh
	 o65gdFd3mCCDNwf420Ma2nnbsPm8MjZArBbOZkVhNtxH3tfKk7xV4T5JchY/dzEXkKokL
	 pkFZJ/+PrsIefMzPd+C86oOgfoRm+O8VWDBzr8q63IpK0rRHc8f87hSkWx/FPZV8HDE5M
	 P+Gfq7TAfh74yszr3dbofvt7I+wJgYxGx4iSIbT0xDP+ReptS+R+kOMkah0GqNS04g4us
	 2SZOltZDLUQZ0y2f7R7DPaVgHY5UyRmwbbr3kFgx8l/fjkTZzXK2uITnmpcr7wW0/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612485;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=WCKOPc1J4tYckc7FhywZJGnt8OPjqw/NtLzbo3k9tHQ=;
	b=dJekV27ki41WiKhfE6W+c7QuhMoORWMI+XWSzUINo2woubx5Mll8bWnuUDk94F8oq689
	 y1guZedUKV58AmrTILWZRhblHVeBttg4l3NQn0yiBdtilMqcXaVXMN5WblQxPPd/V3g+Z
	 YqSf44SGJzWP9Kf/SaiEsyW3vcFaUqxSIAL24sqa+WFjJ9XhVxOb6z2iES6+w2hqJ80cU
	 NuZh+tUcUHSBqvHK0f3XWY5AQ9mxyI2PSVx3rXj+pilqKDQ1H4v3FZx3v8pdovnDn08W3
	 xIhUqG3KpujIQ6cfqpSQ9NP3gU4pOc+zB9XkbUMFuQzCa6qfe5me9d/SytjdUZdkeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597A6606A31F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 03:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jjRh05h2NzMldx;
	Mon, 07 Dec 2026 04:01:20 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: linux-nfs@vger.kernel.org
Cc: Steve Dickson <steved@redhat.com>,
	libtirpc-devel@lists.sourceforge.net
Subject: [PATCH 2/2] bindresvport: Fix C23 build with clang
Date: Mon,  7 Dec 2026 08:30:49 +0530
Message-ID: <20261207030049.830974-3-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207030049.830974-1-listout@listout.xyz>
References: <20261207030049.830974-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jjRh05h2NzMldx

K&R-style definitions are removed in C23 and rejected by newer
compilers.

Signed-off-by: Brahmajit Das <listout@listout.xyz>
---
 src/bindresvport.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/src/bindresvport.c b/src/bindresvport.c
index 7b2056d74d85..bedcd7afa61d 100644
--- a/src/bindresvport.c
+++ b/src/bindresvport.c
@@ -57,9 +57,7 @@ extern pthread_mutex_t port_lock;
  * Bind a socket to a privileged IP port
  */
 int
-bindresvport(sd, sin)
-        int sd;
-        struct sockaddr_in *sin;
+bindresvport(int sd, struct sockaddr_in * sin)
 {
         return bindresvport_sa(sd, (struct sockaddr *)sin);
 }
-- 
2.56.1

