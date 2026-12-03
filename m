Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310958;
	b=4AQ6gF3DIUiL5UncjDrbiaXacsw/LaH6AYagLxhYTaWFhvh+UjdSErBbiXb6uyFOaQ2U
	 baQX7pnGdy1bMM/0oUXbQzhLQPeej3m6qvYIZ4nfUnh1rtc6cN2kToZyQUmt2b5ixGsm7
	 FkCIF7zVM1+wOYUBC8jPDY5x5Jq0SEzjIjGD2Bad12qK+evwpP7tU+csbAU0nYYz0Jz2b
	 ygQ0Wc+z2LVoEOZLNVFrKVpzzw90adINIdWBlxu9yi0o7eAc/o5KJI1CwuzYwH8+4GEZg
	 UIACaHrqkUbw0BgHxpbzHYnDkoLgxl778pJ5JjNcfPuLnoX1CzRN+Eh/7D3BwwtKdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310958;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cH1x0E4Dt+9b/EvpHtv3LCh2qhgLJw2O9hB7ndre5S0=;
	b=KIE0Qf+LQJJqo8vlLHgglbBecoTgbWxdJaw7+z2jHAxx3ux/1ZV1qb8YBBQCZITNXitq
	 WNG0KhCslVLWWa5x6lWChjGbE8VET5hJbrEcpA2CsgNLha9bv6WdFRFy3UOvlYIaqndDM
	 Zz2z0UsaKTXjGlQvtGIReOXBVxMzYW8W+t3f6GSWEMy/rXgNYHkSJpgGbZHHBdSHZyv6R
	 OUI3E96NdLVJgp65li49AznsJgMbH9m0X5o+C+aLViSWu0j7b2sW9m2Fci3J0+Cs7TijJ
	 8FsNOn32knCYmWkt/LL75XwJynHyhkFgwkg224S7M0njSXifu/hAJciIbYYancJu8xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4NXuUBx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AE0606A335
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 15:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4NXuUBx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349441F00898;
	Thu,  3 Dec 2026 15:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310957;
	bh=cH1x0E4Dt+9b/EvpHtv3LCh2qhgLJw2O9hB7ndre5S0=;
	h=From:Subject:Date:To:Cc;
	b=N4NXuUBxEpgTCPfSwhuZgNWU8+GRb7iIynizwKW77UMnNI2f/8Z3UcHoV1z11N9xO
	 cq109RzmALa8upoggkKVlvb6v9z5pv0J+/8X2vkIEIeHRp0cDjcpar+riGdigxdcmx
	 JqZy0Ai0iss6Mta5EJPS3IuvxVX/aR+I8RWq+/haccaUfw0He7K580x333XwHG+v77
	 au+FDzdbIVce8K7YYDqaKjANmPJLG8nusEYLxTGSBySU1dPSG+4w5vpF5ZKKS++ecW
	 IHJtBL79vOgzZkxYJkU6yTqaCz0y0+bGZzJDAOAIKzqFWTyjKzKAG4rR/p/ta/TKLF
	 ISaRsA6Om9llA==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/2] pynfs: add tests for CB_NOTIFY_LOCK callbacks
Date: Thu, 03 Dec 2026 10:15:43 -0500
Message-Id: <20261203-cb_notify_lock-v1-0-9f18fbacc50f@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3eSk+Lz8ksy0yvic/ORs3SQLw+Q0YwMz46QUQyWgpoKi1LTMCrC
 B0bG1tQAgnuqfYAAAAA==
X-Change-ID: 20261203-cb_notify_lock-b81cf3063bd1
To: Chuck Lever <cel@kernel.org>, Calum Mackay <calum.mackay@oracle.com>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=684; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=pLTOlyyL/IW+uOkgr0wsW+P1tLTflJ/gLryrENcZtFw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEYeozezYNbvqNaPDeMTO5J5K9e2J32rPGqUTl
 CIKW0aZ8buJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxGHqAAKCRAADmhBGVaC
 FWXYD/9hvCAzgYmPdq68kSa0uE+gHM4Pg0T9aLCKZ6Qj/jAcGi4p5gMHhLIGiWM3FaquVwjHOr0
 dNyXCuyIJk0Ctg7MU2LArR+SZFf/6r2mCcNDCNuF5g8RO0O+e1lT8fkv9AvIkoTHxrWcy/hG5cg
 5aOAH6fcrkoJPDiTk9iKpAeL1QtW9Jc3JxZkke7zpDcaGMCAkf359XC/67XJGCDHBv2QL9iWzhK
 pYaIgSxPewz5UCeHT/3ocZfxFbP2vBh0rT8X1EAZ4CtkA09gfUQG/9nOdF3NKzl+Rz8Ddsw0qjn
 kLuJHwcMAraR/Ht8+v+sZb9wX98T0l7eWsXXegSvE+50Kx5yxjqKLx7eejZTiYnpNMB7ADkwCDj
 M0/hU0PMoRLJ2WyMfy3LWRV+byKsiQcORyhQOY0Q1pDCd06AIa8icLHZYhn2iphPNdWf38iCuZN
 k0/IUYZZ8LQPfF29KSw6z14RbkdCfbHYCJpySVvt7vtYa2KGY7Z8DmMOFp6QEDaOpRuznskAOnU
 j/w3PhiWIV6+/L2Bcg4Wr+1o8oc04aGgKjy1r+N8XMmeDOFyI1pVmkwuIXlKpFbD13GqVgXfMNU
 HY5joMxr7ARTiOHcZluTD/Q9hCZ7l3M+GtD6rgeNzsvOf2ioS1rIgsf5teJEdMgsqfP2mDCMIzh
 bf7pMJUpTx5HhZg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The first patch fixes a bug in the local pynfs server code. The second
patch adds two new testcases for CB_NOTIFY_LOCK callbacks.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Jeff Layton (2):
      nfs4.1: Fix byte-range lock conflicts and LOCKU in the server
      server41tests: add standalone CB_NOTIFY_LOCK tests

 nfs4.1/nfs4state.py                 |  14 ++---
 nfs4.1/server41tests/st_callback.py | 110 ++++++++++++++++++++++++++++++++++++
 2 files changed, 115 insertions(+), 9 deletions(-)
---
base-commit: 111dff5b2250eebb24546f8a9aa3a6024563e1a7
change-id: 20261203-cb_notify_lock-b81cf3063bd1

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

