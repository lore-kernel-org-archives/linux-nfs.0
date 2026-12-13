Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197458;
	b=PaxbnTY0ovP2oKneLsxPBN958mB9kTLrxvPDitpqrx6f/ypvxPznDRmBgSiC3fwaNd0N
	 KIlwLuz+m3vllZlTqOboQDBn+tkhzshfIHIR9//TdU4UDtvAaJEYTosV51QiV9Ojd2NPu
	 zs4BUv1vtB/7lmB5l7P2VMlsF5atp8qQLQ1zgWSWb6zCi8y0GqBtgGRCW7Wu0f2y4FChL
	 Ts/cKFTFp5rC8sIyEu0/THCCCmsr/7CYJMZkRJwgl8AmcNymOzfmRdk7YtGaSpUqmindu
	 6ShQy/R4QOYtvPodoWk9doD2MOY+lNSoj7TYcq3u0QdPMN1BIndCJDlzQDeb5etdtNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BZxvOgmJbSfsn0Ts1leVL8SRZbvk5v1S6JAe51d6pFE=;
	b=CC7LKc6Qik0Aofj1bf616/wuZChaM7f55MRShk9V96Vcv/CF43wCpw73/pYpsPPs3uwO
	 Uv85GdoNKXQmpG2lk+Mv0vdLivCmmfc9nuIe75WHBMwsHXljRQ0HNVQIfN06Ke33k/NyR
	 te8BqLn6OMVJZWEH72OmCEeoo2DeVZ5UvhcxBvxT+7EmSctuzvbqx7PIR4QLWmpeSGVMU
	 UsLtP1WHxjWRfvXkWTOY1UagwAwUXCmtvlcwxptHDzDhw/nMtmNTpE0tvaQY3iBL2OK6Q
	 WUNwMWhmKF6983rrTG6FizdC5uD9CD4478kmCrqrrxNewQ9RIjEZ2roJ1iKEaf/s3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd1llCeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BC9606A329;
	Sun, 13 Dec 2026 21:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd1llCeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2471F00936;
	Sun, 13 Dec 2026 21:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197457;
	bh=BZxvOgmJbSfsn0Ts1leVL8SRZbvk5v1S6JAe51d6pFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fd1llCeq6G/FhVY97sDd0U8nxlddXsGtGrxkvhw2HxiF+UI80GK5AVC5urimztlBm
	 4Gm/HkmEYpD1ek5E/PO20CwYRXH1mQXHXLKJ+QN/jqCxlys/VmqIYRdPXqmyRhrxBt
	 eOQE6iTPKeH4/9lxaZVRgZIt8g+1UQoOa3ILoMH2tCpTiK+cXsr+zHVwzvjjCKBIKZ
	 mRbqGw3fc0WiS01tENmVkkA5nswsAmMS4cEfZ1X0/jBeaja3tVJ9tZg4kXXv9cFYpH
	 +RCnWpJLS3JWjTHi/74O8yCrIuQqNI2Ve0mBkWHFQCj+X84AXInP13VTJMlCFlhtPW
	 YRwch1vDDYLKQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCHSET 3/3] fstests: wire nfs into the base fs config model
Date: Mon, 14 Dec 2026 05:30:40 +0800
Message-ID: <20261214053044.3854084-3-zlang@kernel.org>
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

Series 1 generalized the base fs configuration model and series 2
converged the runtime paths on its mode helpers.  This series wires
in nfs as the second upper fs: a base fs config (FSTYP=<base>) can
now be run with 'check --fs nfs', with fstests managing the base fs,
exporting it via the local nfs server, and mounting nfs on top.

- Patch 1: Add upper fs mount point helpers (_upper_mnt_name,
  _upper_test_dir, _upper_scratch_mnt) so callers do not hardcode
  per-fs mount directory names.  No behavior change.

- Patch 2: Recognize nfs as an upper fs in the config layer.  For
  block-device sources, store the base fs in BASE_*, set
  TEST/SCRATCH_DEV to $NFS_SERVER:<base mnt>/nfs-export, and place
  TEST_DIR/SCRATCH_MNT under nfs-mnt subdirectories (nfs version is
  selected via mount options).  Restore drops the exports and
  restores base fs variables.  Legacy server:/export validation is
  preserved; missing server tools (exportfs, systemctl) or a stopped
  nfs service fail early.

- Patch 3: Add managed-mode lifecycle helpers in common/nfs: export
  and mount the base fs directory ($NFS_EXPORT_OPTIONS), refuse to
  mount if the base fs is unmounted, unexport on unmount so nfsd
  releases the filesystem, and retry base fs unmount while nfsd
  drops file cache references.  _nfs_scratch_mkfs() reformats the
  base scratch fs.

- Patch 4: Wire the helpers into common/rc mount, unmount, and mkfs
  paths, recreate the base test fs in _test_mkfs(), and unmount nfs
  before base fs repair.  Mid-test config round-trips switch to base
  fs variables directly rather than calling _upper_config_restore(),
  avoiding unexporting under a live nfs mount.  Timestamp range and
  seek data/hole delegation remain overlayfs-only due to nfs client
  attribute caching and version-dependent seek behavior.

For more details, the full branch is available at:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Feel free to pull and try it out.  Any review comments or feedback
are welcome.

Zorro Lang (4):
  common: add upper fs mount point helpers
  common: recognize nfs as an upper fs in the config layer
  common/nfs: add mount helpers for managed nfs setups
  common/rc: wire up the nfs mount helpers

 common/config | 153 +++++++++++++++++++++++++++++++++++++-
 common/nfs    | 198 ++++++++++++++++++++++++++++++++++++++++++++++++++
 common/rc     | 142 +++++++++++++++++++++++++-----------
 3 files changed, 445 insertions(+), 48 deletions(-)

-- 
2.56.0

