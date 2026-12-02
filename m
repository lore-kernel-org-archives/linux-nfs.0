Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239552;
	b=th5e4eJC1RtCuFoAuf1OwuN5dnwHfDfJQX06iQkHlWWzyi3Bi6oZoyELUY+6A/tFLCns
	 8mXQqlEmoeu5eQGmkMKnu4+t60QKsntrKUp69nMLybg4XS9KcRovB5phWSx8mBt5dczKL
	 lAanPe3m2e/Y/DV5GO/5t2/AtQUbUdyZtgceHUNIBoEqemcSc3aSyVStZQu6rYD98ynbF
	 qWQ9z5smX0b/dXPflI0IgGYVn8xXWGYkbgR9X1X0kovekgTzxOBXTl1vwhRa786pAq+DL
	 VYfJK/v4IpSVrCE/PdOMp7jrYTIAHTYMj5u5dVoLOP7zp4LELYflpBXnGRDiNQvepZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239552;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P6lPkD5BWIMIxsPDF8gUsVZ70bRUGY6YWMLJ3L+2ZoY=;
	b=n5dr5fXHkv3tpMv0bo8TZEatCBMfatc4TMcJ1JY8v5bNzWtKBiG23Y2nptZ3BDEaZPP+
	 zHfZn6o8qAtSoJmSR2Sof8YLTFPKfN9pQ5RUYciGQbtPonNR8qhHJhL75pAKF+oP7VguZ
	 0zyAi9bVo2ngfTysMwWq8BCQlAPVFx1T4ZNSkZZC64IdoaMV/AARdj2CtRzN2CNn0Gfev
	 xqoMRHgMpJY9Pn3pFvtor9wUw2OnDbg5ZNRpzFvJhTaUMQd8J6Ih1JjEFDqJTRYRisbac
	 CD26ZB5Lr0K3wY4myUZp15gN3yJ+bX/9V9x6hARxFqhZtls+CSGIe769muszxt7xE6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk6LU40F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75177606A322
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 19:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qk6LU40F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888321F000C1;
	Wed,  2 Dec 2026 19:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239552;
	bh=P6lPkD5BWIMIxsPDF8gUsVZ70bRUGY6YWMLJ3L+2ZoY=;
	h=From:Subject:Date:To:Cc;
	b=Qk6LU40FkFHWZE9/BgY92bijRavA7wFAQokiFjVuzB/Cl5kgSKuux6/bui1CB7QVP
	 4XZ9b7CV7m1EgxvJ+lk6m0sBTt5gQPL2CjQsq5xXxpULKr+804LElBT2iSSQqYDvoz
	 M45flpqI/1y6AazULgwZJ8sP4+AHsdsXkGRdgxTeQaDOLUwbE2uRHMizpDxzbo+Ves
	 VMPv5UifCxStPkCtsNiRAohxg4r8dhVb5avEGiXrz0kL4RiGTCB0L2x9Q2/we3x+YI
	 15k8aCr/7EmZnuxpmwdMD9O3hvnTdnbeQXavfFuapo4n7mUVg/DIe6U7zyBOnKrgmB
	 E1dDznBqW2IsA==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/5] nfsd: more fixes for delegated timestamp issues
Date: Wed, 02 Dec 2026 14:25:37 -0500
Message-Id: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2LwQqAIBAFfyX2nFAejPqV6GD6soWocCMC6d9bu
 gwMwxQSZIbQUBXKuFn42FXauqKw+j3BcFQn21jXKkzEhnSJWfiBmOCtdw5d7O1M+pwZf9BlnN7
 3A1CoVWZfAAAA
X-Change-ID: 20261202-delegts-fixes-ca2a66e7d92b
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1203; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=eExVaunS2r9gKHJimv7se2bzvr3MbUODruKxG64uu0s=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEHC+yfYguC9lsX6W/cwBKwiyrj2o7ZYZDHCR/
 JcYfaqEvBiJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxBwvgAKCRAADmhBGVaC
 Fe+SD/0dhxTqeIsQ8mwrhbJYOvWEWjXR62DnE6wrSocVehWBFWZDXbfT7y4yQKv5KBpM+k9eKZp
 NjBBVPtXZ0kbfeqf6aZNYw6Sqlw7gMiZ3dwTzL6bBgDs1pg04ogRDanK3HXH7n594uPymgg4BHy
 luKQ7BBk0nn/vqdpiWiemlNq9OxW2HM9d3E8+31ocS6dE/VG69IsJy9KLIU+NTWtuTzF9YD1seP
 MLQooKVi1WqV2Z6+3jhUdpdsLshfXfFAqoxyWVXCc7SxuDEaNVr1MD6GfkzH3UHQNwce+sTV9lf
 CKTBqhvjdWZ5ZUY9BCkT1Z3fcJRgK2pvC2UhH4YAj3+bw4VUb9hCskf70AO/dXhMtcuXzvBcEkU
 Dpy2RywWpij+TLU71S05MGw8yjBgYloquETPdCBxa+uQf4qotW+Hswc6Z1Z4As/+YMtDGayhGOg
 bdzwT1WNrfKhSPDyMeaqH+/w/KjWkWUzDzR8G7IFfsL9FdjJ7+cTI7YM/b8lY8u2GsvR5LknNLP
 ZBS3WyiAqIjJrsZR+4Etz+IPwByb2yejZ+XNCsFUJbpJqZ3VasHgJaNE2ic615MHYaZoSIN3PdX
 GfDFQRUstwOiFRodgqTlvBvN6ACv/jleg/Bp7b5O6LeWzZfxT9OfKgCgQgmcvu2bvSMPsBldORm
 AfUYSrkZc+hUDUg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This fixes some problems with delegated timestamps that cause some pynfs
tests to fail (in particular DELEG27 and the new, as-yet unmerged
DELEG30 and DELEG31 tests).

I'm still looking at a rework of the delegated timestamp handling to
not use FMODE_NOCMTIME, but for now I thought it best to fix up the
known bugs as best we can first.

It would be nice to see this in v7.6.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Jeff Layton (5):
      nfsd: skip the owner check when CB_GETATTR applies delegated times
      nfsd: report vetted delegated times in GETATTR replies
      nfsd: don't reapply unchanged CB_GETATTR times
      nfsd: check for unchanged CB_GETATTR times under the shared inode_lock
      nfsd: apply delegated times from CB_GETATTR when change and size match

 fs/nfsd/nfs4proc.c  |   8 ++++
 fs/nfsd/nfs4state.c | 119 +++++++++++++++++++++++++++++++++++++++++++++++++---
 fs/nfsd/nfs4xdr.c   |   6 ---
 fs/nfsd/state.h     |   3 ++
 4 files changed, 124 insertions(+), 12 deletions(-)
---
base-commit: b2daead2d7c04ad2dd2fc0ad06a130925bb18fcb
change-id: 20261202-delegts-fixes-ca2a66e7d92b

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

