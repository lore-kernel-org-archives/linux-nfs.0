Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197382;
	b=dBbs9cdLNddgaLBbFS6LRYkcS88ws3iCR2li6Htoj//asn5M9NWQZNMzHA4aov6fatGy
	 SR+GGo+27JDxGH4Xz8fjVaduCClhYHSPBe9+Axx02qjdI1JqsydTN3pfj5Tci4dTWRUH0
	 k921GNNsP8Fg4MfaL2IdKgN2SrnzVaDosmchzgA29qUmnjzMYS33TBDS6jkECXoimY1jE
	 v+hlpz5tDTo1lsvsMs99K/GjCcKBD5vzwJe0Pv4CLRtC7c0tVkBdml0v2vXuPzweX/BwI
	 78sfH2CQLDIVFPs0piqXzIRF+eRcWpLv5CaE0VHqFFJNHts67eH3b82Y/Swq/6ZWILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=202vBaTqajMu89yJ2E4L/4IgNxF1LwPNxnyIgPh9wno=;
	b=huT95Co+xS/c9w3MKSylxGs8L+S+rRei5geFgHoFdW0rx7s/4fbixTTaot6cdY0mmOWD
	 syVjpFC/6pjKhl5/98WAdYzl751+x+OvCrarANx5wupCYqdFd7gEOQ0j2DERC80SZ4otz
	 52wxKNvExtGYpynwsGoHn7fAMKMdKhPfjwAiP+Fbr27PLR+VN0G/BM5uzO9MRb9FeCuSt
	 51WHYYLVce/IRvelcq2zdX9D2/+I+4dcOPF2T1FL3zqvDJ1PkIMm0gJp3Ceb1V4ZGS8xe
	 McAS3jGaqKjW/Sf2QCqGsLS75rOv24/nxV8qwrCCLHcDeIKFe/+1EQcYz+MQbCrc7XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoVFBQao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF6E606A696;
	Sun, 13 Dec 2026 21:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoVFBQao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1FB1F01565;
	Sun, 13 Dec 2026 21:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197382;
	bh=202vBaTqajMu89yJ2E4L/4IgNxF1LwPNxnyIgPh9wno=;
	h=From:To:Cc:Subject:Date;
	b=NoVFBQaodLZDXpBluyrIf55hx2hW7zaNvWraMIrOh2q5bRbe5M8RrUVLcPH8T0u53
	 L8PqLigWCWQsW+562m6Wv0JD7t3GK4iLRnrNooWDQiPnRF/n+bDbJYJF0P5Cg5+avy
	 +Hh/2tUCjvEsXQNDmgGyrAy5YLDd3TFVzTHipzXEVvsqEkumbx+fsArGFn+l+Z/qm+
	 1dRGrx8YiG9RkjFMa6ejwlmF0Ft6rxSzD/pP7psnmnvzqxUslzCD92CsMrbvsUpitW
	 EVqtDFV10f1VMd/r7+B+hQGi3xQhUb96AqCfmnnGFFkCZrpTWpa9IdJefYBI9Hx6oJ
	 sdnWZt5U5chhA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCHSET 0/3] fstests: generalize overlay base fs architecture and add nfs support
Date: Mon, 14 Dec 2026 05:29:29 +0800
Message-ID: <20261214052929.3854084-0-zlang@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fstests currently supports managing an underlying base fs only for
overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
FSTYP=overlay checks.  This patchset upgrades that overlayfs-only
mechanism into a generic upper/base fs architecture and uses it to
add managed nfs support ('check --fs nfs').

The work is split into three series:

- Part 1 (patches 1-8): Generalize the base fs config model.
  Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
  state machine (none/legacy/modern), and replace overlayfs-specific
  override/restore hooks with generic entry points.  BASE_* remain
  internal to a check run; configs still describe the base fs while
  --fs selects the upper fs.  No behavior change for existing
  overlayfs setups.

- Part 2 (patches 9-14): Converge runtime paths on the mode
  helpers.  Replace FSTYP=overlay checks in common/rc (tmpfs cycle
  mounts, shutdown, capability queries, repair, and upper fs source
  validation) with generic predicates and ownership helpers so
  fstests never touches foreign mounts from legacy directory
  sources.  Legacy mode now consistently treats the upper fs as a
  local fs, and managed mode refuses to mount overlay if its base
  fs is unmounted.

- Part 3 (patches 15-18): Add managed nfs support on top of the
  generic architecture.  A base fs config can now run with
  'check --fs nfs': fstests manages the base fs, exports it via the
  local nfs server, and mounts nfs on top (with nfs version chosen
  via mount options).  Lifecycle helpers handle export/unexport and
  nfsd pinning, wired into common/rc mount/unmount/mkfs paths.
  Legacy server:/export setups remain unchanged.

For more details, the full branch is available at:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Feel free to pull and try it out.  Any review comments or feedback
are welcome.

Zorro Lang (18):
  common: rename OVL_BASE_* to generic BASE_* in the framework
  tests: rename OVL_BASE_* to generic BASE_* in tests
  common/config: remove transitional OVL_BASE_* aliases totally
  common/config: add base fs mode helpers
  fstests: unify the upper fs config override entry point
  common/config: clear stale BASE_* vars when restoring config
  check, common/config: derive BASE_FSTYP in a single place
  common/config,rc: move BASE_FSTYP handling out of overlay helpers
  common/rc: use _is_base_fs_managed() for tmpfs base cycle mounts
  common/rc: use _is_base_fs_managed() in shutdown helpers
  common/rc: pull upper fs checks out of per-fs case statements
  common/rc: delegate base fs capability queries via ownership helpers
  generic/009: use _is_base_test_owned() for ext4 base fs zeroout quirk
  common/overlay: refuse to mount overlay without its base fs
  common: add upper fs mount point helpers
  common: recognize nfs as an upper fs in the config layer
  common/nfs: add mount helpers for managed nfs setups
  common/rc: wire up the nfs mount helpers

 check             |  14 +-
 common/config     | 453 +++++++++++++++++++++++++++++++++++++++++-----
 common/nfs        | 198 ++++++++++++++++++++
 common/overlay    |  86 +++++----
 common/rc         | 294 ++++++++++++++++--------------
 tests/generic/009 |   4 +-
 tests/overlay/001 |   4 +-
 tests/overlay/002 |   2 +-
 tests/overlay/003 |   2 +-
 tests/overlay/004 |   4 +-
 tests/overlay/005 |  30 +--
 tests/overlay/006 |   8 +-
 tests/overlay/008 |   4 +-
 tests/overlay/009 |   2 +-
 tests/overlay/010 |   8 +-
 tests/overlay/011 |   4 +-
 tests/overlay/012 |   4 +-
 tests/overlay/013 |   2 +-
 tests/overlay/014 |  10 +-
 tests/overlay/015 |   2 +-
 tests/overlay/016 |   2 +-
 tests/overlay/017 |   2 +-
 tests/overlay/018 |   2 +-
 tests/overlay/019 |   2 +-
 tests/overlay/020 |   2 +-
 tests/overlay/021 |   6 +-
 tests/overlay/022 |   2 +-
 tests/overlay/023 |   2 +-
 tests/overlay/024 |   2 +-
 tests/overlay/027 |   2 +-
 tests/overlay/028 |   2 +-
 tests/overlay/029 |   4 +-
 tests/overlay/030 |   2 +-
 tests/overlay/031 |  10 +-
 tests/overlay/032 |   6 +-
 tests/overlay/033 |   4 +-
 tests/overlay/034 |   4 +-
 tests/overlay/035 |   8 +-
 tests/overlay/036 |  12 +-
 tests/overlay/037 |  10 +-
 tests/overlay/038 |  12 +-
 tests/overlay/039 |   4 +-
 tests/overlay/040 |   4 +-
 tests/overlay/041 |  10 +-
 tests/overlay/042 |   2 +-
 tests/overlay/043 |   6 +-
 tests/overlay/044 |   6 +-
 tests/overlay/045 |   8 +-
 tests/overlay/046 |   8 +-
 tests/overlay/047 |   2 +-
 tests/overlay/048 |   6 +-
 tests/overlay/049 |   4 +-
 tests/overlay/050 |   6 +-
 tests/overlay/051 |   8 +-
 tests/overlay/052 |   8 +-
 tests/overlay/053 |   8 +-
 tests/overlay/054 |   6 +-
 tests/overlay/055 |   8 +-
 tests/overlay/056 |   8 +-
 tests/overlay/057 |  10 +-
 tests/overlay/058 |   6 +-
 tests/overlay/059 |   4 +-
 tests/overlay/060 |  10 +-
 tests/overlay/061 |   2 +-
 tests/overlay/062 |   4 +-
 tests/overlay/063 |   4 +-
 tests/overlay/064 |   2 +-
 tests/overlay/065 |   2 +-
 tests/overlay/066 |   6 +-
 tests/overlay/067 |   8 +-
 tests/overlay/068 |  10 +-
 tests/overlay/069 |  12 +-
 tests/overlay/070 |  12 +-
 tests/overlay/071 |  12 +-
 tests/overlay/072 |   2 +-
 tests/overlay/073 |   6 +-
 tests/overlay/075 |   4 +-
 tests/overlay/076 |   6 +-
 tests/overlay/077 |   4 +-
 tests/overlay/078 |   6 +-
 tests/overlay/079 |  12 +-
 tests/overlay/080 |  10 +-
 tests/overlay/081 |   6 +-
 tests/overlay/082 |   4 +-
 tests/overlay/083 |  16 +-
 tests/overlay/084 |  14 +-
 tests/overlay/085 |  12 +-
 tests/overlay/086 |  12 +-
 tests/overlay/087 |   4 +-
 tests/overlay/088 |  12 +-
 tests/overlay/089 |  10 +-
 tests/overlay/090 |  14 +-
 tests/overlay/091 |   6 +-
 93 files changed, 1104 insertions(+), 505 deletions(-)

-- 
2.56.0

