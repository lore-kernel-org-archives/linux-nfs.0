Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197432;
	b=Cn6GjMoAOkBChiGcGlF5NpgX8TxfirFVRnNbxY+eMFVzksnxth+QLPIfYoM51lMnBxa0
	 lfjKpJ1jIx0cstEG26KxoOTO4ZxYSo4SnSPqS8BQloCEeIIrAWQVgcGeAoOk1zwyvzGUU
	 Ew55lyqzhhyTXeMxW7RkQFlQCSovyK4jzxdCZ5Kj5dELqr4ROBhZj0fl12hlgRdBhqcHm
	 Wl+IBzo7uGoHWq6FNYqH1bMGibF6uyyzVDqrgeBSFrKKVSy+jT/9GTeNmeEOV/3uSRuA0
	 qAi1aAUIHI1FYIZUg06p1uyrDYCGO9Jw9I0pA/YjNLNFb2X+1dNnDYjS3bDfvxaq0kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2QZRIrPBSWLtvh/7zQ+c38LVJzZXZCCGxwvXsp0wGmg=;
	b=4gab1cqx1HOrdYrUQMp+tUgtSqbbR4mX2361827CY7TrvuxugBc/yPwRGck+34z+0blR
	 rhEw4lr3xcN99MxQB2F5T0LOWMoeNzMJnvkOi6pf1PdWrDbTWda8/kJzsmgTWRhiJTE0L
	 K0eOKDUgVERW17ii8NMVieMGOIcx8nxetvLQs/1k+ZgdopxZ0E6cyJrHFIq9QWHZ8h+8O
	 LBPyeosEMC/HEGtWfup6Qd8ojdk6IKeunzfIckte5838dPcsp0isRFlvhmOH3tGqN0G+R
	 pZLxmuO3CyK4rxqPgLln3sJr4ysFrsOb0k60vLnoKnydubaEiPTtRd7e7k39e/1DxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHLJnKGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9946606A32E;
	Sun, 13 Dec 2026 21:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHLJnKGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3C41F00936;
	Sun, 13 Dec 2026 21:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197431;
	bh=2QZRIrPBSWLtvh/7zQ+c38LVJzZXZCCGxwvXsp0wGmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHLJnKGEX5cnYIOaI74UfHlu7sLPZ2cWw8sB0yt/BYQVOqwNZzJnFXnm83wYTCN8e
	 +Ah7N5qOly6Lx+AwDVjsWe/oe1usqndDcPYweDXk+E3Bp1h9RPA7U+L32GTrsNzoDM
	 Q45ek7OfhF7Ddp2e5Mi6yo4KOd/tJYF+qlJWLZ1J2ieXiI17wNY+7jfTn/ee+1Avjs
	 abgAEY3ccGQMlGO5M9lpwOWCEmaLGTPkKsOm4bHIEn1U/CF1VSIkyxPvAuW871xitu
	 cocic9erPR5Z4azSHep5mSB2HuQVgsTxlds0A/KFQgbuFb/iPNiIKZUiWtSmMZPRuN
	 6tM3lxq3XfO2g==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 1/6] common/rc: use _is_base_fs_managed() for tmpfs base cycle mounts
Date: Mon, 14 Dec 2026 05:30:12 +0800
Message-ID: <20261213213029.3854311-1-zlang@kernel.org>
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

_scratch_cycle_mount() and _test_cycle_mount() special-case a tmpfs
base fs: unmounting the base fs itself would destroy its contents, so
they unmount only the upper fs and remount it on top of the
still-mounted base fs.  A tmpfs base fs exists only when fstests
manages the base fs, so gate this on _is_base_fs_managed() instead of
the FSTYP=overlay case branch. No behavior change.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/rc | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/common/rc b/common/rc
index 3edeece1..505068e1 100644
--- a/common/rc
+++ b/common/rc
@@ -573,14 +573,16 @@ _scratch_cycle_mount()
         _scratch_remount "$opts"
         return
         ;;
-    overlay)
-        if [ "$BASE_FSTYP" = tmpfs ]; then
-            _unmount $SCRATCH_MNT
-            unmounted=true
-        fi
-        ;;
     esac
 
+    # With a tmpfs base fs, _scratch_unmount would unmount the base fs
+    # itself and destroy its contents, so unmount only the upper fs and
+    # remount it on top of the still mounted tmpfs base fs.
+    if _is_base_fs_managed && [ "$BASE_FSTYP" = tmpfs ]; then
+        _unmount $SCRATCH_MNT
+        unmounted=true
+    fi
+
     if test -n "$opts"; then
 	opts="-o $opts"
     fi
@@ -747,14 +749,14 @@ _test_cycle_mount()
     tmpfs)
         return
         ;;
-    overlay)
-        if [ "$BASE_FSTYP" = tmpfs ]; then
-            _unmount $TEST_DIR
-            unmounted=true
-        fi
-        ;;
     esac
 
+    # Same tmpfs base fs special case as in _scratch_cycle_mount()
+    if _is_base_fs_managed && [ "$BASE_FSTYP" = tmpfs ]; then
+        _unmount $TEST_DIR
+        unmounted=true
+    fi
+
     [ "$unmounted" = true ] || _test_unmount
     _test_mount
 }
-- 
2.56.0

