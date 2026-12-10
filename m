Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908236;
	b=Yzg5QngiV0TqfqqMBglzO5128VjPJqn/Ojddsq2Q3rtWK4gtTwfkv69detdma5nQTl2k
	 NxZRSvQITyE2ICvq2jp6fim73q1neKmvqB7dGy05RR2HnPfwUtaEV8T7PjkkxQTRNDTFL
	 pKOav+gOodONymUVZnelZP9GbIgy4yvHOHrtVxX/4vfaGyIGh0cze2sh7wM/NTFAl1gbq
	 tQNQlvQsVlJFO6mCZbKK+iCr2lIC3EtAqdoEMacKQb/DIiUJuEG3fre42VAeN//j5OOZW
	 DixqG2XYVfs0NeWDKtwMHG3cfnKwnMB+eGbkwTKa39cI+z5T6Xt0SSIiOYodhNZ7l3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908236;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DCTL9BbBtV4oang7q/ukdbtyqzAuEVORirVrEAHXAyM=;
	b=DrWzCwHkk31c2XE100X2CeK03RNguuvjPNxj2L7PBdI6Si+MO4OQ/LVC90CC2H/MfkSi
	 qX8sK4eloirgcIkQm7+Wjb3imwwkyOEyw67ma0C1aIVJ6WCz7gFCxNrelpIu5qkDuQLho
	 DNX1ovdCzaCR3xwjUvBplGCtuCpeFpzG/zlMcWU5Jo64Rx+rU/eT4knHzopuj7CcMGaNm
	 GlRP/wgPYaIP4mEvpRgZexZFVLjXdMIN2fPGYVLgkcpI97Iz+UAypvACJ4RByvmTAkZ5M
	 KzRMXyfc69sZLxWLCpjlVoDmpDcuon0hjcc0lKVUux46poDXJ/BuN46voK5sJ30PO+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nr4KpM/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FE7606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 13:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nr4KpM/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CEEA1F0092B;
	Thu, 10 Dec 2026 13:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908236;
	bh=DCTL9BbBtV4oang7q/ukdbtyqzAuEVORirVrEAHXAyM=;
	h=From:Subject:Date:To:Cc;
	b=Nr4KpM/Ta19J7ZpM1qo6jGYQ8ZL/L1Pf5GiXmX/sIc0lLW+jCr8RYAWokdhFDP8CW
	 PRUVEHD9y129ehsHkkZ6Xf83q4qnUDVCaIbmOvPnTAFiDa3FuSxNmLX+AWZJ4lwjht
	 vrVaZQAl5BkcdRCXPRyTtng9/j1oSOQQUUyEjNPx1hYU6ZES8kAj2LUQEb1TJw+L73
	 1OdHt4NhfBuvWzII6WVckknxTIejH9QfkeTcwVm7uFlzOQrALK4+mGtsh2SaccvjyN
	 pGkOoJ3FnWeVuu9O79UK9vwhEmroVp4giPFZOJw0YctHjEtGoNUGn7PUV6TZXYqinR
	 ZmGfsn4TkrVtQ==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH v3 0/3] LOCALIO: don't recall a localio client's own
 delegations
Date: Thu, 10 Dec 2026 08:10:23 -0500
Message-Id: <20261210-localio-deleg-v3-0-e5f34f53310b@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XM0QrCIBjF8VcJrzPcpyXrqveILpYeN0lmaEgx9
 u65XVXQ5Tnw+08sI3lkdtxMLKH47ONYh9xumBm6sQf3tm5Ggg4NCcVDNF3wkVsE9NwKbRU00Er
 NqrknOP9ce+dL3YPPj5hea740y/uvVBoueGvNVVtSULQ/3ZBGhF1MPVtShT65/uVUuSQYJwE41
 3zxeZ7f4Rp1x+oAAAA=
X-Change-ID: 20261204-localio-deleg-d07d4e7ee937
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, 
 Weston Andros Adamson <dros@primarydata.com>, 
 Mike Snitzer <snitzer@kernel.org>
Cc: Anna Schumaker <anna.schumaker@oracle.com>, linux-nfs@vger.kernel.org, 
 Trond Myklebust <trond.myklebust@hammerspace.com>, 
 Jeff Layton <jlayton@kernel.org>, 
 Anna Schumaker <anna.schumaker@hammerspace.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2900; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=F5oKQyXBkX7AaQ4vFV+Wh78ibUbzCc+dD1uqioYaTQg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrGqTGNuSzxuI4RVFmqkbk7T6MkwauNR+PG9SzQ
 v244iGHNieJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxqkxgAKCRAADmhBGVaC
 FfviD/9BQRSyfN+enORKGdPKSBua2vTEcuZZHJ6XvEfKGDARBL/qm9kYVmrX7UH6qmIdlkI02AK
 KCgcLton8kLGYew8+w++JoiIbyMl0iNHYvOXrRsmQE35QxrbS+opNjmTDYYV4bXMOU7q37DKDgF
 llvGenC9QAk8pwpay7JZFKvljWie85tEFqxSPvF70zdfalQ0zvnvKp3Q4MZ2AsK3pBqyfV6ZTvh
 YiYCijEU7k9noGOds2hFAWcmu9BvsV+7k8UpFtjin1/4OJZZONI6cxLBvsKXcJQi5dtEg3u+h+o
 2gGEpqPiOGdueeHXus+Fkfoc4wJ82U2k2p8D+pPjhViTdnSiJ3pSOui8GvEeuTmiAg4b2yqPzhk
 YOYvqrIkfiqamQozQL7ooeloertytxx+E3E6a7f9LHmkrnQnGk4n4Gyw4yt1eAqbbS2f4VmxrL8
 Pr6dRwZUcT+K5cBdM1XBGlt8rT1mqD+DSDL3gofB+dGxC/0j9VPzPKtveqZ8Bo/wwuriPGkAP37
 vizqbMN8yW5pClx+nsXpyyRAxSMwWft9QAiZVj9Oik3KgaxmzzS8S/s+sOcD6tSW4ct7FI5BBG7
 h2fcILAXji7wNtTIOcJ6csFSuHCX2EF/LHkW7FbhbSJDXU/TTeoViC7cNQfLUz50RE6k8AIYOJ6
 TSyeV2NJV3wmwYg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

v3 just fixes up some issues that Chuck and Sashiko pointed out.

This patchset fixes an issue with localio: namely that localio opens
break the client's own lease. Because that open is done from the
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
Changes in v3:
- nfsd: record LOCALIO opens with a client ID of 0 too, and make the
  hash global instead of per-net, so an open nested in another one by
  reclaim doesn't spare the outer open's client
- nfsd: mark a WRITE_ATTRS_DELEG delegation written when a LOCALIO open
  for writing spares it, since LOCALIO writes bypass nfsd4_write()
- nfsd: no unlocked hlist_bl_unhashed() in nfsd4_localio_breaker_end()
- nfsd: retitle the first patch, which spares nothing on its own, and
  drop its Fixes: tag (the NFS client patches carry them)
- Link to v2: https://lore.kernel.org/r/20261207-localio-deleg-v2-0-32ecf3eeeff1@kernel.org

Changes in v2:
- nfsd: track LOCALIO opens in a per-net hash keyed by task, with
  per-bucket locks, instead of one list under a spinlock
- nfsd: give the hash its own cachelines at the end of struct nfsd_net
- nfsd: LOCALIO opens done by nfsd threads (re-exporting a local NFS
  mount) override the request's client, even when no client ID is passed
- Link to v1: https://lore.kernel.org/r/20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org

---
Jeff Layton (3):
      NFSD: let a LOCALIO open name the client whose delegations it spares
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c |  10 +-
 fs/nfs/internal.h                      |   7 +-
 fs/nfs/localio.c                       |  39 ++++++--
 fs/nfs/pagelist.c                      |   2 +-
 fs/nfs/write.c                         |   3 +-
 fs/nfs_common/nfslocalio.c             |  13 ++-
 fs/nfsd/localio.c                      |  12 ++-
 fs/nfsd/nfs4state.c                    | 169 ++++++++++++++++++++++++++++++++-
 fs/nfsd/nfsd.h                         |   4 +
 fs/nfsd/state.h                        |  30 ++++++
 include/linux/nfslocalio.h             |   5 +-
 11 files changed, 274 insertions(+), 20 deletions(-)
---
base-commit: da690fd5a3355094a20e385ed08a294906277ffc
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

