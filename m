Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612479;
	b=WKdT0ACjczbjYfxWSGtvbnhSY0aXCMXByGsT9S7DFFilDYyWHYrAUJRD9Lpy3+cen7u9
	 LyLSug+iVlp0qYC2hM+nKRmcznBH2VtL4Sj5CnzQT1TuMt8dXjqrDlLsTRM8/K8kZXn9A
	 CaQdS+crKsIQ5dkMfbddv9tyajDOizxae8XHRf2bJCrlsAmUzkhDcGGcPrONNot6iuSZm
	 NMytWhycH3B7FSHgXpDSO0c7cO6UXeuMuJqYRHQ8gFgQUVkYs17MAI/XN9x/JUf2e5cgx
	 qb6mtOAojzPRImKBZ85uyGNXmXlKXiSJrs9YVDuKtpAbLsp81zSlTzzbzYipo307Q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612479;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=lyAv+7xlWXM8YrwoZhA+51rP3s/IwMRuy5zBbrgNTEE=;
	b=FPWqWdfjDo+cv6tBgZ9qcWN/1ZEWDetKl1esWCY3OL+aN4o4yzfIacWTTFCI0E4Y3xIl
	 aj+1FSbfNYEo0dDo+ktA2cTr+2T3spniHJ+ys5DvRRGg1QywtoSKGki9pEKnlXPk1CGd2
	 jOfY1gTNmOePL1Nl1fVRN/0x/f2arCcjCg1xbMXvmknE5EJ3K8UA4jv4cBgKCQy/2+ynj
	 OcaWRbZ6fwo0w7U21qwPQAqUO2sMcFauOu7PEwSYEExWquj0iH/Jl0R7YcJ2Z14MI/3EW
	 HSDZm7m8cMehYMjNoJOJjPMxrYEdxXxDGNtqpHSYhVqGM745GMSug8Ug4q2fxi83TOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A95606A31F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 03:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jjRgt362szMlNB;
	Mon, 07 Dec 2026 04:01:14 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: linux-nfs@vger.kernel.org
Cc: Steve Dickson <steved@redhat.com>,
	libtirpc-devel@lists.sourceforge.net
Subject: [PATCH 0/2] Build fixes for clang/lld and C23
Date: Mon,  7 Dec 2026 08:30:47 +0530
Message-ID: <20261207030049.830974-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jjRgt362szMlNB

Hi Steve,

Two small build fixes found while building libtirpc 1.3.8 with
clang and lld on Gentoo.

Patch 1 fixes a link failure when libtirpc is configured with
--disable-authdes and/or --disable-gssapi. The TIRPC_1.3.7 version
node always listed authdes_getucred and rpc_gss_getcred, so linkers
that reject version scripts naming undefined symbols (lld by default,
GNU ld with --no-undefined-version) fail. Those entries are now
substituted from configure, the same way the existing DES/GSS
symbol lists are.

Patch 2 converts the K&R-style function definition in bindresvport.c
to a prototype. C23 removed K&R definitions, and recent clang rejects
them with -std=c23.

Both patches were tested with clang + lld and with gcc + GNU ld.

Brahmajit Das (2):
  Fix symbol versioning when authdes or GSSAPI is disabled
  bindresvport: Fix C23 build with clang

 configure.ac        | 10 ++++++++--
 src/bindresvport.c  |  4 +---
 src/libtirpc.map.in |  4 ++--
 3 files changed, 11 insertions(+), 7 deletions(-)

-- 
2.56.1

