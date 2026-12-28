Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476101;
	b=z+xwAg8iVMUj5Rn0Og40vDfAPyGSJSOeRTUMMekCadCDyRg2V3vYlKfqZ8++OPilNCSw
	 p49iu/ZUqJf7Br31QNC+1e1GFsBGt0Dnr+Xg1eBK7fKDWPAlAxgK0wSKescPyFQsrG2iG
	 ynFmuhMmQ4nwyrld+N9/i9pdPM9sCod3f3ehWPl6+y2wMGfQPuJR3xsGdlGECg97cHQQX
	 an6ARTehfpaTUVDPHZYIr6l3PyI5nTOQbT5E+X7Zg3GNbkPLD8gp/aWjgeUH5ASE36LhE
	 6CtmNZB/attqAPaQbXurXB7hdgUuG6MytEzWhYWCp4Y1tllZTbSNUTR/m6eahPuPOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476101;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Vv47MVi9EHFCJ3Uemonl53QrT8g5p23Hzfs9I8auw4Q=;
	b=cfw5vvsoV4BD4ds8pINL7fj9W2WkztSzDVI0Ll6umMFKhWuLUiNv9IiWM5p2tkOspeSw
	 f1+lcthEDWok2tyVw82K8EeF8cgsq0HnQBuxvKlZ6gpja3iMBoQyhU2QQ5qbcSEmvKLm2
	 8n8AsxmTSgXx7emF3Rtc7kAY30fyP8MXzy1eVEyKzJ4YPkhk4gKi0b//rH7okg8IRSfAc
	 n2Z9HwzO2c6cQji9MH6nE3/0OiQbqcETw+r6DmEUO5gMc/6gxy+9uWldK/uf4sbXDwLdQ
	 Udg5c498vL48+kbU6LiACSaVnq0aCN5z9LAfdGOMkPChmvHi4GqRZ+GwJdkHjGCyT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b12u2Hq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCC0606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b12u2Hq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41371F000DB;
	Mon, 28 Dec 2026 16:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476101;
	bh=Vv47MVi9EHFCJ3Uemonl53QrT8g5p23Hzfs9I8auw4Q=;
	h=From:Subject:Date:To:Cc;
	b=b12u2Hq3wPgmfbxIE4n6O2HB2+WdVcSiZWWFhAHmrNyidDX2gcKEi1ohoa2tcqEhk
	 qj1Db02fTyNw7YXn8mNEBAvKQI8sDWxFnL+fwBIB+DO73fwyJkHH/CsrrL8vySscmB
	 xtP77ZvmPIn/Fl9LBIOehT2GfOVQypAfMW0Pjvo5WW3fKh/YOQPJL4JXx5OQzrmNXK
	 Q5VPpvrZ4QJFpyqIecYWLaLOAiVLWbUuSrPZ2yR1028XpfMpwXYWLxRDRw6CAKyott
	 LLoRgb8LOspaUmeBXZTI/9D9flTaxAtgGp63mnnRwXxka8fdUqPUdzh6QrxXmCC53F
	 2BxFfZ0cyuiew==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH 0/3] NFSD: Restrict the SP4_MACH_CRED sec= exemption to
 cleanup operations
Date: Mon, 28 Dec 2026 11:41:25 -0500
Message-Id: <20261228-nfsd-spo-must-allow-gap-v1-0-8a703e677eb1@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBREr0L+2h+hJkS9inHRlqHUYEv6C5oQ7
 i7F5ZvMeysJkofQvVopYfHiY9ihOVVkBx0c2Hc7k6pV2yh15dBLxzJFfs+SWY9j/LDTE19qwKJ
 VNw1Duz0l9P57lB/PP8tsXrC55MrDaAGbpIMdymQxno94hmQfHG3bD6u5XWmeAAAA
X-Change-ID: 20261228-nfsd-spo-must-allow-gap-30eece629aeb
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Andrew Elble <aweits@rit.edu>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>, 
 Dominik Maier <dmnk@google.com>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1630; i=cel@kernel.org;
 h=from:subject:message-id; bh=c6tzepsoN4UNccCKwRjkCdYvcbMtTDD+dY8ys+pEO+8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMpE9K0ZrYf7yh9Lw9qv5Najg37XojHOyXMxI1
 dPj2D9pHnOJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKRPQAKCRAzarMzb2Z/
 l9o7D/9iLq6LjOAdEfHzGxjczMyOu+DRkwnpuHzIyi+cjduuQrnXHBiPb/t7GEbClbC+kjXBRQJ
 2MmivJ5kBpVwGyfcMvtwxAzJnuxh/b0Z8Xk8GfqRgbDwNS1xoVxnVkH5anwthTS8xUg1T6lHkge
 Z0TYZAjhIbjmhX1G3YDJAI79q3WOFM2pYcRtkqbwjkijD/nocHdbn+fQ71nxQXXyhHo6hv84knr
 eS4q1ipqyeFHnIm9Dz4g0A+2DO2XOaJ/O2OctBlrFmoreHRjY8Ar4U/QbAyUUYeDqG8EHK8uG42
 YuTxEGNyY7BVOFINFv31nMzA+FQ0tuArx8c3+VqFKHKiKpK0d2y/4E17sgnFIM5M0WdmaZeY0Sr
 Ru4sdy7AzVg0qe1N8U2PNIPGpWwLikeuLyzqTqFo0uNoshYh0PcELMJKs8CLMqMxmsoZjY788h0
 xU+EJ9zEh+bYvZrJJVl5aG5pl9RXXUNOvwmJBcucGzrJI8JAyoB0AlEf5IAfLMf8S3Fo1GQl+dv
 JQN3Q8Iry9+y4lX8AAG8m9zNOERAhT2XtH7z7OUwDqZoYTvQR1hWPRaNZyDQ560GYRp+R1kdd+V
 l9JFiAMycQjP7+tBdO2NlwPPG2Om4GKKDbNk2NOnvYL1lERNIr/GoBGN3SB+SQk7EetISIGv1OK
 bFb4R382Kh3xwMA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

Currently nfsd4_spo_must_allow() exempts a whole subseries from the
export's sec= check when it finds one spo_must_allow operation there,
so a machine credential of the wrong flavor can read and modify files.
Dominik Maier reported the defect in November [1], with a fix against
code that commit 37aa4fe1a592 ("NFSD: Move the spo_must_allow check
out of check_security_flavor()") had just replaced in nfsd-testing.
The description of 37aa4fe1a592 notes that gap but leaves it open.

LTS backport notes: Patch 3 is correct only on top of patch 2.
Without patch 2, PUTFH, SAVEFH, CLOSE carries the exemption to the
saved filehandle and from there to COPY and CLONE. The removal also
relies on NFSD granting only operations that neither save nor
compose a filehandle in spo_must_allow. Patch 1 is independent of
the other two, and was found while reviewing the scan.

I'll post a set of new pynfs tests soon that check for these gaps.

[1] https://lore.kernel.org/linux-nfs/20261119192322.2691590-1-dmnk@google.com/

---
Chuck Lever (3):
      NFSD: Store spo_must_allow in the layout that test_bit() reads
      NFSD: Exempt a subseries from sec= only when every operation qualifies
      NFSD: Remove unreachable fh_spo_allowed handling

 fs/nfsd/nfs4proc.c  | 85 +++++++++++++++++++++++++++++++++++++----------------
 fs/nfsd/nfs4state.c |  4 +--
 fs/nfsd/nfsfh.c     |  6 ----
 3 files changed, 62 insertions(+), 33 deletions(-)
---
base-commit: 3680e91eef4d9990df3fa4c8eb2da1f8d0f16a9a
change-id: 20261228-nfsd-spo-must-allow-gap-30eece629aeb

Best regards,
--  
Chuck Lever <cel@kernel.org>

