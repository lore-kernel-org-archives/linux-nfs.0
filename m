Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477036;
	b=OWu1N2FRYIfidc/g0naIQfygFItVvPFaI2qiOlwRq/WD8tx21yiZdM8orgcdxhRS/9yc
	 O050F2MOLFN3SMD9qVyQKdPqvjFWpx13H3+nU9FWlsGktuPM6q13T/r1BkdHsfkxbPatS
	 t/a60q8JBz1gaVFeeNN9hceo/LDIt/o6/FVVGu50nvFkVaCFcuc9F7ejtV4QdTgXngmAJ
	 5FdW7vhmkFRmRSM+1mqLddekyvOjcJQ0RiPemI8CkF1enXahGu8z2Hv3SSoyH41GpN7Fp
	 06D1U2AOohvrcydlXbtrm0x/BsGnB62coH6eLHVqutBBYq55u02gY3oAOCG0xhoZBYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9ymz6odyLYkaOa8cYINZwTsQfnqHDZmBi86Idv/ZemY=;
	b=jBqAyOKHjEgTF49JAwGFNEuRl/NG7A5mkzdZ9WMHtu4zEHSrCmwNC8zVcXLZwWnfMgFE
	 kI93chC7iyBjtSn2dszzK/sI/+BfS7IexR5jyVkWYCzzrWrDyNl9bWOkiuxmXMVzLagW9
	 qUY8V24+9vDE4+R5qx0xUTyda2ZmfSfEeclxblU2MhQS+9QRvQDvItHcWZLMoz8BPVuua
	 WuPm6XhuXzjDVtdlmdXDcFl6sQlZI7oAS+kaaRR1IfJ/qvOOleDQevKzjzArtLDVeBiDu
	 Z7t7TDSEycfT+7cW/bVZcgtujrvfnxDJGr9H8ZWaMtjb72kzNSXeyElpKJD/ITXq5TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMTPVJFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCBB606A31F;
	Mon, 28 Dec 2026 16:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMTPVJFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447131F000D9;
	Mon, 28 Dec 2026 16:57:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477036;
	bh=9ymz6odyLYkaOa8cYINZwTsQfnqHDZmBi86Idv/ZemY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jMTPVJFbVHLHTVHT6e10yGLFTyBxuLWJylz38fNK+A/X4EGP8gM7oTdMJqnfxpAp+
	 rmtiLAfvL3NM8aEL0kQIqe4nBBiboHY0T1LVLiYeGc2D8fMWTRKlHzYt5ygHTWvZz6
	 V6F7nCRjIvpPeNelvPNxhr/LVcxNhO+gK8ZXfMikO4034ZHBhMZD2mpPTj5GSroNF/
	 2ntzmzXb2/ROk14OvbbIh/q2CSJF/I6UNqgeCFF6WVXTTQTdcE6TOKkZ/JYwPW05vo
	 hp6Oz9JT1JT13XZj+RWdNIr2++AaY+JBd1iNSCa0BQU1J3o8n1e7PR2vIGINAQAqsm
	 Y7aZlj9XSc4SA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [RFC PATCH 2/3] common/nfs: support "at least" version syntax in _is_nfs_version
Date: Tue, 29 Dec 2026 00:57:09 +0800
Message-ID: <20261228165710.2851876-3-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261228165710.2851876-1-zlang@kernel.org>
References: <20261228165710.2851876-1-zlang@kernel.org>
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

Allow an optional '+' suffix for "at least this version", e.g.
_is_nfs_version $TEST_DEV 4.1+ matches vers=4.1 and vers=4.2.
Without the suffix the comparison matches the version prefix, so
4.1 matches 4.1.1 and 4 matches 4.0/4.1/4.2 as before, but 4.1 no
longer matches 4.10.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/nfs | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/common/nfs b/common/nfs
index 26da7610..76ae1818 100644
--- a/common/nfs
+++ b/common/nfs
@@ -224,17 +224,32 @@ _nfs_scratch_unmount()
 	fi
 }
 
-# given an NFS export and a NFS version number, return 0 if
-# the mounted NFS is the given version. e.g.
+# Given an NFS export and an NFS version number (with an optional '+'
+# suffix for "at least this version"), return 0 if the mounted NFS
+# matches. e.g.
 # _is_nfs_version $SCRATCH_DEV 4.2
+# _is_nfs_version $SCRATCH_DEV 4.1+
 _is_nfs_version()
 {
 	local nfs_exp=$1
 	local nfs_ver=$2
-	_fs_options $1 | grep -q "vers=$2"
+	local cur_ver
+
+	cur_ver=$(_fs_options "$nfs_exp" | \
+		sed -nE 's/(^|.*,)vers=([0-9]+(\.[0-9]+)*)(,.*|$)/\2/p')
+	[ -n "$cur_ver" ] || return 1
+	[ -n "${nfs_ver%+}" ] || return 1
+
+	if [[ "$nfs_ver" == *+ ]]; then
+		printf '%s\n%s\n' "${nfs_ver%+}" "$cur_ver" | \
+			LC_ALL=C sort -C -V
+	else
+		[[ "$cur_ver" == "$nfs_ver" || "$cur_ver" == "$nfs_ver".* ]]
+	fi
 }
 
-# require $TEST_DEV mounted as a given NFS version
+# require $TEST_DEV mounted as a given NFS version (an optional '+'
+# suffix means "at least this version")
 # e.g. _require_test_nfs_version 4.2
 _require_test_nfs_version()
 {
@@ -244,7 +259,8 @@ _require_test_nfs_version()
 	fi
 }
 
-# require $SCRATCH_DEV mounted as a given NFS version
+# require $SCRATCH_DEV mounted as a given NFS version (an optional
+# '+' suffix means "at least this version")
 # e.g. _require_scratch_nfs_version 4
 _require_scratch_nfs_version()
 {
-- 
2.52.1

