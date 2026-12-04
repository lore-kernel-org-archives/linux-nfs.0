Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402894;
	b=ESQYyS0SIRKprWayo9atTx7Z8ZGTweVxSvWwgrXRN9NXSxZ2qO59OudisE24n4y4LM6m
	 BTHm4gy59iqbavvSHQcAhtJpFLfaB06KEJ+S3HTkwxnI6F5y+0uBT5rCK5chWcex1wb4Q
	 t/5/Io4QkkdJtcJuift6kOiaxaEllIAprUbhxByb5Urg7CFZUH7jNrmK+sF7NR9JzhyNe
	 kmd9+t0LSGajL+c8nLLB6EB8vr/g19Ol2tSjI4SJtgiNgA9L/+3sTFcGkS3qR1T18erJ6
	 PB/jnFbH3gpyJhFXDqUjj2P46UzvXFPyxPw6JERKns6Tg/CJxoyoCV25o2xk9B7QMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YBPzbwYm2cB/BNwK6Ou+0jG4AwJz2YKyEnQhQ0RrhKI=;
	b=RUey809gtFgChnyFf0LYmlkK1eW32wIXB63qgIWUxJyslf5D4l+sMh0/eqJt6vS9+mlK
	 yEOmx7RHmXPKLunDXMGSkVLoVRjHhwAstDgKzJz4BT7Me6dq81zTBjqkV7xV38VMvSxxc
	 MsptVGTUCyJBgctdPZnZk7XzPezPKNetvh9JdebEtCbLCPz8F8R495Vjza0bee06plcQs
	 dgB89bPv4mKGaPYCCG4FI3+4heaenPo7iH8x3+dbQ6N7uEUqDU1FpuVfLRvTDM96a57HV
	 qZyDoglzuqYW3phP1i829c34+1pj2XaU+dpu9KXKbgi380yi5baiOG+vQj1IAUSw7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bREsK3VB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA9A606A322;
	Fri,  4 Dec 2026 16:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bREsK3VB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656D31F000CE;
	Fri,  4 Dec 2026 16:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402894;
	bh=YBPzbwYm2cB/BNwK6Ou+0jG4AwJz2YKyEnQhQ0RrhKI=;
	h=From:To:Cc:Subject:Date;
	b=bREsK3VBgvlUZMep9Ia9iRQ2qY4ZKviBWCeYJCAa/KaBSByjD4uumOhRVr9s5e+EZ
	 hmAiPAUBU267os6XbNbWAgmy2nBIqpT68X3dhOTUzLjllvKntlyoEtGu0DOrC6OHvw
	 FKJYGbhmEcuGnP02o3nnPr6ilXTNwx7fkTYEVrJMYGM9m6alkubLOvQugQc8gnwJ0E
	 r4ruZpNmfJagMPmTPUwkeItF9xbCmA/DI/HbeJM+0d0kUpUbYXgr/FgDjuvY89BeJg
	 gw8AOJ9AOXWXKD++dzsxo5/8redUzNB9cnMeUrMRh1vI4LVWcCwSihY0TATuH9sqzI
	 AAjYH+nerYGPw==
From: Chuck Lever <cel@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	<linux-nfs@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [GIT PULL] Another NFSD fix for v7.4-rc
Date: Fri,  4 Dec 2026 11:48:12 -0500
Message-ID: <20261204164812.11776-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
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

The following changes since commit 1ecc5b7c95ae585042ccbf3c587897dd99e2ddb5:

  nfsd: unlock the locked parent after crossing a mount in CREATE (2026-11-19 11:14:13 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-2

for you to fetch changes up to 3e9497e1bf0c4c8b7257ce4f749315ec5c81244b:

  NFSD: Check the entered export on a mount crossing (2026-11-29 20:17:01 -0500)

----------------------------------------------------------------
nfsd-7.4 fixes:

Issues reported with v7.4-rc:
- Close a mount-point crossing gap introduced in v7.4-rc

----------------------------------------------------------------
VeroFess (1):
      NFSD: Check the entered export on a mount crossing

 fs/nfsd/nfs4xdr.c |  6 +++++-
 fs/nfsd/vfs.c     | 32 +++++++++++++++++++++-----------
 2 files changed, 26 insertions(+), 12 deletions(-)
