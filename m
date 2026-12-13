Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197411;
	b=swVUoZQML81S/oTQozbQ/wG8eDEGr83j6KUtLSdkyYjG4Jr7Pr1V0opKU6wZU7GSrJDM
	 Hrf5Nic52XM3lx5XBZhAXctKeneDvolJQ2y3u11XF/vdXqve8h3tt/ySIwXWrruxsSkVk
	 uZifEGaLl6fwdXqTLdgqdMdcdkIXQAly91qpJezazLGEKvplEEriAVXM8Chh6MeeG917+
	 xB/jaFn3bLAaErdYSVgtje/ZkcZrtpMdaP3gXO3liuIvJNvEcNfFcDZwXL6Ghnyngwxzy
	 N1tzXfKuLME6TRXma53r/44ez3KV2uh8TD6pxTxF5HomAlKBgy85s/Sv8FcA90ZBctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R8pQDdEUui2tDkdHPp68pv2eXWSEshG5/BfD2CiH3rQ=;
	b=pFT8guvPgKcpBSQbYOVLw9xVpzDMHE2UQbhlOgOSn+Z+wtkkZCG0ef10DHyD6Rh9YLHw
	 xD7ZMKmGQwC8BOFx2Ax+2c+qSRnQniYGcHWX+XY67u/3no1a0eC7cMLGMONijQHbseZKr
	 JO9nqlUPZlwfwkrJIkqI8YCoB0cjmRdOvCi/bwenckZCoftGWSn5dMscEAIeSNhg6kJXD
	 9d1VwBOQD5YOz8Ch0YgNXh6vBLXOtCdXu1FQNWWS6HdHIYetpFfTmjLOI9+iud0KeLeNp
	 G/QwhBbdJQy36pld5JHZ9+3KjAmiOCC+xQPaxgWRN0nGpv85wq/JVYDmuChQ3MLPfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caxaElu8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF60606A6AE;
	Sun, 13 Dec 2026 21:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caxaElu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85891F01566;
	Sun, 13 Dec 2026 21:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197410;
	bh=R8pQDdEUui2tDkdHPp68pv2eXWSEshG5/BfD2CiH3rQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=caxaElu8+HS1GvcOzKVGT9klcMYHgHBuC8OFiMkfGWs7pxAioYnDAiw3U1bSFPstT
	 fDBJJL/bwvoaylFA8FcLnkiyHIRx4/UIzxNdktGB3igtY0o9gdzCVJK0C7WspLTjdx
	 MatlGydFT7wksFXzZEWgc0D+n2MKmJIsUAzuPWDdOHuZ++08FGHd5XwwLGxD0Ecjwe
	 KXItPtOxJArCogRzj6xdtVjZeaiOEbB74xrxirJWVNXEwJxfnnFM24rTxwHy0415VN
	 xPD5k+f1jFzS4v/wxe8NFc2qcDyp2tSCoypKNKuXRmMlfZlI6gfrrKoNMMA6chfB59
	 /+nTrs2bmMLpA==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH 6/8] common/config: clear stale BASE_* vars when restoring config
Date: Mon, 14 Dec 2026 05:29:40 +0800
Message-ID: <20261213212955.3854161-6-zlang@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214052942.3854084-1-zlang@kernel.org>
References: <20261214052929.3854084-0-zlang@kernel.org> <20261214052942.3854084-1-zlang@kernel.org>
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

_upper_config_restore() copies the BASE_* values back to the plain
FSTYP/TEST_*/SCRATCH_* vars before the next config section is parsed,
but leaves the BASE_* vars themselves set.  The leftover values leak
into the next section, where they may be mistaken for a declared base
fs: e.g. a legacy overlay section with directory-backed devices gets
its directories validated as if they were block devices of the
leftover base fs type.

Clear the BASE_* vars after restoring so that every config section
starts with a clean state.  A section that wants a base fs declares
its fs type in FSTYP, and a --fs request re-derives the base fs type
from it in _upper_config_override().

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 common/config | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/common/config b/common/config
index 0eb35296..4c9c9b16 100644
--- a/common/config
+++ b/common/config
@@ -882,6 +882,11 @@ _upper_config_restore()
 		_upper_config_dispatch restore $mode
 		;;
 	esac
+
+	# The restore above consumed the BASE_* vars.  Clear them so the
+	# next config section does not see stale values.
+	unset BASE_FSTYP BASE_TEST_DEV BASE_TEST_DIR BASE_SCRATCH_DEV \
+	      BASE_SCRATCH_MNT BASE_MOUNT_OPTIONS
 }
 
 # On check --fs overlay, for the non multi section config case, this
-- 
2.56.0

