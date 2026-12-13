Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197429;
	b=ey1W3kUwJGStgu4LxCZ+/t0xJ/Jv1hYRoYwBzcdLVmYxK4o+HfUb+ZWJTMxb2KcvuOc9
	 QAwe6xbPshLJXf4B/FOWduGe82uq1m1yFJrnwR7IXPz3p3clxNv6Bdj/okUCm9i+wNy+q
	 90w7/Moy2SdFmX9QMm+LqwQ7vtk0KhgIISBGnVRu3UJSpN2IFU3m8MEpXYkrFBRnTPsCZ
	 iQq2r12vK+8GCDZ1im8VcPLCTg6kL+jXXJhWBg5Q8Rch0GVGBs31RiHXKcGo6lpFe3uB7
	 oFvHJJ9Nj7gIK/2S2E+OfA7Uj+QiM4bFSGo8k4KqO81MHKf38/SMN9t/5GSW3zAXADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W0DbCMKWGL7GyeVTO+dFCIbFKtA00ToD7ReYRJG4pHI=;
	b=1Ni/FLz93uqLYjFM7RmVgl9Rtxv2MiXM5YFev49L/F0nV3do5nTch0ytaj2Yt0Ku7vns
	 MF69w4Sa+px5W2uFAbK/zZFUNnD87xJAxBK2DsARLIZdnoXgxrRrMHcjBjCSVthuatBVC
	 GbGrP8W8T4dgwG0K+SIS6e3tkkZTt/d+wNBVe7kd8RSb/iNx6gkWVUWbEU7a7kaRn008u
	 GLX8dJjmxt66cvFrR9iUNIg14UWfkTgiMM3XMYhfMiAeCrkxgpXjnS17l6B8PBx9Ffg+w
	 oRffsX61QoJ3bv/vS0uatYEKP4/5FEyfaS+PRSXBehlptFVugbRDlSJ0E95t1GHQFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4qISkny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8219F606A680;
	Sun, 13 Dec 2026 21:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4qISkny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35AD91F01562;
	Sun, 13 Dec 2026 21:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197429;
	bh=W0DbCMKWGL7GyeVTO+dFCIbFKtA00ToD7ReYRJG4pHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O4qISknycRTVeskVRfvVQaGFpSb0Rj9n+cZDyqhuT2koM84FXhddgWDC8j7ZLZmwM
	 b4nMK5zIYRsCvrqsrQvtyQLxSMpoap4LPIB52tXWEBMzKkKagDMw1GXd157aCKi8kH
	 x38481+2fO42RBgukYOqwqFqQiz9q/u0nAAUx7b+609fqw6OxUo/WKWNYQfwcQa4GI
	 DAl3Y9JyUb1RFSewJxjKxbzUvfA8KfscHrpMnOmY9jyUldvHFtLT2/RwSRiP5baVLh
	 Zz6JB9TzaWi8erl9qqiouo+9Rx38lESphwwdVHpOBSyy+2kGQpleo7BwN3Ups37/Ja
	 cdjLgjMn4LsOw==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCHSET 2/3] fstests: converge base fs runtime paths on the mode helpers
Date: Mon, 14 Dec 2026 05:30:11 +0800
Message-ID: <20261214053017.3854084-2-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214052929.3854084-0-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org>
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

Series 1 generalized the base fs configuration model and introduced
the mode helpers (_is_upper_fs, _base_fs_mode, _is_base_fs_managed).
Runtime consumers in common/rc still gate base fs special cases on
FSTYP=overlay checks, which cannot distinguish between config modes.

This series converts those consumers to the generic helpers under one
rule: fstests operates on the base fs only when it owns it, and
legacy mode treats the upper fs as a local fs.

- Patches 1-2: Switch the tmpfs base cycle mount pair (1) and the
  shutdown family (2) from FSTYP=overlay checks to
  _is_base_fs_managed().  Patch 2 also introduces _is_base_fs_owned()
  and its test/scratch variants so fstests does not touch foreign
  mounts pointed to by legacy directory sources.

- Patch 3: Gate upper fs source validation in
  _require_scratch_nocheck() and _require_test() on _is_upper_fs()
  so it applies in both modes, and have _scratch_cleanup_files() fall
  back to the standard mount-and-clean path in legacy mode.

- Patches 4-5: Gate capability queries (timestamp range, non-default
  seek-hole behavior, metadata journaling) and base fs repair on the
  ownership helpers (4).  In legacy mode, the upper fs falls through
  to its per-fs case, and overlay now reports no metadata journaling.
  Convert generic/009's ext4 base fs zeroout quirk to the same
  helper (5).

- Patch 6: Refuse to mount overlay in managed mode when its base fs
  is not mounted, preventing tests from writing into the underlying
  filesystem (e.g. root fs).  Legacy setups are unaffected.

For overlayfs, modern mode behavior is unchanged while legacy mode
consistently treats the upper fs as a local fs.  Because the gates
use generic predicates, future upper filesystems (nfs, cifs) will
inherit the same runtime behavior once wired into the config model.

For more details, the full branch is available at:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Feel free to pull and try it out.  Any review comments or feedback
are welcome.

Zorro Lang (6):
  common/rc: use _is_base_fs_managed() for tmpfs base cycle mounts
  common/rc: use _is_base_fs_managed() in shutdown helpers
  common/rc: pull upper fs checks out of per-fs case statements
  common/rc: delegate base fs capability queries via ownership helpers
  generic/009: use _is_base_test_owned() for ext4 base fs zeroout quirk
  common/overlay: refuse to mount overlay without its base fs

 common/config     |  20 +++++
 common/overlay    |  18 +++++
 common/rc         | 182 +++++++++++++++++++---------------------------
 tests/generic/009 |   2 +-
 4 files changed, 113 insertions(+), 109 deletions(-)

-- 
2.56.0

