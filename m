Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477033;
	b=jCmA9RGPE/L0sbusGQNYWWxrfzqpoPASJC6IararzOOy0NP5n/bhTzhHV/u+7cJXwyun
	 5JKlwwPt9+rVa9Mtb1KUwDOv2OQ03jWhai3BLEK/4+PVxFavhMZhWA6WYA/Lxeafg8aju
	 FU6xFPSXsG+tDrcHwxw2M78Z+H6PUNCh4mAbJTvDxXayr2CIvP2K/3tYbWKcU8Dxzc2zM
	 JXMahBitlJy+4xnamoy1Z2oyW8gQUpb886sL8Fo1NlBUt3/KWJvek/fsepRWz7KwfOp6O
	 G8s95yxVelk1HG/5QbKjQexwg8boPlECKSM64uJOg+0ndNs0m9l2XMn//cBUUmIIjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kkh+n6nb6KqutjEOa7v3kXYNHw5rPCaHAieOI54WxoY=;
	b=0qwhGB8t+UCYT0mTULdY4LV/Slk1cpaTyiy9W+ihCbr0OF7XiX3vLTyZ/rbf5jli/X40
	 d+QbePCC0f9GjBCCCGBhFga1XaO9lbImqonaCWHcjH7QFKN9krLIbtElvTm5PG8fUN52g
	 LS8WPsg7602mtyWWAbjL6MpakBEMYW86YJt6UG5kFsEb0CCJJdQaiNJNWnPJrbUBOiufh
	 hwZ7L4zLbawnveR1EeiO/u9mGEB0CzZFSfIGGmDf26othGgt+XEj0uIfd78+sXB/hEQkp
	 f9WcoJUsngt87xd4QBbYpI9M7r7MJhHNGK8DqFsCBUq74y7wdYKjTe+JQlKrv6aKJvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWXuwSAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC27606A31F;
	Mon, 28 Dec 2026 16:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWXuwSAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC90E1F000DA;
	Mon, 28 Dec 2026 16:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477033;
	bh=kkh+n6nb6KqutjEOa7v3kXYNHw5rPCaHAieOI54WxoY=;
	h=From:To:Cc:Subject:Date;
	b=PWXuwSAZpJXkIUtpV+5cwDGs5FFw61UqV3HH35Vk0owByEQycXXrV4gBy7y+p7+Sg
	 AOmzsTB0BFmh4WUhPE3E6/BsI499uQJ9QLrEtkX8C7UrEvhbjKsOqbjgKI82PA4pfh
	 NQufxt4LeDsYjJh1VFsKKmFYgvhBicIsprH0xUuZ1UCzLh5GlvYzSPI2WqScF9YU+n
	 qhseKEV7FFSnGuMPiyoNrDj55TkKnjBWRcDc96l4RgRn+3Z+yEMaurB/0kzY54tO/4
	 iYWjIOIo7jnul7wXD/iTTu5hZ1JL/GguiqA7C+xKcxZNdmwU9+kx4YTKPCt09MdcpT
	 5PNgylqY9v1tA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [RFC PATCH 0/3] fstests: test mounting NFSv4.1+ with max_session_slots=1
Date: Tue, 29 Dec 2026 00:57:07 +0800
Message-ID: <20261228165710.2851876-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

When an NFSv4.1+ server rejects a CREATE_SESSION requesting a
single forechannel slot, e.g. with NFS4ERR_TOOSMALL, a buggy Linux
NFS client parks mount.nfs in D state in
nfs_wait_client_init_complete(); with the kernel fix it fails the
mount immediately with EIO.  A server may also grant more slots than
requested: RFC 8881 Section 18.36.3 permits the server to change the
forechannel ca_maxrequests value in either direction, and the mount
must then succeed and unmount cleanly.

nfs/003 (patch 3) covers both outcomes and is aimed at the kernel
NFS client fix:

  NFSv4: fail cleanly when the server rejects a too-small session
  https://lore.kernel.org/linux-nfs/20261228135337.2800154-1-zlang@kernel.org/

It also exercises the companion NFSD change, which raises a one-slot
request to a two-slot minimum instead of rejecting it:

  NFSD: Require at least two slots for new NFSv4.1+ sessions
  https://lore.kernel.org/linux-nfs/20261228135211.2799814-1-zlang@kernel.org/

Both kernel patches are still under review, so this series is sent
as RFC; the test carries a placeholder in _fixed_by_fs_commit until
the client fix lands.

The first two patches add the small framework helpers nfs/003 relies
on: a shallow test mount/unmount pair in common/rc (to drop just the
upper test mount so the test's mount issues a fresh CREATE_SESSION)
and "at least" version syntax in common/nfs's _is_nfs_version.

The test was verified both ways: against a server that raises the
slot count (with the fixed client) it passes and unmounts cleanly,
and against a server that rejects the request combined with a client
without the fix it fails with "mount with max_session_slots=1 hung
instead of failing cleanly", i.e. it catches the hang it was written
for.

This patchset is based on fstests for the new NFS architecture under
development. If you want to give this patchset a try, please see:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Thanks,
Zorro

Zorro Lang (3):
  common/rc: add shallow test mount and unmount helpers
  common/nfs: support "at least" version syntax in _is_nfs_version
  nfs: mounting with max_session_slots=1 must not hang

 common/nfs        | 28 ++++++++++++----
 common/rc         | 59 ++++++++++++++++++++++++++--------
 tests/nfs/003     | 81 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/nfs/003.out |  2 ++
 4 files changed, 151 insertions(+), 19 deletions(-)
 create mode 100755 tests/nfs/003
 create mode 100644 tests/nfs/003.out

-- 
2.52.1

