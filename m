Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801189;
	b=EQwopv8GCGMdhZd9Cww1sIXArkOcDWKx8+36+CMNuyX/+ua7EL1pyW/vTRhNbImxfFN9
	 u9rtREJ0aLOMsbM476DgGOO391MRkt44YNcmp3D3A/sYSvzNihGHBH7nm8ta3THZGWAaQ
	 qYDSwNUasVHqHgqgNO8mY5kfToW32zdPI5MjgiKFdxHeMIW4gClAz4cr1aoJmjutQE3ZR
	 7BwQkDvsVskqsHQEX72VFvWAunlEXRzfLVAvXogcnUE3Tx5/SkWJqACJvJL/qqiCVDYQb
	 S3p+9WuwhygJyJ+we1hJAqUogSae8baDXz2lzI8L0FNOsMBOc8fZd4tzHpkU98TuELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PIl6UdwWfoECK2LO/nP/VOJrKXcKx2ARbxxkqK6x+gk=;
	b=1aWSTC92cCHXQjyKR4M2cA2/LGUZL17IZDUl4BFCQkklQOnKXFkO6fAb/4KZTNJPMta6
	 VqQcU4flZW8W/E/7skyVb59AdCgG1HwRaonKUITNOD2RlHW61JRHHcdnGEnJCbkiHrJmN
	 qvct3o4AWyiOMOs1JCKMHcBu3UzONPHbhUskByohEGIPnCGSoFLwPInEw8boJtOL1A1th
	 2JH0QjgjgCA3MYiGI52zw8A0lPNGZ+s/rwbEqutZes9Tze69kmR55lynjQBWttWjLu6Lw
	 skavQvfCI2p3GWgueJRToG8YBFe0wBGhX5ZSlA07FZCJeqtwk53WDRM8V753sLVvbSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+lp7CJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C18606A31A;
	Sun, 20 Dec 2026 21:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+lp7CJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07BD91F000D9;
	Sun, 20 Dec 2026 21:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801188;
	bh=PIl6UdwWfoECK2LO/nP/VOJrKXcKx2ARbxxkqK6x+gk=;
	h=From:To:Cc:Subject:Date;
	b=Q+lp7CJONdCtbu1Z1ynNWnD+wR1eyYW6xjNbRC74UhfA8jga6MuMw2hPeeEu/su0L
	 Wn23978+/RZdTYVh4jVQwMaqLKBbaV+YvwTEDc9vGs2X3Xb590bG4E0Z1IUWM37tAz
	 6b8jNWMTHeTfDGue25iMuZtRbosDzNp1aWvLlHfIceQ4hrpXoLK2iNmDgb5fQvOxy3
	 3aUTqAXloi++2U1nEpfUHtC18VDCD3JcXYhzBK8AkJnZtlYpI4VqfQdr5I1U3FAtMc
	 8K6WqYCvaaP3BhIEtTslY2bpJvRWd/XVqyYH5zNzvFGQEHtdoJGRMq0e86y/2YLc+d
	 v1uBa5+pV869A==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>
Subject: [PATCH 0/4] fstests: verify explicit utimensat under delegated timestamps
Date: Mon, 21 Dec 2026 05:12:54 +0800
Message-ID: <20261220211258.1701920-1-zlang@kernel.org>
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

The NFSv4.2 delegated-timestamps extension (RFC 9754) lets a client
holding an OPEN_DELEGATE_WRITE_ATTRS_DELEG delegation cache I/O-driven
time updates locally and flush them at delegation return via the
TIME_DELEG_* attributes.  The server ignores a presented time that
predates the original time and clamps a future one to the current
server time, which is exactly how knfsd behaves (nfsd4_vet_deleg_time).

The Linux client used to route explicit utimensat times (touch -t,
cp -p, tar extraction) into the same channel, so values outside the
RFC 9754 window were silently lost or rewritten at unmount.  The
client fix is posted separately [1]; this patchset adds the
regression coverage:

- Patch 1 adds generic/999, which checks that explicit times of
  every class (negative and positive past, future, atime-only, plus
  a UTIME_NOW advance) survive a cycle mount, along with the ordering
  of the writeback flush against the explicit SETATTR.  This is the
  portable regression test; on an unfixed kernel it catches the
  failure whenever a delegation happens to be granted.

- Patch 2 initializes NFS_SERVER: an explicit value from the config
  file wins, otherwise it is derived from a legacy TEST_DEV of the
  form server:/path, and managed nfs defaults to localhost.  This is
  prerequisite for inspecting the server side.

- Patch 3 adds common/multihost helpers to run commands on the
  server side of a network filesystem, locally or via ssh, sourced
  for nfs.

- Patch 4 adds nfs/002, a server-assisted variant of generic/999:
  it confirms via knfsd's /proc/fs/nfsd that a delegation is actually
  granted (retrying a few times) and _notruns when the server cannot
  be inspected or grants no delegation, turning the probabilistic
  generic/999 failure into a deterministic one.

Both tests pass on a kernel with the fix.  On an unfixed 7.4-rc7
kernel both failed in 5 runs out of 5 in a managed-nfs setup, the
explicit 2020 atime silently replaced by the creation time; nfs/002
_notruns instead whenever the server grants no delegation.

[1] https://lore.kernel.org/linux-nfs/20261220204443.1696189-1-zlang@kernel.org/T/#u

This patchset is based on a feature that hasn't been merged yet (though
it's expected to land soon). To give it a try, please refer to:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Signed-off-by: Zorro Lang <zlang@kernel.org>

Zorro Lang (4):
  generic: verify explicit utimensat times survive a cycle mount
  common: initialize NFS_SERVER from the config or TEST_DEV
  common: add multihost server-side exec helpers
  nfs: verify explicit utimensat under delegated timestamps

 common/config         |  32 ++++++++++++-
 common/multihost      |  80 +++++++++++++++++++++++++++++++
 common/nfs            |  35 ++++++++++++++
 tests/generic/999     | 107 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/999.out |   2 +
 tests/nfs/002         | 107 ++++++++++++++++++++++++++++++++++++++++++
 tests/nfs/002.out     |   2 +
 7 files changed, 363 insertions(+), 2 deletions(-)
 create mode 100644 common/multihost
 create mode 100755 tests/generic/999
 create mode 100644 tests/generic/999.out
 create mode 100755 tests/nfs/002
 create mode 100644 tests/nfs/002.out

-- 
2.56.1

