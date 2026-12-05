Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796495975;
	b=mItvix+oPG+PQY5aM0IgaqmYYneOUhfN7uZetmIsAGJnlpZKY8oDnA0NhHEuHMoXoUFV
	 u8WijYHWbGEy5EoTd8OZg63maJcK9VtidkPWhAg3W7McgP5lZJOJZDjkwRd4OpqLmm1tK
	 VhQnUZUcuOLbNUG6B9P94/OLP39xeEkqD+8yFbqZE5QVGPoCZYrL9Vr1RYEOusgASOCXo
	 +6yu/nxRUcpI7LRpKF/qWwOnYwbibEnv+j2HM34ha0CPxKUTn2QYnw8MYSk6uVKvf6Mj4
	 SXCt7IabhsIsvSXIvBc6aeexut8I2ENI63pfsr4O9psS+MPlZfDJia4dAsA5ISNhs3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796495975;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OT8107YnhxU6Ygjm91WXN8phUyfMiHFEqHZEF9Az9F4=;
	b=nIk+IGNEb6NXSL0J1qgO/KKQkUKYI//v+cRMK0ep2BNLSl4VjSvAFvEdluskt1u85nuJ
	 72OPe3r0ahsolbhg212L0c+SRbm9FtZPW5a5QWCwcac0EiRGSv4hbHiEj4N9eOQWgR2T2
	 0IPSJOf5dhW9yUQZ4nr8mLI5kcE/E8QObfgTlBHpFyhA+HcbN9EzklORa2FeYEi5DGdfO
	 l7Nis+xfFEAw/wYXWqoci6LK2ru7hGQgkZjlbIGRsGN1V8dWE5M5S2D9zH4DhyIzzhFk7
	 E27IJAbbQ7di5K+1CiInPCUdy6FlvOUdt+f8JQDbYye2/iHiH75MIU5vNdtjK8coFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3wywFwy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6F7606A333
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 18:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3wywFwy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475341F00A07;
	Sat,  5 Dec 2026 18:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796495974;
	bh=OT8107YnhxU6Ygjm91WXN8phUyfMiHFEqHZEF9Az9F4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C3wywFwy4RGClaRzTAdu6Knktd0eCGN0/7gaY2Edens7AqLP2RBNGquiW/5+BThGB
	 YwTrdVEYozSvjdLsjA4xL1GwcL6xEAG+So3SiYkPttRIs3JycJQgt/z3eVEOWAcW6d
	 Wtv4g7GHidvho0XJp1B44+M4im8ftgH24txE66eH9MsRhQfH6k3h5AGsHumrtIweKA
	 4cQBcA9ZY0p0wQM+vwAhIG7ixtvTTzanC518P7XBx1mTns9ACSmEtfuRK+cqPadTj4
	 pMndP5FX1c0ctrZPTAXUNVx4fSwdx4wV4X6Vv75crgd7UHVU8WBMm/dCqquy7NX/Ks
	 vXn32v/i3/4Ew==
From: Chuck Lever <cel@kernel.org>
Date: Sat, 05 Dec 2026 13:39:24 -0500
Subject: [PATCH v2 5/5] SUNRPC: Stop krb5i reply decoding at the end of
 databody_integ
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
Message-Id: <20261205-gss-stale-reply-v2-5-c9e745261524@kernel.org>
References: <20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org>
In-Reply-To: <20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1841; i=cel@kernel.org;
 h=from:subject:message-id; bh=3l6Ky/l6s1ZsJzcyEb9FUfIitTY9AsUih0UG1rQgRtc=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrFFpgcHYevcYL1Cgi/KsUKZwhabiN3iutpbB1g
 pz00HlQJ32JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxRaYAAKCRAzarMzb2Z/
 l7BWD/9YRodimQGhHwxPr8jDR/v42KBplikkuyN92j3fdNVguRxRDqVlsk88UirpNzawgNi7JYn
 hMKrKKFzD+FU83SRVz+zWftS+4Ei1JWyVvqMGUeD/8/m+ZIoVvqKAsVTJEkogUtz2q8sNO1sCUq
 AHvPr347vZLcvqGDsVowZlhAxGje6M7C5wOfKV7LsBaYU7JYBgtF3ScgwK4zufgxpkeyGsKO8kc
 8QHh+Et+h55AHMIaF43D/XWbLnNmHENXu+flhkyLogqAKamk2w70IGdTdyesd15N9sbJOpEkLKy
 ImU3OsIDcBbNmtTMwBGrnybxUHRid/o23JljcSgoUirBzJbJxQsNba5CbGAjusDLsABmn7amRZM
 I7k5siSGYmlcO/zYerkaJxhUJUXknzPWpkl8W8/uHR6bNbxOV+K+mLt0js6FhzbHoFS4DEkD4G3
 oJb/wLOwR5Q6Y4v8AIKd4l+LPkMqXM/+bPJKEjF58uhCN5Bzx2xHObXUeQh+8B2V8ZwbGKkPfrJ
 VwlvJOCXVQTHwZ2Abby+q8PyfqmtBADKjt02UiYy54aJEm3UvOrb7WtbEJ2+J0pA5RvMznffYZr
 roPMfa/XVH09fC3wpodKGpmFUmnp1S2M6PXcASFxXG6z84J7lyY5RQVTsHp6GOA5BeyzObTLVZN
 9tOamWbcH1fUUJA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

gss_unwrap_resp_integ() verifies the reply checksum over
databody_integ but leaves the rest of the reply in the xdr_stream.
The upper layer decoder can therefore read bytes that the checksum
does not cover.

gss_unwrap_resp_integ() also accepts a databody_integ that holds only
the sequence number. The MIC in the reply verifier covers the same
four bytes, so anyone able to modify replies can copy that MIC in as
the checksum. The NFS client then decodes its results from the
checksum field and from any bytes appended to the reply.

Truncate the xdr_stream at the end of databody_integ once the checksum
verifies. Reject a databody_integ too short to hold the sequence
number.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/auth_gss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 55adad44d381..568eb5d4a90f 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -2006,7 +2006,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	/* opaque databody_integ<>; */
 	if (xdr_stream_decode_u32(xdr, &len))
 		goto unwrap_failed;
-	if (len & 3)
+	if (len < XDR_UNIT || len & 3)
 		goto unwrap_failed;
 	offset = rcv_buf->len - xdr_stream_remaining(xdr);
 	if (xdr_stream_decode_u32(xdr, &seqno))
@@ -2046,6 +2046,10 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	if (maj_stat != GSS_S_COMPLETE)
 		goto bad_mic;
 
+	/* Nothing past databody_integ is covered by the checksum */
+	xdr_truncate_decode(xdr, xdr_stream_remaining(xdr) -
+				 (gss_data.len - XDR_UNIT));
+
 	gss_update_rslack(task, cred, 2, 2 + 1 + XDR_QUADLEN(mic.len));
 	ret = 0;
 

-- 
2.56.0

