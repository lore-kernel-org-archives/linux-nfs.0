Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411322;
	b=aggAYeNg2gakAa9sekc9XJqwb/5OydvfiSfb2B7zzrzgLZSgS4gtX6142ntgtyv60MmJ
	 HAyaYwGMkF5kd8n9L/2mhTBs5z2ZseO9hIBJUFZaLntqBBOWx3m8SNqqL0SF+AcNy0IcN
	 vvbq8yecVXzq8j/NJde9A5F/WgM/2eVuHUZphwCiUX9rVTzmViIUvCFyZ/taggmtdhsWd
	 oA8CU0JXERAQrSGoJJUMk4QJezuWgeSXrq0dozmlY6pCM5XIo5uXFXtvXKiNnRIREMFXP
	 CLSeZaxC/msjWwjRFOZXocQBhGUChsBckfZ9DWsVMlMV8sI+t3chla/N0cqfvteggPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411322;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s7xg2bR/Mf6R+QBqlJWR3dXiUHafVtpqpFd6XBlvSAw=;
	b=Hs4A+FJM5qa16bdPupSQhu29g9FQBKgRMzGCuH1lYJEU4bNJKWPeSm+YVV3sT5bbBgI/
	 Z3HUHfeiLOdxnduRJi0+OZ29Ysyq+uXa4Lk5ZH9GBUnehb3oAcXMiFRtC+1xqrvSb6aw7
	 mjP+9lxYcfNZrCASvbWFLPyhcWGfHwX2TOuu3/YQZT1BJpzugBEJmWJm/ISjv0VJpvk7v
	 pwuhJQy+ujyadKMuPYjsuNtuUeSjnePv1la0eHhR0ROqDyGQLgZ8t/xtLoxJCxFQM813g
	 sBjXXjMpD/royCYgAyoq0c2u8C5Ug7tfH7NCMONmf4ZFiFC9jA2F4kj28FHcYoDWLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP7cd7DV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBF0606A322
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 19:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP7cd7DV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52921F00A06;
	Fri,  4 Dec 2026 19:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411321;
	bh=s7xg2bR/Mf6R+QBqlJWR3dXiUHafVtpqpFd6XBlvSAw=;
	h=From:Subject:Date:To:Cc;
	b=QP7cd7DVOGkQGz7LpSFFBnNkHVorTpiM2XMzkrdSCF2I40uuI+FXXoObt6Gc2LaXq
	 hNqzZ/EY6wYnX1r9NApAMNtiIfxhz5iWwBSMTBTWI3w2T9nuLOmIcDm78QHyOobxm+
	 A/0K22RHroX34Unw5xfvG0g3X07Kt/uQyKxr4lz+EFKatr5PMH/7Ou1YjTPMJscbXs
	 ENyJQQse/gc2roLN2SER+I+l63Bh6AH3Xzu7jWBBHBSRTo5U0tyJoDoJgyBcO4G/OC
	 duqUblYM3aOA/iwLdeYrhazD8a0AFF2d8u37aUo0iVtwfA7KL7ZPRCk7Z+EvGIM4Ji
	 FZ8OiYG+r/3TA==
From: Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/3] LOCALIO: don't recall a localio client's own
 delegations
Date: Fri, 04 Dec 2026 14:08:24 -0500
Message-Id: <20261204-localio-deleg-v1-0-9dcb7d24e425@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBRF0a3IHyeoRVJbiQair/ogGQoRhHtPG
 p7BvS8VZEahWbyUcXPhdDboTpA/3LlDcmgmo8yojRpkTN5FTjIgYpdB2TDAAlNvqTVXxsbP/1v
 WWj9BqmQeXwAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1783; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=nbmot87PIQeBsbq+oUbYclWS9kTMW9c5ERsKkjsO/fw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEw+xj/KIxTuV/H05bt/hMPe6epakAKCXYxJQB
 H/XBbzOfeSJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxMPsQAKCRAADmhBGVaC
 FXwrD/9+HYgkQrtEg7tF5pLpMteasNA5O4Mo8p8XzLRq2TwY4vCRwbnvltkJeTyHkq2mAEYbnC4
 GH/a3oA+wPoxaNGspcb1Ls5VsrazwsiTQ7+pOKYwEmXf9DXE88NM/YE6jar8byFtHq5MEhcCojY
 DElAwBcaHMLItUQg4FjDzqgZS8Jkgx4Sry67K3uE0HHGjWuK4FfcsC+JWTo0bYPnKWuhdpWm0Qj
 bHL5d6xiDqWnObZAD5tlZtpppqw8h9sGtbzG8f9gtVipGHkF7I5Jorans3Or86q5EwPga7GdKau
 s7t2HnbS+s+9/7EZINLbEGpdEID9wJS18DBOXfsxOb6Kh0S8fhVF7CQSp1nzmqkkg6dy1h+V4Q+
 5p2q83s/+IOTQW/chM9KJnwinuNt0jU0ooHhk6iDWv4T76z43zVTWvsv0eFNnbuZyhziiXUsTrK
 b8mu7qsmEEDInzo8akp4BZjbaF3t8PIbGJdrpw8PC6D8hRLDPivDjG6pUr2GtwFOOjZM+z7xqoO
 D1GJRtZmGdHLYFQCXBkG6BlhUnQ1Ekf2Dx3nz6CytmyOEz0TYyuB80sL0N6NEV1v2okyoiot6Fj
 yJr2pMJdT3nv9QUFQvGnhtnzajah3uNoZoP2y2d0Lrq7wWs56EYOLXZIclFsnOoItRCa3IhxHRr
 MfLqKYs9qTEf+mA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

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
Jeff Layton (3):
      NFSD: don't recall a LOCALIO client's own delegations
      NFS: tell nfsd which client a LOCALIO open is for
      pNFS/flexfiles: tell nfsd which client a LOCALIO data server open is for

 fs/nfs/flexfilelayout/flexfilelayout.c | 10 ++++-
 fs/nfs/internal.h                      |  7 +--
 fs/nfs/localio.c                       | 39 +++++++++++++----
 fs/nfs/pagelist.c                      |  2 +-
 fs/nfs/write.c                         |  3 +-
 fs/nfs_common/nfslocalio.c             | 13 +++++-
 fs/nfsd/localio.c                      | 14 +++++-
 fs/nfsd/netns.h                        |  3 ++
 fs/nfsd/nfs4state.c                    | 78 ++++++++++++++++++++++++++++++++++
 fs/nfsd/nfsctl.c                       |  2 +
 fs/nfsd/state.h                        | 22 ++++++++++
 include/linux/nfslocalio.h             |  5 ++-
 12 files changed, 179 insertions(+), 19 deletions(-)
---
base-commit: eb76c146d6facf9588b6c1da360e2db41cdda335
change-id: 20261204-localio-deleg-d07d4e7ee937

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

