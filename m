Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197444;
	b=ronNQz5XE5cN/Z2CfIVcdN7m7u0jHKZdV5NsYm/cNzu7mo10ZUqbYaOh8nkiyTKtp4ZW
	 F8eKIwwOgn3PoXBcIIl3k1/slonRADjIJDPGberQ5WhZ1e4pmIAFgHwAkiNvxUXqMgEDy
	 UVKd38mmZf7UFWGTIar8QFil8R1wu8wSHDP0SqpQCnpLsFo6Pn88RW4N+V1KHz0QFem1x
	 W1Z/mC06psgBcYVY8abgKTn4H0VW/kS3GgQsorRnLe6gM1HBVLXn0K9zkHuUGocBwBoC6
	 ImNV+XNdb0ahMH6NYA2+2xH3e7qYBg8rSG65OWNboW88iUMpVlPLnDziGTQ2s3yT7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o3AP2YIgp+OnZQm4RkDm+AKqKkSAjb2tLud/ERxpAAc=;
	b=PrIGtU33WN6s5OLzthCy2emDT+OP9dJtPwi7xKqILBZ96l0CF1BEJ4Fj/w65R/lo1KzD
	 ctYU5zEjzbf4KB7tdlXcIdZsstseCqC69Ftj+bfp9WXwNAh9V0UjG84PKps8nwuk6xh8s
	 Kuq9oBngbUArxnuwtL5hByJtPE+OOu1ZiO9uewRNPXdUX0sVpnA35c2sS67jwOBFFKu6H
	 Oi8NMgAJQ01QEt8cf0v+RdmYpXR6MTysF7J/JzdhBrQ7J5xZe0k8BIqz76FWnl1YsqeHi
	 ayy/8r+32xy/b6grJ/y/V+EC184xgAQkyAs4OCOC+tO02Agh9YPGp5WOJCGf75cZQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZ7RuLn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68756606A68A;
	Sun, 13 Dec 2026 21:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZ7RuLn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7441C1F01562;
	Sun, 13 Dec 2026 21:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197444;
	bh=o3AP2YIgp+OnZQm4RkDm+AKqKkSAjb2tLud/ERxpAAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nFZ7RuLnoes/D/p6WIV5HY4mGHSd4vVxyj3UsC9GUjTGkSKKimApAb3ZEXx0mUt70
	 +rYx2sqBBUxwYaX+XrziwG5pVC8FF6vBE3+pdpVtbcWm8CAFF1oByRFdJYx6LZ53vn
	 Z+0NPSv8N5Ed3eNjtpPk8pAGrTKolGg2ok0rKRTF+hvVjWX5tj0mrcvwjeKWttJ1TJ
	 ive4mT4+fsdar9aRABwT23Ta9bIyXF676QZwbW/HEv2z4sXstljt76N6HLbX8TAC3h
	 r+/aIeVmU9T+PKKbjtO8DlRpIgk9sVd2NMWTF+WyZ5Uv+7tqidDGqDPdeoDMx1aF+B
	 HdvNComjwuxfA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 6/6] common/overlay: refuse to mount overlay without its base fs
Date: Mon, 14 Dec 2026 05:30:17 +0800
Message-ID: <20261213213029.3854311-6-zlang@kernel.org>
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

In managed base fs mode the overlay dirs live on the base fs mount.
Nothing currently prevents _overlay_mount() from mounting the overlay
when the base fs is not mounted, in which case the overlay dirs land on
whatever filesystem is underneath (e.g. the root fs) and tests write
into the wrong filesystem.

Refuse to mount the overlay if the base fs of the given dir is not
mounted.  Legacy setups and unmanaged dir sources are not affected:
there is no base fs device to check.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/overlay | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/common/overlay b/common/overlay
index 1f9e933e..5eb9ff61 100644
--- a/common/overlay
+++ b/common/overlay
@@ -69,6 +69,24 @@ _overlay_mount()
 	local mnt=$2
 	shift 2
 
+	# In managed base fs mode the overlay dirs live on the base fs
+	# mount: never mount the overlay without the base fs being
+	# mounted, otherwise the dirs land on whatever filesystem is
+	# underneath (e.g. the root fs).
+	if _is_base_fs_managed; then
+		local devname dev mntname
+
+		case "$dir" in
+		"$BASE_TEST_DIR")
+			devname=BASE_TEST_DEV; dev=$BASE_TEST_DEV; mntname=BASE_TEST_DIR
+			;;
+		"$BASE_SCRATCH_MNT")
+			devname=BASE_SCRATCH_DEV; dev=$BASE_SCRATCH_DEV; mntname=BASE_SCRATCH_MNT
+			;;
+		esac
+		[ -z "$dev" ] || _check_mounted_on $devname $dev $mntname $dir || return 1
+	fi
+
 	_supports_filetype $dir || _notrun "upper fs needs to support d_type"
 
 	_overlay_mkdirs $dir
-- 
2.56.0

