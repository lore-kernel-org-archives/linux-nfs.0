Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197395;
	b=V9htgbVXdOvXW746eURp9rJd9pdkWUas4M47zx+3uGftxDg1wCeYlrAHxIleaB1QAlX8
	 7Gq7AncZ0t6c+WPTZvdOGFJKvSFemiTWvZKdolWOUt3pwwbfCNW3bV07MEDaWHXkj0POl
	 l8ABOqbnokDG80fkg9Bj5msqqpceCjcRHTJHcNrSYiKcc7gnNfFrPlotxmhHk6Stek5dB
	 JdSuXMj3ROt0B6MKLeSCa/jzHGYGodE3XFln/MMcZmVzYPYVNHM8R5zVEE1xBII24C3bK
	 Ro8Ll1s62sO3PPZyKs6fEwdzE4mApmeMrYtl5s+Eud6RMcctCAwkydL20pzHSGRpeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XVaMutspG79zbgDae1pZZ1RNbgv40k1egXA0KlWM+24=;
	b=Pcl3wkD9F19myCBZjx8eimIfcZ8rFspS8fG1lQWdegMy1bTwmnTc0J7Gw0iM6YrICSYw
	 n9F4Elv7OIWue5RQTlzi+e2cjL/nYmttzK+88TopFT+hO3EKCnXLBCB94WLH2HhqHgCfJ
	 /M0NaFxzqFyG6moXsojRvLy0u+YbJq9sWsYN4yiUk87O7qy3gFBHu3g39FN0cjhRrk3AX
	 K1nSo3l6+DTrZqodULvftqjxUTrfV0Ipj4FulUSA1nNMBMD0Qu2VcLJFFG2XQCSR+20J2
	 WmTHWkun1nFyCS98x3Rc+e5u9uSdjDFdJvbDngBYJG5Dj5CYXg4xEAIfXVL65flPrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOxbbxwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415DA606A6B9;
	Sun, 13 Dec 2026 21:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOxbbxwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B981F0157C;
	Sun, 13 Dec 2026 21:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197394;
	bh=XVaMutspG79zbgDae1pZZ1RNbgv40k1egXA0KlWM+24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOxbbxwzlGvNXo4c6buTzJwts7rs5EGE+SG83CsYNLhvqtqKyiY9DICT8LtFrYbXO
	 Iniuv+pkJs/mMsya2IbGnr7CUavXmzOhnrhW99374j28rh90UECB5hvyaWmgMHqhEr
	 1rCHtvYC12Lzl4Fw91d96VpsOOyXnAMF/LoWv6frZw5sBMgFCyLZzzDMXaeuqOcREE
	 ayfUUdYXfFep3BvV4ffx8cVJwvK6KK4cKJWpQiEcoSl2W1C+08HCpaxVYwbBmcYgbT
	 qfACql2NNsN2R+VE7ZSM5rQa3fugOl/j7QWLBD8shsvwj4EJAHAyi2c9svtXMUY9a6
	 xcBPemzfcs/mg==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCHSET 1/3] fstests: generalize the base fs config model
Date: Mon, 14 Dec 2026 05:29:34 +0800
Message-ID: <20261214052942.3854084-1-zlang@kernel.org>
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

Overlayfs currently stores its base fs configuration in OVL_BASE_*
variables so fstests can manage the underlying fs (mkfs, mount, fsck)
while testing the upper fs.  This machinery is not overlayfs-specific;
any stacked or network filesystem running over a local fs (e.g. nfs)
needs the same support.

This series generalizes the overlayfs base fs configuration into a
generic upper-fs config model:

- Patches 1-3: Rename OVL_BASE_* to BASE_* across the framework and
  tests (1-2), then drop the transitional aliases (3).

- Patch 4: Introduce a (FSTYP, BASE_FSTYP) state machine with three
  modes: "none" (plain local fs), "legacy" (upper fs on a user-provided
  source, base fs unmanaged), and "modern" (base fs managed by fstests
  via BASE_*).  BASE_* remain internal to a check run; configs and the
  environment still describe the base fs (FSTYP=<base>), while the
  upper fs is selected via --fs.

- Patch 5: Replace the overlayfs-specific override/restore hooks with
  generic state-machine-driven entry points, adding per-fs dispatch and
  mode validation to fail early on unsupported combinations.

- Patches 6-8: Clean up remaining edge cases: clear stale BASE_* state
  between config sections (6), derive BASE_FSTYP in a single place
  (parsed section FSTYP with blkid fallback on TEST_DEV) (7), and drop
  the remaining FSTYP/BASE_FSTYP juggling from overlay helpers while
  failing early if a block-backed upper fs has no detectable base fs
  (8).

Overlayfs remains the only upper fs in this series, with no behavioral
change to existing legacy or block-backed setups.  Follow-up series
for nfs and cifs will build on this model.

For more details, the full branch is available at:
  https://github.com/zorrolang/xfstests/tree/for-nfs

Feel free to pull and try it out.  Any review comments or feedback
are welcome.

Zorro Lang (8):
  common: rename OVL_BASE_* to generic BASE_* in the framework
  tests: rename OVL_BASE_* to generic BASE_* in tests
  common/config: remove transitional OVL_BASE_* aliases totally
  common/config: add base fs mode helpers
  fstests: unify the upper fs config override entry point
  common/config: clear stale BASE_* vars when restoring config
  check, common/config: derive BASE_FSTYP in a single place
  common/config,rc: move BASE_FSTYP handling out of overlay helpers

 check             |  14 +--
 common/config     | 288 +++++++++++++++++++++++++++++++++++++++-------
 common/overlay    |  68 +++++------
 common/rc         |  74 ++++++------
 tests/generic/009 |   4 +-
 tests/overlay/001 |   4 +-
 tests/overlay/002 |   2 +-
 tests/overlay/003 |   2 +-
 tests/overlay/004 |   4 +-
 tests/overlay/005 |  30 ++---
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
 tests/overlay/083 |  16 +--
 tests/overlay/084 |  14 +--
 tests/overlay/085 |  12 +-
 tests/overlay/086 |  12 +-
 tests/overlay/087 |   4 +-
 tests/overlay/088 |  12 +-
 tests/overlay/089 |  10 +-
 tests/overlay/090 |  14 +--
 tests/overlay/091 |   6 +-
 92 files changed, 603 insertions(+), 405 deletions(-)

-- 
2.56.0

