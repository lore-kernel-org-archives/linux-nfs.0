Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661402;
	b=dFjoVE9cSwpQSKWiLaJTsUv/eh5iZqDctsLthckMhxYW+vN69wcIASUa1k/YFc3WRkYQ
	 9Jxst0e24CjjaPe1Whoikv8HHyEHrmV/oJT61Qr9ZO2/LehAF0FkgNXUGv250XgFgPCZO
	 ePKC835SsmWtwXNq/WMBmw/jn/+SvGkgBTmAaZ5b6MIC8Y+Ca519MyGLDKvGngs8qX2RW
	 2wkYpzXgKCBKlbkRBqmpsax2G9Cvag1vRfB2h1+3zcMAvZRd7rH3NFGsHxqM47siY1AAd
	 EUIqL3tEp3pYWLkrXOMSNiMhxUq/MDKDKOU2x0fgwjSi6x2ftoiKKKFLjWo/3XamP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661402;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SGTmJM/QjvZGSHX31VKPBvhA3lSAU12gSz37qrjl8d4=;
	b=bqpUZ17rWe8UHXKPsQRwemUghmWOPyXso/HdTPskzndH53hU3TqkDY8ZFN/VM0Uwoxt+
	 PH9E9IC0a56CAW99GnO5VP+sMnaMw5TI7HGfDqNiNMuPzN6V0Rr5XhC3N0tmXNQlQGB2V
	 o+8ss9dwmnYcKlMclmfy+sSgtVx3guBqSgFrypegJunTKvgffAOzkYP/Zd5SQ/xqqyQyM
	 dJ1pBj8yv6kFf8v0RQTEZuUYZoQenBJtw49lFFaqSWk/dQ5D3H17X0u0/mHKjBaLcITze
	 taIk3j24ZgDXk0J0/DDNUxWavSBh03pbfQ/PRo6rp7aZBZhOge/dXnxSm5kSsb7MVzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5dNyrJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE1B606A68E
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 16:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5dNyrJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3905B1F00A10;
	Mon,  7 Dec 2026 16:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661402;
	bh=SGTmJM/QjvZGSHX31VKPBvhA3lSAU12gSz37qrjl8d4=;
	h=From:Subject:Date:To:Cc;
	b=X5dNyrJL3Fg7heU+ickBODYfv5n19W3me144ipnLG7HNoiVu494OmcG12U61JPgPW
	 T+6b6e7X0ZsvResseoBdNwqYJJpg53Vu7R7lO+BjJ7aHC8MlaSDRuJOpyE907Mu0In
	 2cd1nGkPpvqCFwpAmKlky6AO6kuiIpId7SdjMxQS11L/FIG4rhLStBk0jy32K5/YE0
	 KYuod77vUx/RlRRJpuqhtd2ib2IUsgaiZbubQ13b0AlaaY/YEqLf6/371ilzwKEjJV
	 E6mVFqO2bTqS0YD0qHqTArEPt3l4ZTYJKSIpSITT3GQLuM0B0Uvkw5bCIWz6su1Fvx
	 jjn3wqykfuRNg==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v2 0/3] LOCALIO: don't recall a localio client's own
 delegations
Date: Mon, 07 Dec 2026 11:36:25 -0500
Message-Id: <20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XMwQrCMBCE4VcpezaSxGioJ99DeqjN2C6GRDZSl
 NJ3N/bu8R+Yb6ECYRQ6NwsJZi6cUw27a2iY+jRCcahNVtuTsdqpmIc+clYBEaMK2gcHD7QHT/X
 zFNz5vXnXrvbE5ZXls/Gz+a3/pNkordow3HywDs4eLw9IQtxnGalb1/ULTKzl6asAAAA=
X-Change-ID: 20261204-localio-deleg-d07d4e7ee937
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2421; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=dCRPWCs9pauOehpZ5WXLpyklDRL+1h95d5UC6U1TkgU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFuCSH5A/VU6k7WlX5ycqi4L7JdRcPUZPlo4cP
 lApwWxk7lyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbgkgAKCRAADmhBGVaC
 FQVyEADR2ZgXw87QMH4v0n4Kj6BYqfNKm/totYH1VCCXIB0kp8C21PvTvEqFv83+xQwtI4zpm8s
 3U8qfd1WkOL19sjrWGyFy/WEGFWD/5iA9jibII+BlSDPi+bXK3TRyjw6h9uygq2a6ZkW3bUKGiS
 uofla6EFihWRmysmKUYPCqM50bEEy7g1tyMhxnyVnU2ynmLEhd8HLOynCflqk2qEYS4b7Em2G8Q
 8aAUgIrX0QoPumwusQboS2bC7T63k0ZtnLjGvlvtcI9T5HRyteYIKwUGVe4pcQceHUfE08IwEVt
 tUL0K3XczHhzKQ74eVYvCjYm6Ak9yt7kCLhcxIFU/M5OcEpFN8yaJM47vQyo+cVawZZGQv+uXLO
 6SsgYHHvp8eMmIsbwajVsHPE8Z9pb1VM/rNv/swx7tsiAD/ILl5dZm5mX+nj8ksHTfusjhP1ObU
 lIdDsHNw9pW1RrsTnibKkbj2gXUXDZE3z1Qh/8sqLpmigKGlTkvaNiGtr/RGJwIZfFB2KxfLbk9
 7ui0Eg1Y+2YQ3hGZDfuDL7KTNud6z22g0nTO2Di5EoMdHBldb42PVAhDpr+m/no6LujwRZ7+hfE
 elZsFPeB9eLCcasyLy9HBSK3SnEdWMtR3KiF9k+cahSpunaULtn2KHdjifwX0qzpMMenbK4S5Rs
 NLfFP/cpaF+sSNA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

This fixes a legit bug noticed by sashiko, and I also did some rework
to make the new cache use a hashtable instead of a simple list:

This patchset fixes an issue with localio: namely that localio opens
break the the client's own lease. Because that open is done from the
client's context, we can't rely on looking at whether it's an nfsd
thread.

Thus we need to do a bit of extra tracking in the server to keep track
of tasks in localio. The first patch adds this. The second and third
patches make the localio callers in the client pass in the right info to
vet the lease holder and breaker.

This is a combined client and server patchset, but most of the changes
are in nfsd, so this should probably go in via Chuck's tree.

Please consider for v7.6!

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
Changes in v2:
- nfsd: track LOCALIO opens in a per-net hash keyed by task, with
  per-bucket locks, instead of one list under a spinlock
- nfsd: give the hash its own cachelines at the end of struct nfsd_net
- nfsd: LOCALIO opens done by nfsd threads (re-exporting a local NFS
  mount) override the request's client, even when no client ID is passed
- Link to v1: https://lore.kernel.org/r/20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org

---
Jeff Layton (3):
      NFSD: don't recall a LOCALIO client's own delegations
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c |  10 ++-
 fs/nfs/internal.h                      |   7 +-
 fs/nfs/localio.c                       |  39 ++++++++--
 fs/nfs/pagelist.c                      |   2 +-
 fs/nfs/write.c                         |   3 +-
 fs/nfs_common/nfslocalio.c             |  13 +++-
 fs/nfsd/localio.c                      |  12 ++-
 fs/nfsd/netns.h                        |  14 ++++
 fs/nfsd/nfs4state.c                    | 137 ++++++++++++++++++++++++++++++++-
 fs/nfsd/nfsctl.c                       |   2 +
 fs/nfsd/nfsd.h                         |   4 +
 fs/nfsd/state.h                        |  26 +++++++
 include/linux/nfslocalio.h             |   5 +-
 13 files changed, 254 insertions(+), 20 deletions(-)
---
base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

