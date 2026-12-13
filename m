Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197442;
	b=dHVinyzCmCxysrIfPS/d5eMN7Bz0XSdu+xDIGCFHTXmAoXd2IdrirzTKrgR7lZNnSrm/
	 NgaibJ3GRXbIj1h5xAQqTBfeHAKpZUlNXIezNQDa3z4LXMkq887S6UQOn3LX+GYknEnML
	 ly5jStf2OG2w07Be8wejlJpzNn/4yzA1G+26NoTgz/mWcJo7jTUIOIT8iWJrxerMAZKeg
	 fufgbaoB57DixadAAleaMG/1M5IZVprI4MshliezOk2s7sB92vH/XVlmQia0c1bO4PT3y
	 lugONE3U6aEWSxDnK/g2R7XE3cTOBeILvfjNc1aaxKCLRpslv3BLojF29JnkRFcHNBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dVNkDtd2DQYmqfoqS0zuU/JclGe9r89DsfMG9ZXQgZ8=;
	b=VO2NE+3ki52ZV/rclkXhOdKg/CDRTj06i6eouQXcYayEttXn3c/h026BGIX7I7gTzsxU
	 WdrESIDteQMfupQDeRGnmx9rLtVCgn9D11DmSgn0mlx0+FntytDxkmkEiVcNEH8X2gsyp
	 gvPCBVWAS6z0RpuTQ4+WODWmtlYxVqf3KE9kijEuYms4mklaJgkYV+MGbnTfI3g9ZIgn0
	 Q/k1R7Npi0HYG/DLbR6gam0ia7aO1HhnCwTjRK390vUsfyVVHflAuQcoXmUgGVekd9W5v
	 SkU2iMi4Vg4Aju9kOBhxnMcMcPguEM13xn/bqykOs//+W60dvX/fCVYVnhW2VJ4jpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtW1F31P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568F9606A681;
	Sun, 13 Dec 2026 21:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtW1F31P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1EF1F01572;
	Sun, 13 Dec 2026 21:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197441;
	bh=dVNkDtd2DQYmqfoqS0zuU/JclGe9r89DsfMG9ZXQgZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtW1F31Pu7Q24wJQj0Sor3j/KhtwfV+NRErNqjX3E3SaDfr77Nt4dGIqvQ0JkPQRN
	 SGMo9ZfoyuellKIOxCxPNLzce1AF53UYNRZ2xvHuddLE7a9UWk8+w16K9RE9LfhyjO
	 6UDsr+mo98Qf+5S6FB18O4kGKAj3Dge7M2DNl8u58jVNCG1ND48Dub53rOVPm0BGws
	 /xFtrkVxxuqOdKyO7vzPKqM4YOsQcrq/H2g8vysce5/C639XqPHEypx4H3XxAsm656
	 6n+hq6rpPqCywiOP0UIEknO32uKXXl+Uay3IjP88v1ct4hlfgj4JU+3RigWc9Bto/w
	 L4FMDntKmeYqQ==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 5/6] generic/009: use _is_base_test_owned() for ext4 base fs zeroout quirk
Date: Mon, 14 Dec 2026 05:30:16 +0800
Message-ID: <20261213213029.3854311-5-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214053017.3854084-2-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214053017.3854084-2-zlang@kernel.org>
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

The test disables ext4 extent zeroing on the base fs when running an
upper fs on top of ext4.  Gate this on _is_base_test_owned() instead
of checking FSTYP=overlay.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/generic/009 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/generic/009 b/tests/generic/009
index 5eb1540a..1f50c5e4 100755
--- a/tests/generic/009
+++ b/tests/generic/009
@@ -24,7 +24,7 @@ testfile=$TEST_DIR/009.$$
 if [ "$FSTYP" = "ext4" ]; then
 	_ext4_disable_extent_zeroout
 fi
-if [ "$FSTYP" = "overlay" -a "$BASE_FSTYP" = "ext4" ]; then
+if _is_base_test_owned && [ "$BASE_FSTYP" = "ext4" ]; then
 	_ext4_disable_extent_zeroout "$BASE_TEST_DEV"
 fi
 
-- 
2.56.0

